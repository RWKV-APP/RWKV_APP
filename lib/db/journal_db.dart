// Package imports:
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

// Project imports:
import 'package:zone/func/journal/journal_ids.dart';
import 'package:zone/model/journal.dart';

/// Local store for the Training Journal, reward annotations, per-response
/// generation records and conversation areas (Chat / Learning).
///
/// It lives in its own SQLite file (`glitter_journal.sqlite`) next to the chat
/// database, so the chat database schema (version 8) and its rows are never
/// touched. Schema changes here must stay additive: new tables or new
/// nullable columns in a new `_migrateTo<N>` step.
class JournalDatabase extends GeneratedDatabase {
  JournalDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  static const String databaseName = "glitter_journal";

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: databaseName,
      native: const DriftNativeOptions(databaseDirectory: getApplicationSupportDirectory),
    );
  }

  @override
  Iterable<TableInfo<Table, dynamic>> get allTables => const [];

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await _migrateTo1();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Additive steps only. Version 1 is the first schema.
        if (from < 1) await _migrateTo1();
      },
    );
  }

  Future<void> _migrateTo1() async {
    await customStatement("CREATE TABLE IF NOT EXISTS journal_meta (key TEXT NOT NULL PRIMARY KEY, value TEXT NOT NULL)");
    await customStatement(
      "CREATE TABLE IF NOT EXISTS conversation_space ("
      "conversation_id INTEGER NOT NULL PRIMARY KEY, space TEXT NOT NULL, created_at_ms INTEGER NOT NULL)",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS generation_record ("
      "message_id INTEGER NOT NULL PRIMARY KEY, conversation_id INTEGER NOT NULL, payload TEXT NOT NULL, created_at_ms INTEGER NOT NULL)",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS reward_annotation ("
      "id TEXT NOT NULL PRIMARY KEY, conversation_id INTEGER NOT NULL, target_message_id INTEGER NOT NULL, "
      "source_key TEXT NOT NULL, source_kind TEXT NOT NULL, source_message_id INTEGER, value REAL NOT NULL, reason TEXT, "
      "created_at_ms INTEGER NOT NULL, updated_at_ms INTEGER NOT NULL, UNIQUE(target_message_id, source_key))",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS journal_example ("
      "id TEXT NOT NULL PRIMARY KEY, type TEXT NOT NULL, target_message_id INTEGER NOT NULL, conversation_id INTEGER NOT NULL, "
      "included INTEGER NOT NULL, auto_created INTEGER NOT NULL, edited INTEGER NOT NULL, snapshot TEXT NOT NULL, "
      "corrected_response TEXT, reward_value REAL, reward_reason TEXT, chosen TEXT, rejected TEXT, note TEXT, "
      "created_at_ms INTEGER NOT NULL, updated_at_ms INTEGER NOT NULL, UNIQUE(target_message_id, type))",
    );
    await customStatement(
      "CREATE TABLE IF NOT EXISTS model_hash ("
      "path TEXT NOT NULL, size INTEGER NOT NULL, mtime_ms INTEGER NOT NULL, sha256 TEXT NOT NULL, computed_at_ms INTEGER NOT NULL, "
      "PRIMARY KEY(path, size, mtime_ms))",
    );
  }

  // ---------------------------------------------------------------------------
  // Meta
  // ---------------------------------------------------------------------------

  /// Random per-install namespace used to derive stable message and conversation UUIDs.
  Future<String> installNamespace() async {
    final QueryRow? row = await customSelect(
      "SELECT value FROM journal_meta WHERE key = ?",
      variables: [Variable.withString("install_namespace")],
    ).getSingleOrNull();
    if (row != null) return row.read<String>("value");
    final String created = uuidV4();
    await customStatement("INSERT OR IGNORE INTO journal_meta (key, value) VALUES (?, ?)", ["install_namespace", created]);
    final QueryRow again = await customSelect(
      "SELECT value FROM journal_meta WHERE key = ?",
      variables: [Variable.withString("install_namespace")],
    ).getSingle();
    return again.read<String>("value");
  }

  // ---------------------------------------------------------------------------
  // Conversation areas
  // ---------------------------------------------------------------------------

  Future<void> tagConversation(int conversationId, ChatSpace space, {required int nowMs}) async {
    await customStatement(
      "INSERT OR IGNORE INTO conversation_space (conversation_id, space, created_at_ms) VALUES (?, ?, ?)",
      [conversationId, space.name, nowMs],
    );
  }

  Future<ChatSpace> spaceOf(int conversationId) async {
    final QueryRow? row = await customSelect(
      "SELECT space FROM conversation_space WHERE conversation_id = ?",
      variables: [Variable.withInt(conversationId)],
    ).getSingleOrNull();
    if (row == null) return ChatSpace.chat;
    return ChatSpace.fromName(row.read<String>("space"));
  }

  Future<Set<int>> conversationIdsIn(ChatSpace space) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT conversation_id FROM conversation_space WHERE space = ?",
      variables: [Variable.withString(space.name)],
    ).get();
    return {for (final QueryRow r in rows) r.read<int>("conversation_id")};
  }

  Future<void> untagConversation(int conversationId) async {
    await customStatement("DELETE FROM conversation_space WHERE conversation_id = ?", [conversationId]);
  }

  // ---------------------------------------------------------------------------
  // Generation records
  // ---------------------------------------------------------------------------

  Future<void> putGenerationRecord(GenerationRecord record) async {
    await customStatement(
      "INSERT OR REPLACE INTO generation_record (message_id, conversation_id, payload, created_at_ms) VALUES (?, ?, ?, ?)",
      [record.messageId, record.conversationId, record.encode(), record.createdAtMs],
    );
  }

  Future<GenerationRecord?> generationRecord(int messageId) async {
    final QueryRow? row = await customSelect(
      "SELECT payload FROM generation_record WHERE message_id = ?",
      variables: [Variable.withInt(messageId)],
    ).getSingleOrNull();
    if (row == null) return null;
    return GenerationRecord.decode(row.read<String>("payload"));
  }

  // ---------------------------------------------------------------------------
  // Reward annotations
  // ---------------------------------------------------------------------------

  RewardAnnotation _rewardFromRow(QueryRow r) {
    return RewardAnnotation(
      id: r.read<String>("id"),
      conversationId: r.read<int>("conversation_id"),
      targetMessageId: r.read<int>("target_message_id"),
      sourceKind: RewardSourceKind.fromName(r.read<String>("source_kind")),
      sourceMessageId: r.readNullable<int>("source_message_id"),
      value: r.read<double>("value"),
      reason: r.readNullable<String>("reason"),
      createdAtMs: r.read<int>("created_at_ms"),
      updatedAtMs: r.read<int>("updated_at_ms"),
    );
  }

  Future<RewardAnnotation?> rewardBySource(int targetMessageId, String sourceKey) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM reward_annotation WHERE target_message_id = ? AND source_key = ?",
      variables: [Variable.withInt(targetMessageId), Variable.withString(sourceKey)],
    ).getSingleOrNull();
    if (row == null) return null;
    return _rewardFromRow(row);
  }

  Future<RewardAnnotation?> reward(String id) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM reward_annotation WHERE id = ?",
      variables: [Variable.withString(id)],
    ).getSingleOrNull();
    if (row == null) return null;
    return _rewardFromRow(row);
  }

  /// Inserts the annotation unless one with the same (target, source) exists,
  /// in which case the existing one is returned unchanged.
  Future<({RewardAnnotation annotation, bool created})> insertRewardIfAbsent(RewardAnnotation a) async {
    final int changed = await customUpdate(
      "INSERT OR IGNORE INTO reward_annotation "
      "(id, conversation_id, target_message_id, source_key, source_kind, source_message_id, value, reason, created_at_ms, updated_at_ms) "
      "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      variables: [
        Variable.withString(a.id),
        Variable.withInt(a.conversationId),
        Variable.withInt(a.targetMessageId),
        Variable.withString(a.sourceKey),
        Variable.withString(a.sourceKind.name),
        Variable<int>(a.sourceMessageId),
        Variable.withReal(a.value),
        Variable<String>(a.reason),
        Variable.withInt(a.createdAtMs),
        Variable.withInt(a.updatedAtMs),
      ],
      updateKind: UpdateKind.insert,
    );
    final RewardAnnotation? stored = await rewardBySource(a.targetMessageId, a.sourceKey);
    return (annotation: stored!, created: changed > 0);
  }

  Future<void> updateReward(String id, {required double value, required String? reason, required int nowMs}) async {
    await customStatement(
      "UPDATE reward_annotation SET value = ?, reason = ?, updated_at_ms = ? WHERE id = ?",
      [value, reason, nowMs, id],
    );
  }

  Future<void> deleteReward(String id) async {
    await customStatement("DELETE FROM reward_annotation WHERE id = ?", [id]);
  }

  Future<List<RewardAnnotation>> rewardsForTarget(int targetMessageId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM reward_annotation WHERE target_message_id = ? ORDER BY created_at_ms",
      variables: [Variable.withInt(targetMessageId)],
    ).get();
    return [for (final QueryRow r in rows) _rewardFromRow(r)];
  }

  Future<List<RewardAnnotation>> rewardsForConversation(int conversationId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM reward_annotation WHERE conversation_id = ? ORDER BY created_at_ms",
      variables: [Variable.withInt(conversationId)],
    ).get();
    return [for (final QueryRow r in rows) _rewardFromRow(r)];
  }

  Future<List<RewardAnnotation>> allRewards() async {
    final List<QueryRow> rows = await customSelect("SELECT * FROM reward_annotation ORDER BY created_at_ms").get();
    return [for (final QueryRow r in rows) _rewardFromRow(r)];
  }

  // ---------------------------------------------------------------------------
  // Journal examples
  // ---------------------------------------------------------------------------

  JournalExample _exampleFromRow(QueryRow r) {
    return JournalExample(
      id: r.read<String>("id"),
      type: JournalExampleType.fromName(r.read<String>("type")),
      targetMessageId: r.read<int>("target_message_id"),
      conversationId: r.read<int>("conversation_id"),
      included: r.read<int>("included") != 0,
      autoCreated: r.read<int>("auto_created") != 0,
      edited: r.read<int>("edited") != 0,
      snapshot: JournalSnapshot.decode(r.read<String>("snapshot")),
      correctedResponse: r.readNullable<String>("corrected_response"),
      rewardValue: r.readNullable<double>("reward_value"),
      rewardReason: r.readNullable<String>("reward_reason"),
      chosen: r.readNullable<String>("chosen"),
      rejected: r.readNullable<String>("rejected"),
      note: r.readNullable<String>("note"),
      createdAtMs: r.read<int>("created_at_ms"),
      updatedAtMs: r.read<int>("updated_at_ms"),
    );
  }

  /// Inserts the example unless one of the same type already exists for the
  /// same target message. Returns the stored example and whether it is new.
  Future<({JournalExample example, bool created})> insertExampleIfAbsent(JournalExample e) async {
    final int changed = await customUpdate(
      "INSERT OR IGNORE INTO journal_example "
      "(id, type, target_message_id, conversation_id, included, auto_created, edited, snapshot, corrected_response, "
      "reward_value, reward_reason, chosen, rejected, note, created_at_ms, updated_at_ms) "
      "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      variables: [
        Variable.withString(e.id),
        Variable.withString(e.type.name),
        Variable.withInt(e.targetMessageId),
        Variable.withInt(e.conversationId),
        Variable.withInt(e.included ? 1 : 0),
        Variable.withInt(e.autoCreated ? 1 : 0),
        Variable.withInt(e.edited ? 1 : 0),
        Variable.withString(e.snapshot.encode()),
        Variable<String>(e.correctedResponse),
        Variable<double>(e.rewardValue),
        Variable<String>(e.rewardReason),
        Variable<String>(e.chosen),
        Variable<String>(e.rejected),
        Variable<String>(e.note),
        Variable.withInt(e.createdAtMs),
        Variable.withInt(e.updatedAtMs),
      ],
      updateKind: UpdateKind.insert,
    );
    final JournalExample? stored = await exampleFor(e.targetMessageId, e.type);
    return (example: stored!, created: changed > 0);
  }

  Future<JournalExample?> exampleFor(int targetMessageId, JournalExampleType type) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM journal_example WHERE target_message_id = ? AND type = ?",
      variables: [Variable.withInt(targetMessageId), Variable.withString(type.name)],
    ).getSingleOrNull();
    if (row == null) return null;
    return _exampleFromRow(row);
  }

  Future<JournalExample?> example(String id) async {
    final QueryRow? row = await customSelect(
      "SELECT * FROM journal_example WHERE id = ?",
      variables: [Variable.withString(id)],
    ).getSingleOrNull();
    if (row == null) return null;
    return _exampleFromRow(row);
  }

  Future<List<JournalExample>> allExamples() async {
    final List<QueryRow> rows = await customSelect("SELECT * FROM journal_example ORDER BY created_at_ms DESC").get();
    return [for (final QueryRow r in rows) _exampleFromRow(r)];
  }

  Future<List<JournalExample>> examplesForTarget(int targetMessageId) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT * FROM journal_example WHERE target_message_id = ? ORDER BY created_at_ms",
      variables: [Variable.withInt(targetMessageId)],
    ).get();
    return [for (final QueryRow r in rows) _exampleFromRow(r)];
  }

  Future<Set<int>> targetsWithExample(int conversationId, JournalExampleType type) async {
    final List<QueryRow> rows = await customSelect(
      "SELECT target_message_id FROM journal_example WHERE conversation_id = ? AND type = ?",
      variables: [Variable.withInt(conversationId), Variable.withString(type.name)],
    ).get();
    return {for (final QueryRow r in rows) r.read<int>("target_message_id")};
  }

  /// Writes the editable fields of [e]. The snapshot is never rewritten.
  Future<void> updateExample(JournalExample e) async {
    await customStatement(
      "UPDATE journal_example SET included = ?, edited = ?, corrected_response = ?, reward_value = ?, reward_reason = ?, "
      "chosen = ?, rejected = ?, note = ?, updated_at_ms = ? WHERE id = ?",
      [
        e.included ? 1 : 0,
        e.edited ? 1 : 0,
        e.correctedResponse,
        e.rewardValue,
        e.rewardReason,
        e.chosen,
        e.rejected,
        e.note,
        e.updatedAtMs,
        e.id,
      ],
    );
  }

  Future<void> deleteExample(String id) async {
    await customStatement("DELETE FROM journal_example WHERE id = ?", [id]);
  }

  // ---------------------------------------------------------------------------
  // Model hashes
  // ---------------------------------------------------------------------------

  Future<String?> modelHash({required String path, required int size, required int mtimeMs}) async {
    final QueryRow? row = await customSelect(
      "SELECT sha256 FROM model_hash WHERE path = ? AND size = ? AND mtime_ms = ?",
      variables: [Variable.withString(path), Variable.withInt(size), Variable.withInt(mtimeMs)],
    ).getSingleOrNull();
    return row?.read<String>("sha256");
  }

  Future<void> putModelHash({required String path, required int size, required int mtimeMs, required String sha256, required int nowMs}) async {
    await customStatement(
      "INSERT OR REPLACE INTO model_hash (path, size, mtime_ms, sha256, computed_at_ms) VALUES (?, ?, ?, ?, ?)",
      [path, size, mtimeMs, sha256, nowMs],
    );
  }
}
