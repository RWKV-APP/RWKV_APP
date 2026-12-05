// Dart imports:
import 'dart:convert';

// Project imports:
import 'package:zone/func/session/token_probe.dart';

/// Session recording for research exports (`glitter.session/1.0`).
///
/// A *session* is one conversation (one row in the chat database's `conv`
/// table). It gets a random, persisted session ID the first time it is seen.
/// A *segment* is a run of requests inside a session that used the same model
/// file; a new segment starts whenever the model changes. Every inference
/// request and every trace carries both IDs. See docs/SESSION_EXPORT_SCHEMA.md.

const String kSessionSchemaName = "glitter.session";
const String kSessionSchemaVersion = "1.2";
const String kSessionSchema = "$kSessionSchemaName/$kSessionSchemaVersion";

/// What kind of inference request a [RequestRecord] describes.
enum RequestKind {
  /// A request that produces a visible assistant message.
  response,

  /// A paused response that was resumed.
  continuation,

  /// The app's silent prefill after a reply (max length 0) that warms the
  /// state cache for the next turn. Produces no message.
  cacheWarmupPrefill;

  String get wire => switch (this) {
    RequestKind.response => "response",
    RequestKind.continuation => "continuation",
    RequestKind.cacheWarmupPrefill => "cache_warmup_prefill",
  };

  static RequestKind fromWire(String v) {
    for (final RequestKind k in RequestKind.values) {
      if (k.wire == v) return k;
    }
    return RequestKind.response;
  }
}

/// Status of a request.
enum RequestStatus {
  /// Sent to the runtime; no completion seen (yet). Also what remains when the
  /// app was closed or the request failed before finishing.
  sent,
  completed,

  /// Stopped by the user (pause).
  paused,

  /// Finished, but the app had already moved on to another request when the
  /// final text arrived.
  finalizedAfterInterrupt;

  String get wire => switch (this) {
    RequestStatus.sent => "sent",
    RequestStatus.completed => "completed",
    RequestStatus.paused => "paused",
    RequestStatus.finalizedAfterInterrupt => "finalized_after_interrupt",
  };

  static RequestStatus fromWire(String v) {
    for (final RequestStatus s in RequestStatus.values) {
      if (s.wire == v) return s;
    }
    return RequestStatus.sent;
  }
}

/// The model file a request ran on.
final class ModelIdentity {
  final String? name;
  final String? fileName;
  final String? path;
  final int? size;
  final int? mtimeMs;
  final String? backend;
  final String? quantization;
  final String? catalogSha256;
  final bool remote;

  const ModelIdentity({
    this.name,
    this.fileName,
    this.path,
    this.size,
    this.mtimeMs,
    this.backend,
    this.quantization,
    this.catalogSha256,
    this.remote = false,
  });

  /// Two requests are on the same model when this key is equal. Path, size
  /// and modification time identify a local file (the same key the model
  /// hash cache uses); a remote runtime is identified by its name.
  String get key {
    if (remote) return "remote:${name ?? ""}";
    if (path != null) return "file:$path|${size ?? ""}|${mtimeMs ?? ""}";
    return "name:${name ?? ""}|${fileName ?? ""}";
  }

  bool get hashable => !remote && path != null && size != null && mtimeMs != null;

  Map<String, Object?> toJson() => {
    "name": name,
    "file_name": fileName,
    "path": path,
    "size": size,
    "mtime_ms": mtimeMs,
    "backend": backend,
    "quantization": quantization,
    "catalog_sha256": catalogSha256,
    "remote": remote,
  };

  static ModelIdentity fromJson(Map<String, Object?> j) => ModelIdentity(
    name: j["name"] as String?,
    fileName: j["file_name"] as String?,
    path: j["path"] as String?,
    size: (j["size"] as num?)?.toInt(),
    mtimeMs: (j["mtime_ms"] as num?)?.toInt(),
    backend: j["backend"] as String?,
    quantization: j["quantization"] as String?,
    catalogSha256: j["catalog_sha256"] as String?,
    remote: j["remote"] == true,
  );

