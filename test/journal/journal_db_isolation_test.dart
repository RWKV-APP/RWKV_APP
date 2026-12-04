// Dart imports:
import 'dart:io';

// Package imports:
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/db/db.dart';
import 'package:zone/db/journal_db.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/model/message.dart' as model;

/// The journal lives in its own SQLite file. The chat database keeps schema
/// version 8 and its rows are untouched by anything the journal does.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test("chat database schema is unchanged and its rows survive journal use and restarts", () async {
    final Directory dir = Directory.systemTemp.createTempSync("journal_isolation");
    final File chatFile = File("${dir.path}/rwkv_db.sqlite");
    final File journalFile = File("${dir.path}/glitter_journal.sqlite");

    AppDatabase chat = AppDatabase(NativeDatabase(chatFile));
    expect(chat.schemaVersion, 8);
    await chat.customStatement(
      "INSERT INTO conv (created_at_u_s, updated_at_u_s, title, subtitle, data, app_build_number) VALUES (?, ?, ?, ?, ?, ?)",
      [111, 222, "Counting with Logi", "One, two, three!", '{"id":0,"children":[]}', "768"],
    );
    await chat.upsertMsg(const model.Message(id: 1000, content: "Count to three", isMine: true, paused: false));
    await chat.upsertMsg(const model.Message(id: 1001, content: "One, two, three!\x17", isMine: false, paused: false, modelName: "Logi"));
    await chat.close();

    final JournalDatabase journal = JournalDatabase(NativeDatabase(journalFile));
    await journal.tagConversation(111, ChatSpace.learning, nowMs: 1);
    await journal.installNamespace();
    await journal.close();

    chat = AppDatabase(NativeDatabase(chatFile));
    final List<ConversationData> convs = await chat.select(chat.conversation).get();
    expect(convs, hasLength(1));
    expect(convs.single.title, "Counting with Logi");
    final List<model.Message> msgs = await chat.getMessagesByIds([1000, 1001]);
    expect(msgs, hasLength(2));
    expect(msgs.firstWhere((model.Message m) => m.id == 1001).content, "One, two, three!\x17");
    final List<QueryRow> tables = await chat.customSelect("SELECT name FROM sqlite_master WHERE type = 'table'").get();
    final Set<String> names = {for (final QueryRow r in tables) r.read<String>("name")};
    expect(names.any((String n) => n.startsWith("journal") || n.startsWith("reward") || n.startsWith("generation")), isFalse);
    await chat.close();
    dir.deleteSync(recursive: true);
  });
}
