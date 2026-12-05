// Dart imports:
import 'dart:convert';

// Package imports:
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

// Project imports:
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/session.dart';

/// Local store for session recording (session IDs, model segments, inference
/// requests and debug traces).
///
/// It lives in its own SQLite file (`glitter_sessions.sqlite`) next to the chat
/// database and the journal, so the chat database schema (version 8) and the
/// journal schema are never touched. Schema changes here must stay additive:
/// new tables or new nullable columns in a new `_migrateTo<N>` step.
class SessionDatabase extends GeneratedDatabase {
  SessionDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  static const String databaseName = "glitter_sessions";

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: databaseName,
      native: const DriftNativeOptions(databaseDirectory: getApplicationSupportDirectory),
    );
  }

  @override
  Iterable<TableInfo<Table, dynamic>> get allTables => const [];

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await _migrateTo1();
        await _migrateTo2();
        await _migrateTo3();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Additive steps only. Version 1 is the first schema.
        if (from < 1) await _migrateTo1();
        if (from < 2) await _migrateTo2();
        if (from < 3) await _migrateTo3();
      },
    );
  }

  Future<void> _migrateTo1() async {
    await customStatement("CREATE TABLE IF NOT EXISTS session_meta (key TEXT NOT NULL PRIMARY KEY, value TEXT NOT NULL)");
    await customStatement(
      "CREATE TABLE IF NOT EXISTS session ("
      "conversation_id INTEGER NOT NULL PRIMARY KEY, session_id TEXT NOT NULL UNIQUE, "
      "created_at_ms INTEGER NOT NULL, created_by TEXT NOT NULL, app_build TEXT NOT NULL)",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS segment ("
      "segment_id TEXT NOT NULL PRIMARY KEY, session_id TEXT NOT NULL, ordinal INTEGER NOT NULL, model_key TEXT NOT NULL, "
      "payload TEXT NOT NULL, started_at_ms INTEGER NOT NULL, last_activity_at_ms INTEGER NOT NULL, "
      "ended_at_ms INTEGER, end_reason TEXT, UNIQUE(session_id, ordinal))",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS request ("
      "request_id TEXT NOT NULL PRIMARY KEY, session_id TEXT NOT NULL, segment_id TEXT NOT NULL, conversation_id INTEGER NOT NULL, "
      "kind TEXT NOT NULL, response_message_id INTEGER, payload TEXT NOT NULL, status TEXT NOT NULL, "
      "created_at_ms INTEGER NOT NULL, completed_at_ms INTEGER, completion TEXT)",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS trace ("
      "trace_id TEXT NOT NULL PRIMARY KEY, request_id TEXT NOT NULL, session_id TEXT NOT NULL, segment_id TEXT NOT NULL, "
      "kind TEXT NOT NULL, payload TEXT NOT NULL, captured_at_ms INTEGER NOT NULL)",
    );
    await customStatement("CREATE INDEX IF NOT EXISTS segment_by_session ON segment (session_id, ordinal)");
    await customStatement("CREATE INDEX IF NOT EXISTS request_by_session ON request (session_id, created_at_ms)");
    await customStatement("CREATE INDEX IF NOT EXISTS request_by_message ON request (response_message_id, created_at_ms)");
    await customStatement("CREATE INDEX IF NOT EXISTS trace_by_session ON trace (session_id, captured_at_ms)");
  }

  /// Version 2: token probability captures (one row per captured request).
  Future<void> _migrateTo2() async {
    await customStatement(
      "CREATE TABLE IF NOT EXISTS token_probe ("
      "probe_id TEXT NOT NULL PRIMARY KEY, request_id TEXT NOT NULL, session_id TEXT NOT NULL, segment_id TEXT NOT NULL, "
      "response_message_id INTEGER, captured_at_ms INTEGER NOT NULL, meta TEXT NOT NULL, blob BLOB NOT NULL)",
    );
    await customStatement("CREATE INDEX IF NOT EXISTS token_probe_by_session ON token_probe (session_id, captured_at_ms)");
    await customStatement("CREATE INDEX IF NOT EXISTS token_probe_by_message ON token_probe (response_message_id, captured_at_ms)");
    await customStatement("CREATE INDEX IF NOT EXISTS token_probe_by_request ON token_probe (request_id)");
  }

  /// Version 3: the residual capture (SAE viewer, schema 1.2) of a token probe's request.
  Future<void> _migrateTo3() async {
    final List<QueryRow> cols = await customSelect("PRAGMA table_info(token_probe)").get();
    if (cols.any((QueryRow r) => r.read<String>("name") == "resid")) return;
    await customStatement("ALTER TABLE token_probe ADD COLUMN resid BLOB");
  }

  // ---------------------------------------------------------------------------
  // Meta
  // ---------------------------------------------------------------------------

  Future<String?> meta(String key) async {
    final QueryRow? row = await customSelect(
      "SELECT value FROM session_meta WHERE key = ?",
      variables: [Variable.withString(key)],
    ).getSingleOrNull();
    return row?.read<String>("value");
  }

  Future<void> putMeta(String key, String value) async {
    await customStatement("INSERT OR REPLACE INTO session_meta (key, value) VALUES (?, ?)", [key, value]);
  }

  // ---------------------------------------------------------------------------
  // Sessions
  // ---------------------------------------------------------------------------

  SessionRecord _sessionFromRow(QueryRow r) => SessionRecord(
    sessionId: r.read<String>("session_id"),
    conversationId: r.read<int>("conversation_id"),
    createdAtMs: r.read<int>("created_at_ms"),
    createdBy: r.read<String>("created_by"),
    appBuild: r.read<String>("app_build"),
  );

  Future<SessionRecord?> sessionForConversation(int conversationId) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM session WHERE conversation_id = ?",
      variables: [Variable.withInt(conversationId)],
    ).getSingleOrNull();
    return row == null ? null : _sessionFromRow(row);
  }

  Future<SessionRecord?> sessionById(String sessionId) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM session WHERE session_id = ?",
      variables: [Variable.withString(sessionId)],
    ).getSingleOrNull();
    return row == null ? null : _sessionFromRow(row);
  }

  /// Inserts unless the conversation already has a session; returns the stored one.
  Future<SessionRecord> insertSessionIfAbsent(SessionRecord s) async {
    await customStatement(
      "INSERT OR IGNORE INTO session (conversation_id, session_id, created_at_ms, created_by, app_build) VALUES (?, ?, ?, ?, ?)",
      [s.conversationId, s.sessionId, s.createdAtMs, s.createdBy, s.appBuild],
    );
    return (await sessionForConversation(s.conversationId))!;
  }

  Future<List<SessionRecord>> allSessions() async {
    final List<QueryRow> rows = await customSelect("SELECT * FROM session ORDER BY conversation_id").get();
    return [for (final QueryRow r in rows) _sessionFromRow(r)];
  }

  /// Removes everything recorded for a session (used when its conversation is deleted).
  Future<void> deleteSession(String sessionId) async {
    await transaction(() async {
      await customStatement("DELETE FROM token_probe WHERE session_id = ?", [sessionId]);
      await customStatement("DELETE FROM trace WHERE session_id = ?", [sessionId]);
      await customStatement("DELETE FROM request WHERE session_id = ?", [sessionId]);
      await customStatement("DELETE FROM segment WHERE session_id = ?", [sessionId]);
      await customStatement("DELETE FROM session WHERE session_id = ?", [sessionId]);
    });
  }

  // ---------------------------------------------------------------------------
  // Segments
  // ---------------------------------------------------------------------------

  SegmentRecord _segmentFromRow(QueryRow r) {
    final p = SegmentRecord.decodePayload(r.read<String>("payload"));
    return SegmentRecord(
      segmentId: r.read<String>("segment_id"),
      sessionId: r.read<String>("session_id"),
      ordinal: r.read<int>("ordinal"),
      modelKey: r.read<String>("model_key"),
      model: p.model,
      systemPrompt: p.systemPrompt,
      sampling: p.sampling,
      startedAtMs: r.read<int>("started_at_ms"),
      lastActivityAtMs: r.read<int>("last_activity_at_ms"),
      endedAtMs: r.readNullable<int>("ended_at_ms"),
      endReason: r.readNullable<String>("end_reason"),
    );
  }

  Future<List<SegmentRecord>> segments(String sessionId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM segment WHERE session_id = ? ORDER BY ordinal",
      variables: [Variable.withString(sessionId)],
    ).get();
    return [for (final QueryRow r in rows) _segmentFromRow(r)];
  }

  Future<SegmentRecord?> lastSegment(String sessionId) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM segment WHERE session_id = ? ORDER BY ordinal DESC LIMIT 1",
      variables: [Variable.withString(sessionId)],
    ).getSingleOrNull();
    return row == null ? null : _segmentFromRow(row);
  }

  Future<void> insertSegment(SegmentRecord s) async {
    await customStatement(
      "INSERT INTO segment (segment_id, session_id, ordinal, model_key, payload, started_at_ms, last_activity_at_ms, ended_at_ms, end_reason) "
      "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [s.segmentId, s.sessionId, s.ordinal, s.modelKey, s.encodePayload(), s.startedAtMs, s.lastActivityAtMs, s.endedAtMs, s.endReason],
    );
  }

  Future<void> touchSegment(String segmentId, int nowMs) async {
    await customStatement(
      "UPDATE segment SET last_activity_at_ms = MAX(last_activity_at_ms, ?) WHERE segment_id = ?",
      [nowMs, segmentId],
    );
  }

  Future<void> endSegment(String segmentId, {required int endedAtMs, required String reason}) async {
    await customStatement(
      "UPDATE segment SET ended_at_ms = ?, end_reason = ? WHERE segment_id = ? AND ended_at_ms IS NULL",
      [endedAtMs, reason, segmentId],
    );
  }

  // ---------------------------------------------------------------------------
  // Requests
  // ---------------------------------------------------------------------------

  RequestRecord _requestFromRow(QueryRow r) {
    final String? completion = r.readNullable<String>("completion");
    return RequestRecord(
      requestId: r.read<String>("request_id"),
      sessionId: r.read<String>("session_id"),
      segmentId: r.read<String>("segment_id"),
      conversationId: r.read<int>("conversation_id"),
      kind: RequestKind.fromWire(r.read<String>("kind")),
      responseMessageId: r.readNullable<int>("response_message_id"),
      payload: (jsonDecode(r.read<String>("payload")) as Map).cast<String, Object?>(),
      status: RequestStatus.fromWire(r.read<String>("status")),
      createdAtMs: r.read<int>("created_at_ms"),
      completedAtMs: r.readNullable<int>("completed_at_ms"),
      completion: completion == null ? null : (jsonDecode(completion) as Map).cast<String, Object?>(),
    );
  }

  Future<void> insertRequest(RequestRecord q) async {
    await customStatement(
      "INSERT INTO request (request_id, session_id, segment_id, conversation_id, kind, response_message_id, payload, status, "
      "created_at_ms, completed_at_ms, completion) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [
        q.requestId,
        q.sessionId,
        q.segmentId,
        q.conversationId,
        q.kind.wire,
        q.responseMessageId,
        jsonEncode(q.payload),
        q.status.wire,
        q.createdAtMs,
        q.completedAtMs,
        q.completion == null ? null : jsonEncode(q.completion),
      ],
    );
  }

  Future<RequestRecord?> request(String requestId) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM request WHERE request_id = ?",
      variables: [Variable.withString(requestId)],
    ).getSingleOrNull();
    return row == null ? null : _requestFromRow(row);
  }

  /// The newest response or continuation request that targets [messageId].
  Future<RequestRecord?> latestRequestForMessage(int messageId) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM request WHERE response_message_id = ? ORDER BY created_at_ms DESC, rowid DESC LIMIT 1",
      variables: [Variable.withInt(messageId)],
    ).getSingleOrNull();
    return row == null ? null : _requestFromRow(row);
  }

  Future<List<RequestRecord>> requests(String sessionId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM request WHERE session_id = ? ORDER BY created_at_ms, rowid",
      variables: [Variable.withString(sessionId)],
    ).get();
    return [for (final QueryRow r in rows) _requestFromRow(r)];
  }

  Future<void> completeRequest(
    String requestId, {
    required RequestStatus status,
    required int completedAtMs,
    required Map<String, Object?> completion,
  }) async {
    await customStatement(
      "UPDATE request SET status = ?, completed_at_ms = ?, completion = ? WHERE request_id = ?",
      [status.wire, completedAtMs, jsonEncode(completion), requestId],
    );
  }

  // ---------------------------------------------------------------------------
  // Traces
  // ---------------------------------------------------------------------------

  TraceRecord _traceFromRow(QueryRow r) => TraceRecord(
    traceId: r.read<String>("trace_id"),
    requestId: r.read<String>("request_id"),
    sessionId: r.read<String>("session_id"),
    segmentId: r.read<String>("segment_id"),
    kind: r.read<String>("kind"),
    payload: (jsonDecode(r.read<String>("payload")) as Map).cast<String, Object?>(),
    capturedAtMs: r.read<int>("captured_at_ms"),
  );

  Future<void> insertTrace(TraceRecord t) async {
    await customStatement(
      "INSERT INTO trace (trace_id, request_id, session_id, segment_id, kind, payload, captured_at_ms) VALUES (?, ?, ?, ?, ?, ?, ?)",
      [t.traceId, t.requestId, t.sessionId, t.segmentId, t.kind, jsonEncode(t.payload), t.capturedAtMs],
    );
  }

  Future<List<TraceRecord>> traces(String sessionId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM trace WHERE session_id = ? ORDER BY captured_at_ms, rowid",
      variables: [Variable.withString(sessionId)],
    ).get();
    return [for (final QueryRow r in rows) _traceFromRow(r)];
  }

  /// The most recent trace of [kind] across all sessions (used to detect a
  /// native trace that did not change since the previous capture).
  Future<TraceRecord?> latestTraceOfKind(String kind) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM trace WHERE kind = ? ORDER BY captured_at_ms DESC, rowid DESC LIMIT 1",
      variables: [Variable.withString(kind)],
    ).getSingleOrNull();
    return row == null ? null : _traceFromRow(row);
  }

  // ---------------------------------------------------------------------------
  // Token probes
  // ---------------------------------------------------------------------------

  TokenProbeRecord _probeFromRow(QueryRow r) => TokenProbeRecord(
    probeId: r.read<String>("probe_id"),
    requestId: r.read<String>("request_id"),
    sessionId: r.read<String>("session_id"),
    segmentId: r.read<String>("segment_id"),
    responseMessageId: r.readNullable<int>("response_message_id"),
    capturedAtMs: r.read<int>("captured_at_ms"),
    meta: (jsonDecode(r.read<String>("meta")) as Map).cast<String, Object?>(),
    blob: r.read<Uint8List>("blob"),
    resid: r.data.containsKey("resid") ? r.readNullable<Uint8List>("resid") : null,
  );

  Future<void> insertTokenProbe(TokenProbeRecord p) async {
    await customStatement(
      "INSERT INTO token_probe (probe_id, request_id, session_id, segment_id, response_message_id, captured_at_ms, meta, blob, resid) "
      "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [p.probeId, p.requestId, p.sessionId, p.segmentId, p.responseMessageId, p.capturedAtMs, jsonEncode(p.meta), p.blob, p.resid],
    );
  }

  Future<List<TokenProbeRecord>> tokenProbes(String sessionId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM token_probe WHERE session_id = ? ORDER BY captured_at_ms, rowid",
      variables: [Variable.withString(sessionId)],
    ).get();
    return [for (final QueryRow r in rows) _probeFromRow(r)];
  }

  Future<List<TokenProbeRecord>> tokenProbesForMessage(int messageId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM token_probe WHERE response_message_id = ? ORDER BY captured_at_ms, rowid",
      variables: [Variable.withInt(messageId)],
    ).get();
    return [for (final QueryRow r in rows) _probeFromRow(r)];
  }

  /// Response message IDs that have at least one residual capture (schema 1.2).
  Future<Set<int>> messagesWithResid() async {
    final List<QueryRow> rows = await customSelect(
      "SELECT DISTINCT response_message_id AS id FROM token_probe WHERE response_message_id IS NOT NULL AND resid IS NOT NULL",
    ).get();
    return {for (final QueryRow r in rows) r.read<int>("id")};
  }

  /// Response message IDs that have at least one capture.
  Future<Set<int>> messagesWithTokenProbes() async {
    final List<QueryRow> rows = await customSelect(
      "SELECT DISTINCT response_message_id AS id FROM token_probe WHERE response_message_id IS NOT NULL",
    ).get();
    return {for (final QueryRow r in rows) r.read<int>("id")};
  }
}
