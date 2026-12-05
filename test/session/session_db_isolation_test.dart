// Dart imports:
import 'dart:io';

// Package imports:
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/db/db.dart';
import 'package:zone/db/journal_db.dart';
import 'package:zone/db/session_db.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/model/message.dart' as model;

import 'session_fixtures.dart';

/// Session data lives in its own SQLite file. The chat database keeps schema
/// version 8 and its rows, and the journal database is untouched.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test("session recording leaves the chat and journal databases unchanged", () async {
    final Directory dir = Directory.systemTemp.createTempSync("session_isolation");
    final File chatFile = File("${dir.path}/rwkv_db.sqlite");
    final File journalFile = File("${dir.path}/glitter_journal.sqlite");
    final File sessionFile = File("${dir.path}/glitter_sessions.sqlite");

    AppDatabase chat = AppDatabase(NativeDatabase(chatFile));
    expect(chat.schemaVersion, 8);
    await chat.customStatement(
      "INSERT INTO conv (created_at_u_s, updated_at_u_s, title, subtitle, data, app_build_number) VALUES (?, ?, ?, ?, ?, ?)",
      [111, 222, "Counting", null, '{"root_id":0,"nodes":[{"id":0,"children_ids":[],"latest_id":null}]}', "1012"],
    );
    await chat.upsertMsg(const model.Message(id: 1000, content: "Count to three", isMine: true, paused: false));
    await chat.close();
    final JournalDatabase journal = JournalDatabase(NativeDatabase(journalFile));
    final String ns = await journal.installNamespace();
    await journal.close();

    final SessionDatabase sessions = SessionDatabase(NativeDatabase(sessionFile));
    expect(sessions.schemaVersion, 3);
    await recordResponse(
      SessionService(sessions),
      conversationId: 111,
      responseId: 1001,
      history: ["Count to three"],
      ids: [1000],
      nowMs: 1001,
    );
    final List<QueryRow> sTables = await sessions.customSelect("SELECT name FROM sqlite_master WHERE type = 'table'").get();
    expect({
      for (final QueryRow r in sTables) r.read<String>("name"),
    }, containsAll(["session_meta", "session", "segment", "request", "trace", "token_probe"]));
    await sessions.close();

    chat = AppDatabase(NativeDatabase(chatFile));
    final List<QueryRow> tables = await chat.customSelect("SELECT name FROM sqlite_master WHERE type = 'table'").get();
    final Set<String> names = {for (final QueryRow r in tables) r.read<String>("name")};
    expect(names.intersection({"session", "segment", "request", "trace", "session_meta", "token_probe"}), isEmpty);
    expect(await chat.getMessagesByIds([1000]), hasLength(1));
    final QueryRow v = await chat.customSelect("PRAGMA user_version").getSingle();
    expect(v.read<int>("user_version"), 8);
    await chat.close();

    final JournalDatabase journalAgain = JournalDatabase(NativeDatabase(journalFile));
    expect(await journalAgain.installNamespace(), ns);
    final List<QueryRow> jTables = await journalAgain.customSelect("SELECT name FROM sqlite_master WHERE type = 'table'").get();
    expect({for (final QueryRow r in jTables) r.read<String>("name")}.intersection({"session", "segment", "request", "trace"}), isEmpty);
    await journalAgain.close();
    dir.deleteSync(recursive: true);
  });
}