  /// From the journal's model info map (see `_Journal._currentModelInfo`).
  static ModelIdentity fromModelInfo(Map<String, Object?> m) => ModelIdentity(
    name: m["name"] as String?,
    fileName: m["file_name"] as String?,
    path: m["path"] as String?,
    size: (m["size"] as num?)?.toInt(),
    mtimeMs: (m["mtime_ms"] as num?)?.toInt(),
    backend: m["backend"] as String?,
    quantization: m["quantization"] as String?,
    catalogSha256: m["catalog_sha256"] as String?,
    remote: m["remote"] == true,
  );
}

final class SessionRecord {
  final String sessionId;

  /// Local conversation key (`conv.created_at_u_s`, microseconds).
  final int conversationId;

  /// When this session row was created (first request, or first export of an
  /// older conversation).
  final int createdAtMs;

  /// "request" when created by a recorded request, "export" when an older
  /// conversation was first seen by an export.
  final String createdBy;
  final String appBuild;

  const SessionRecord({
    required this.sessionId,
    required this.conversationId,
    required this.createdAtMs,
    required this.createdBy,
    required this.appBuild,
  });
}

final class SegmentRecord {
  final String segmentId;
  final String sessionId;

  /// 1-based position inside the session.
  final int ordinal;
  final String modelKey;
  final ModelIdentity model;

  /// The prompt string sent to the runtime with SetPrompt when the segment started.
  final String? systemPrompt;

  /// Sampling settings when the segment started. Each request also carries its own.
  final Map<String, Object?> sampling;
  final int startedAtMs;
  final int lastActivityAtMs;
  final int? endedAtMs;
  final String? endReason;

  const SegmentRecord({
    required this.segmentId,
    required this.sessionId,
    required this.ordinal,
    required this.modelKey,
    required this.model,
    required this.systemPrompt,
    required this.sampling,
    required this.startedAtMs,
    required this.lastActivityAtMs,
    this.endedAtMs,
    this.endReason,
  });

  bool get open => endedAtMs == null;

  String encodePayload() => jsonEncode({"model": model.toJson(), "system_prompt": systemPrompt, "sampling": sampling});

  static ({ModelIdentity model, String? systemPrompt, Map<String, Object?> sampling}) decodePayload(String payload) {
    final Map<String, Object?> j = (jsonDecode(payload) as Map).cast<String, Object?>();
    return (
      model: ModelIdentity.fromJson((j["model"] as Map? ?? const {}).cast<String, Object?>()),
      systemPrompt: j["system_prompt"] as String?,
      sampling: (j["sampling"] as Map? ?? const {}).cast<String, Object?>(),
    );
  }
}

final class RequestRecord {
  final String requestId;
  final String sessionId;
  final String segmentId;
  final int conversationId;
  final RequestKind kind;

  /// The assistant message this request filled, if any.
  final int? responseMessageId;

  /// What was sent: model input turns, their message IDs, raw prompt, sampling,
  /// evaluated prompt, flags. See [buildRequestPayload].
  final Map<String, Object?> payload;
  final RequestStatus status;
  final int createdAtMs;
  final int? completedAtMs;

  /// Measurements taken when the request finished (speeds, token counts,
  /// response text at completion).
  final Map<String, Object?>? completion;

  const RequestRecord({
    required this.requestId,
    required this.sessionId,
    required this.segmentId,
    required this.conversationId,
    required this.kind,
    required this.responseMessageId,
    required this.payload,
    required this.status,
    required this.createdAtMs,
    this.completedAtMs,
    this.completion,
  });
}

/// A debug measurement captured for one request (for example the native token trace).
final class TraceRecord {
  final String traceId;
  final String requestId;
  final String sessionId;
  final String segmentId;
  final String kind;
  final Map<String, Object?> payload;
  final int capturedAtMs;

  const TraceRecord({
    required this.traceId,
    required this.requestId,
    required this.sessionId,
    required this.segmentId,
    required this.kind,
    required this.payload,
    required this.capturedAtMs,
  });
}

/// Everything recorded for one session.
final class SessionData {
  final SessionRecord session;
  final List<SegmentRecord> segments;
  final List<RequestRecord> requests;
  final List<TraceRecord> traces;

  /// Token probability captures (schema 1.1), one per captured request.
  final List<TokenProbeRecord> tokenProbes;

  const SessionData({
    required this.session,
    required this.segments,
    required this.requests,
    required this.traces,
    this.tokenProbes = const [],
  });
}
