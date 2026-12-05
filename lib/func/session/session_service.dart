// Dart imports:
import 'dart:typed_data';

// Project imports:
import 'package:zone/db/session_db.dart';
import 'package:zone/func/journal/journal_ids.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/session.dart';

/// Why a segment ended.
const String kSegmentEndModelChanged = "model_changed";

/// Session / segment / request bookkeeping. No Flutter, so it is unit-tested
/// against an in-memory database (test/session/).
class SessionService {
  final SessionDatabase db;

  /// Random ID source; tests may pass a deterministic one.
  final String Function() newId;

  SessionService(this.db, {String Function()? newId}) : newId = newId ?? uuidV4;

  /// The conversation's session, created (and persisted) the first time it is
  /// asked for. The same conversation always gets the same session ID.
  Future<SessionRecord> ensureSession(
    int conversationId, {
    required int nowMs,
    required String appBuild,
    String createdBy = "request",
  }) async {
    final SessionRecord? existing = await db.sessionForConversation(conversationId);
    if (existing != null) return existing;
    return db.insertSessionIfAbsent(
      SessionRecord(
        sessionId: newId(),
        conversationId: conversationId,
        createdAtMs: nowMs,
        createdBy: createdBy,
        appBuild: appBuild,
      ),
    );
  }

  /// The segment a request on [model] belongs to. Continues the session's
  /// last segment when it is on the same model file; otherwise ends it
  /// (`model_changed`, at its last activity) and starts a new one.
  Future<SegmentRecord> segmentFor(
    SessionRecord session, {
    required ModelIdentity model,
    required String? systemPrompt,
    required Map<String, Object?> sampling,
    required int nowMs,
  }) async {
    final SegmentRecord? last = await db.lastSegment(session.sessionId);
    if (last != null && last.open && last.modelKey == model.key) {
      await db.touchSegment(last.segmentId, nowMs);
      return last;
    }
    if (last != null && last.open) {
      await db.endSegment(last.segmentId, endedAtMs: last.lastActivityAtMs, reason: kSegmentEndModelChanged);
    }
    final SegmentRecord next = SegmentRecord(
      segmentId: newId(),
      sessionId: session.sessionId,
      ordinal: (last?.ordinal ?? 0) + 1,
      modelKey: model.key,
      model: model,
      systemPrompt: systemPrompt,
      sampling: sampling,
      startedAtMs: nowMs,
      lastActivityAtMs: nowMs,
    );
    await db.insertSegment(next);
    return next;
  }

  /// Records one inference request and returns it (with its session and segment IDs).
  Future<RequestRecord> recordRequest({
    required int conversationId,
    required RequestKind kind,
    required int? responseMessageId,
    required ModelIdentity model,
    required String? systemPrompt,
    required Map<String, Object?> sampling,
    required Map<String, Object?> payload,
    required int nowMs,
    required String appBuild,
  }) async {
    final SessionRecord session = await ensureSession(conversationId, nowMs: nowMs, appBuild: appBuild);
    final SegmentRecord segment = await segmentFor(session, model: model, systemPrompt: systemPrompt, sampling: sampling, nowMs: nowMs);
    final RequestRecord record = RequestRecord(
      requestId: newId(),
      sessionId: session.sessionId,
      segmentId: segment.segmentId,
      conversationId: conversationId,
      kind: kind,
      responseMessageId: responseMessageId,
      payload: payload,
      status: RequestStatus.sent,
      createdAtMs: nowMs,
    );
    await db.insertRequest(record);
    return record;
  }

  /// Marks the newest request for [messageId] finished. Returns it, or null
  /// when that message has no recorded request.
  Future<RequestRecord?> completeForMessage(
    int messageId, {
    required RequestStatus status,
    required Map<String, Object?> completion,
    required int nowMs,
  }) async {
    final RequestRecord? r = await db.latestRequestForMessage(messageId);
    if (r == null) return null;
    await db.completeRequest(r.requestId, status: status, completedAtMs: nowMs, completion: completion);
    await db.touchSegment(r.segmentId, nowMs);
    return db.request(r.requestId);
  }

  /// Attaches a debug measurement to [request], under the request's own session and segment.
  Future<TraceRecord> addTrace(
    RequestRecord request, {
    required String kind,
    required Map<String, Object?> payload,
    required int nowMs,
  }) async {
    final TraceRecord t = TraceRecord(
      traceId: newId(),
      requestId: request.requestId,
      sessionId: request.sessionId,
      segmentId: request.segmentId,
      kind: kind,
      payload: payload,
      capturedAtMs: nowMs,
    );
    await db.insertTrace(t);
    return t;
  }

  /// Stores a token probability capture under [request]'s own session and
  /// segment. [blob] must parse (it is validated here, not at export).
  Future<TokenProbeRecord> addTokenProbe(
    RequestRecord request, {
    required Uint8List blob,
    required Map<String, Object?> meta,
    required int nowMs,
    Uint8List? resid,
  }) async {
    TokenProbeCapture.parse(blob);
    if (resid != null) ResidCapture.parse(resid);
    final TokenProbeRecord p = TokenProbeRecord(
      probeId: newId(),
      requestId: request.requestId,
      sessionId: request.sessionId,
      segmentId: request.segmentId,
      responseMessageId: request.responseMessageId,
      capturedAtMs: nowMs,
      meta: meta,
      blob: blob,
      resid: resid,
    );
    await db.insertTokenProbe(p);
    return p;
  }

  /// Everything recorded for the conversation, or null when it has no session yet.
  Future<SessionData?> load(int conversationId) async {
    final SessionRecord? s = await db.sessionForConversation(conversationId);
    if (s == null) return null;
    return SessionData(
      session: s,
      segments: await db.segments(s.sessionId),
      requests: await db.requests(s.sessionId),
      traces: await db.traces(s.sessionId),
      tokenProbes: await db.tokenProbes(s.sessionId),
    );
  }

  Future<void> forgetConversation(int conversationId) async {
    final SessionRecord? s = await db.sessionForConversation(conversationId);
    if (s == null) return;
    await db.deleteSession(s.sessionId);
  }
}
