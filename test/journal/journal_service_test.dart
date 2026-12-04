// Dart imports:
import 'dart:convert';
import 'dart:io';

// Package imports:
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/config.dart';
import 'package:zone/db/journal_db.dart';
import 'package:zone/func/journal/journal_export.dart';
import 'package:zone/func/journal/journal_service.dart';
import 'package:zone/func/journal/journal_snapshot.dart';
import 'package:zone/func/journal/logi_template.dart';
import 'package:zone/func/journal/praise_compose.dart';
import 'package:zone/func/journal/reward_target.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/model/message.dart';

/// User messages are stored as "text + separator + thinking footer", as the app does.
Message user(int id, String text) => Message(id: id, content: "$text${Config.userMsgModifierSep}", isMine: true, paused: false);

Message logi(int id, String text) => Message(id: id, content: text, isMine: false, paused: false, modelName: "Logi 13r3");

const String kSystem = "System: You are Logi, a small robot child. Your mom is Rüya.\n\n";

GenerationRecord recordFor({required int messageId, required int conversationId, required List<Message> before}) {
  final ({List<String> history, List<int?> ids}) h = historyWithIds(messages: before, newChatTemplate: "");
  return GenerationRecord(
    messageId: messageId,
    conversationId: conversationId,
    space: ChatSpace.chat,
    modelInput: h.history,
    modelInputMessageIds: h.ids,
    rawPrompt: kSystem,
    model: const {"name": "Logi 13r3", "file_name": "Logi-13r3-Q8_0.gguf", "path": "/models/Logi-13r3-Q8_0.gguf", "size": 1234, "mtime_ms": 99},
    templateId: kLogiTemplateId,
    tokenizerId: kTokenizerId,
    sampling: const {"preset": "fixed", "temperature": 1.0, "top_p": 0.3, "top_k": 0, "presence_penalty": 0.0, "frequency_penalty": 0.0, "penalty_decay": 0.996},
    batchSize: 1,
    multiRoute: false,
    webSearch: false,
    remoteRuntime: false,
    stateEpoch: 1,
    continuationCount: 0,
    createdAtMs: messageId,
    appBuild: "1010",
  );
}

/// Snapshot factory standing in for the app store: looks up the generation
/// record and the ancestors of the target in a fake conversation.
JournalSnapshotFactory factoryFor(JournalDatabase db, Map<int, List<Message>> conversations, {ChatSpace space = ChatSpace.chat}) {
  return (Message target) async {
    List<Message> ancestors = const [];
    int conversationId = 0;
    for (final MapEntry<int, List<Message>> c in conversations.entries) {
      final int i = c.value.indexWhere((Message m) => m.id == target.id);
      if (i < 0) continue;
      ancestors = c.value.sublist(0, i);
      conversationId = c.key;
    }
    final GenerationRecord? record = await db.generationRecord(target.id);
    return buildJournalSnapshot(
      space: space,
      conversationTitle: "conv $conversationId",
      target: target,
      ancestors: ancestors,
      record: record,
      newChatTemplate: "",
      currentRawPrompt: kSystem,
      currentModel: const {"name": "Logi 13r3"},
      currentSampling: const {"preset": "fixed"},
      siblingCount: 1,
      nowMs: 5000,
    );
  };
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory dir;
  late File file;

  setUp(() {
    dir = Directory.systemTemp.createTempSync("journal_test");
    file = File("${dir.path}/glitter_journal.sqlite");
  });

  tearDown(() {
    dir.deleteSync(recursive: true);
  });

  JournalDatabase open() => JournalDatabase(NativeDatabase(file));

  final List<Message> convA = [user(1000, "Count to three"), logi(1001, "One, two, three!"), user(1002, "Good job Logi!")];
  final List<Message> convB = [user(2000, "What colour is the sky?"), logi(2001, "Blue!"), user(2002, "hmm")];

  test("praise reward goes to the preceding Logi response and is idempotent", () async {
    final JournalDatabase db = open();
    final JournalService svc = JournalService(db, clock: () => 4242);
    final Map<int, List<Message>> convs = {1: convA};
    await db.putGenerationRecord(recordFor(messageId: 1001, conversationId: 1, before: convA.sublist(0, 1)));

    final ComposedSend sent = composeSend("Good job Logi!", starArmed: true);
    expect(sent.modelText, "Good job Logi!");
    expect(sent.praise, isNotNull);

    // Active branch before the praise (1002) was added.
    final List<Message> before = convA.sublist(0, 2);
    final PraiseRewardOutcome first = await svc.rewardFromPraise(
      conversationId: 1,
      activeMessagesBeforeSend: before,
      praiseMessageId: 1002,
      snapshotFor: factoryFor(db, convs),
    );
    expect(first.created, isTrue);
    expect(first.annotation!.targetMessageId, 1001);
    expect(first.annotation!.sourceMessageId, 1002);
    expect(first.annotation!.value, 1.0);

    // Same praise processed again (retry, double tap): no duplicate.
    final PraiseRewardOutcome again = await svc.rewardFromPraise(
      conversationId: 1,
      activeMessagesBeforeSend: before,
      praiseMessageId: 1002,
      snapshotFor: factoryFor(db, convs),
    );
    expect(again.created, isFalse);
    expect(again.annotation!.id, first.annotation!.id);
    expect(await db.rewardsForTarget(1001), hasLength(1));

    final List<JournalExample> examples = await db.allExamples();
    expect(examples, hasLength(1));
    expect(examples.single.type, JournalExampleType.reward);
    expect(examples.single.included, isTrue);
    expect(examples.single.autoCreated, isTrue);
    await db.close();
  });

  test("last message not from Logi and multiple conversations", () async {
    final JournalDatabase db = open();
    final JournalService svc = JournalService(db);
    final Map<int, List<Message>> convs = {1: convA, 2: convB};

    // Conversation B ends with the user's own "hmm"; praise still goes to 2001.
    final PraiseRewardOutcome b = await svc.rewardFromPraise(
      conversationId: 2,
      activeMessagesBeforeSend: convB,
      praiseMessageId: 2003,
      snapshotFor: factoryFor(db, convs),
    );
    expect(b.annotation!.targetMessageId, 2001);
    final PraiseRewardOutcome a = await svc.rewardFromPraise(
      conversationId: 1,
      activeMessagesBeforeSend: convA.sublist(0, 2),
      praiseMessageId: 1002,
      snapshotFor: factoryFor(db, convs),
    );
    expect(a.annotation!.targetMessageId, 1001);
    expect((await db.rewardsForConversation(1)).map((RewardAnnotation r) => r.targetMessageId), [1001]);
    expect((await db.rewardsForConversation(2)).map((RewardAnnotation r) => r.targetMessageId), [2001]);

    // No Logi response at all: nothing stored.
    final PraiseRewardOutcome none = await svc.rewardFromPraise(
      conversationId: 3,
      activeMessagesBeforeSend: [user(3000, "hello")],
      praiseMessageId: 3001,
      snapshotFor: factoryFor(db, convs),
    );
    expect(none.annotation, isNull);
    expect(none.miss, RewardTargetMiss.noLogiResponse);
    expect(await db.allRewards(), hasLength(2));
    await db.close();
  });

  test("direct star toggles, never stacks, and coexists with praise rewards", () async {
    final JournalDatabase db = open();
    final JournalService svc = JournalService(db);
    final JournalSnapshotFactory f = factoryFor(db, {1: convA});
    final Message target = convA[1];

    expect(await svc.toggleDirectReward(conversationId: 1, target: target, snapshotFor: f), isTrue);
    expect(await db.rewardsForTarget(1001), hasLength(1));
    expect(await svc.toggleDirectReward(conversationId: 1, target: target, snapshotFor: f), isFalse);
    expect(await db.rewardsForTarget(1001), isEmpty);
    expect(await db.allExamples(), isEmpty, reason: "unedited auto-created reward example goes away with its last reward");

    await svc.toggleDirectReward(conversationId: 1, target: target, snapshotFor: f);
    await svc.rewardFromPraise(conversationId: 1, activeMessagesBeforeSend: convA.sublist(0, 2), praiseMessageId: 1002, snapshotFor: f);
    await svc.rewardFromPraise(conversationId: 1, activeMessagesBeforeSend: convA.sublist(0, 2), praiseMessageId: 1002, snapshotFor: f);
    final List<RewardAnnotation> rewards = await db.rewardsForTarget(1001);
    expect(rewards, hasLength(2), reason: "one direct + one praise source");
    expect((await db.allExamples()).where((JournalExample e) => e.type == JournalExampleType.reward), hasLength(1));
    final JournalExample ex = (await db.allExamples()).single;
    expect(JournalService.effectiveRewardValue(ex, rewards), 1.0, reason: "values do not add up");

    // A filled star is an off switch: one tap clears the reply's rewards.
    expect(await svc.toggleDirectReward(conversationId: 1, target: target, snapshotFor: f), isFalse);
    expect(await db.rewardsForTarget(1001), isEmpty);
    expect(await svc.toggleDirectReward(conversationId: 1, target: target, snapshotFor: f), isTrue);
    expect(await db.rewardsForTarget(1001), hasLength(1));
    await db.close();
  });

  test("annotations can be edited and removed; edited examples are kept but excluded", () async {
    final JournalDatabase db = open();
    final JournalService svc = JournalService(db);
    final JournalSnapshotFactory f = factoryFor(db, {1: convA});
    final PraiseRewardOutcome o = await svc.rewardFromPraise(
      conversationId: 1,
      activeMessagesBeforeSend: convA.sublist(0, 2),
      praiseMessageId: 1002,
      snapshotFor: f,
    );
    await svc.editReward(o.annotation!.id, value: 0.5, reason: "counted correctly");
    final RewardAnnotation edited = (await db.reward(o.annotation!.id))!;
    expect(edited.value, 0.5);
    expect(edited.reason, "counted correctly");
    await svc.editReward(o.annotation!.id, value: 2.0, reason: "  ");
    expect((await db.reward(o.annotation!.id))!.reason, isNull);

    final JournalExample ex = (await db.allExamples()).single;
    await svc.editExample(ex.id, correctedResponse: "One, two, three! Done!", rewardReason: "nice");
    await svc.removeReward(o.annotation!.id);
    expect(await db.allRewards(), isEmpty);
    final JournalExample kept = (await db.allExamples()).single;
    expect(kept.included, isFalse);
    expect(kept.correctedResponse, "One, two, three! Done!");
    await db.close();
  });

  test("everything persists across an app restart (close and reopen)", () async {
    JournalDatabase db = open();
    JournalService svc = JournalService(db);
    final String ns = await db.installNamespace();
    await db.tagConversation(7, ChatSpace.learning, nowMs: 1);
    await db.putGenerationRecord(recordFor(messageId: 1001, conversationId: 1, before: convA.sublist(0, 1)));
    final PraiseRewardOutcome o = await svc.rewardFromPraise(
      conversationId: 1,
      activeMessagesBeforeSend: convA.sublist(0, 2),
      praiseMessageId: 1002,
      snapshotFor: factoryFor(db, {1: convA}),
    );
    await svc.saveExchange(conversationId: 1, target: convA[1], snapshotFor: factoryFor(db, {1: convA}));
    await db.putModelHash(path: "/m.gguf", size: 1, mtimeMs: 2, sha256: "ab", nowMs: 3);
    await db.close();

    db = open();
    svc = JournalService(db);
    expect(await db.installNamespace(), ns, reason: "UUIDs stay stable after restart");
    expect(await db.spaceOf(7), ChatSpace.learning);
    expect(await db.conversationIdsIn(ChatSpace.learning), {7});
    expect((await db.generationRecord(1001))!.modelInput, ["Count to three"]);
    expect((await db.reward(o.annotation!.id))!.sourceMessageId, 1002);
    final List<JournalExample> all = await svc.allExamples();
    expect(all.map((JournalExample e) => e.type).toSet(), {JournalExampleType.reward, JournalExampleType.sft});
    expect(await db.modelHash(path: "/m.gguf", size: 1, mtimeMs: 2), "ab");

    // Saving the same exchange again after restart returns the same example.
    final ({JournalExample example, bool created}) again = await svc.saveExchange(
      conversationId: 1,
      target: convA[1],
      snapshotFor: factoryFor(db, {1: convA}),
    );
    expect(again.created, isFalse);
    await db.close();
  });

  test("journal edits never touch the snapshot of the original chat", () async {
    final JournalDatabase db = open();
    final JournalService svc = JournalService(db);
    final List<Message> live = [...convA];
    final ({JournalExample example, bool created}) saved = await svc.saveExchange(
      conversationId: 1,
      target: live[1],
      snapshotFor: factoryFor(db, {1: live}),
    );
    live[1] = logi(1001, "changed later in chat");
    await svc.editExample(saved.example.id, correctedResponse: "One, two, three, four!");
    final JournalExample ex = (await db.example(saved.example.id))!;
    expect(ex.snapshot.originalResponse, "One, two, three!");
    expect(ex.targetResponse, "One, two, three, four!");
    final ({JournalExample example, bool created}) pref = await svc.preferenceFrom(ex.id);
    expect(pref.example.type, JournalExampleType.preference);
    expect(pref.example.chosen, "One, two, three, four!");
    expect(pref.example.rejected, "One, two, three!");
    await svc.setIncluded(pref.example.id, false);
    expect((await db.example(pref.example.id))!.included, isFalse);
    await svc.deleteExample(pref.example.id);
    expect(await db.example(pref.example.id), isNull);
    await db.close();
  });

  test("snapshot provenance: recorded input is reconstructible, legacy is not", () async {
    final JournalDatabase db = open();
    await db.putGenerationRecord(recordFor(messageId: 1001, conversationId: 1, before: convA.sublist(0, 1)));
    final JournalSnapshotFactory f = factoryFor(db, {1: convA, 2: convB});
    final JournalSnapshot withRecord = await f(convA[1]);
    expect(withRecord.provenance["context_reconstructible"], isTrue);
    expect(withRecord.provenance["state_continuous_from_start"], isTrue);
    expect(withRecord.provenance["context_modified_after_generation"], isFalse);
    expect(withRecord.samplingSource, "generation_record");
    expect(withRecord.templateId, kLogiTemplateId);
    expect(withRecord.systemPrompt, kSystem);
    expect(withRecord.context.single.messageId, 1000);

    final JournalSnapshot legacy = await f(convB[1]);
    expect(legacy.provenance["context_reconstructible"], isFalse);
    expect(legacy.provenance["generation_record"], "missing");
    expect(legacy.provenance["context_reconstructible_reason"], isA<String>());
    expect(legacy.samplingSource, "current_config_at_snapshot");

    // Editing the context after generation is detected.
    final JournalSnapshot modified = await factoryFor(db, {
      1: [user(1000, "Count to FOUR"), convA[1]],
    })(convA[1]);
    expect(modified.provenance["context_modified_after_generation"], isTrue);
    expect(modified.context.single.content, "Count to three", reason: "export keeps what the model actually saw");
    await db.close();
  });

  test("export: valid UTF-8 JSONL, required fields, manifest counts, no stars in text", () async {
    final JournalDatabase db = open();
    final JournalService svc = JournalService(db);
    final String ns = await db.installNamespace();
    final List<Message> conv = [
      user(1000, "Sag hallo, Logi 🌸"),
      logi(1001, "Hallo, Mama! Grüße \x17inside"),
      user(1002, "Good job Logi!"),
    ];
    await db.putGenerationRecord(recordFor(messageId: 1001, conversationId: 1, before: conv.sublist(0, 1)));
    final JournalSnapshotFactory f = factoryFor(db, {1: conv});
    final ComposedSend composed = composeSend("Good job Logi!", starArmed: true);
    await svc.rewardFromPraise(
      conversationId: 1,
      activeMessagesBeforeSend: conv.sublist(0, 2),
      praiseMessageId: 1002,
      value: composed.praise!.value,
      snapshotFor: f,
    );
    final ({JournalExample example, bool created}) sft = await svc.saveExchange(conversationId: 1, target: conv[1], snapshotFor: f);
    await svc.editExample(sft.example.id, correctedResponse: "Hallo, Mama! 💖");
    final ({JournalExample example, bool created}) pref = await svc.preferenceFrom(sft.example.id);
    await svc.setIncluded(pref.example.id, false);

    final List<JournalExample> examples = await svc.allExamples();
    final Map<int, List<RewardAnnotation>> rewards = {1001: await db.rewardsForTarget(1001)};
    JournalExportBundle bundle = buildJournalExport(
      examples: examples,
      rewardsByTarget: rewards,
      namespace: ns,
      includeExcluded: false,
      app: const {"name": "RWKV Glitter", "version": "4.9.3", "build_number": "1010"},
      exportedAt: DateTime.utc(2026, 12, 4),
      modelHashes: const {"/models/Logi-13r3-Q8_0.gguf|1234|99": "deadbeef"},
      fileBaseName: "logi-journal",
    );
    expect(bundle.lines, hasLength(2), reason: "excluded preference left out by default");
    final Map<String, Object?> counts = bundle.manifest["counts"] as Map<String, Object?>;
    expect(counts["total"], 2);
    expect((counts["by_type"] as Map)["reward"], 1);
    expect((counts["by_type"] as Map)["sft"], 1);
    expect((counts["by_type"] as Map)["preference"], 0);

    bundle = buildJournalExport(
      examples: examples,
      rewardsByTarget: rewards,
      namespace: ns,
      includeExcluded: true,
      app: const {"name": "RWKV Glitter", "version": "4.9.3", "build_number": "1010"},
      exportedAt: DateTime.utc(2026, 12, 4),
      modelHashes: const {"/models/Logi-13r3-Q8_0.gguf|1234|99": "deadbeef"},
      fileBaseName: "logi-journal",
    );
    expect(bundle.lines, hasLength(3));
    expect(((bundle.manifest["counts"] as Map)["by_type"] as Map)["preference"], 1);
    expect((bundle.manifest["counts"] as Map)["excluded"], 1);

    // Round-trip through UTF-8 bytes exactly as written to disk.
    final List<int> bytes = utf8.encode(bundle.jsonl);
    final List<String> lines = const LineSplitter().convert(utf8.decode(bytes));
    expect(lines, hasLength(3));
    final Set<String> types = {};
    for (final String line in lines) {
      final Map<String, dynamic> j = jsonDecode(line) as Map<String, dynamic>;
      types.add(j["type"] as String);
      for (final String key in ["schema", "schema_version", "id", "type", "included", "created_at", "conversation", "messages", "response", "text", "model", "template", "tokenizer", "sampling", "provenance", "system_prompt"]) {
        expect(j.containsKey(key), isTrue, reason: "missing $key");
      }
      final Map<String, dynamic> conversation = j["conversation"] as Map<String, dynamic>;
      expect(RegExp(r"^[0-9a-f]{8}-[0-9a-f]{4}-5[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$").hasMatch(conversation["id"] as String), isTrue);
      final List<dynamic> messages = j["messages"] as List<dynamic>;
      expect((messages.first as Map)["role"], "user");
      expect((messages.first as Map)["content"], "Sag hallo, Logi 🌸");
      expect(((j["response"] as Map)["original"] as String).contains("\x17"), isTrue, reason: "control token survives JSON");
      expect((j["model"] as Map)["sha256"], "deadbeef");
      expect((j["template"] as Map)["id"], kLogiTemplateId);
      expect((j["provenance"] as Map)["context_reconstructible"], isTrue);
      expect(j["system_prompt"], kSystem);
      final Map<String, dynamic> text = j["type"] == "preference"
          ? (j["text"] as Map<String, dynamic>)["chosen"] as Map<String, dynamic>
          : j["text"] as Map<String, dynamic>;
      final String full = text["full"] as String;
      final List<dynamic> span = (text["response_span"] as Map)["codepoints"] as List<dynamic>;
      final String response = String.fromCharCodes(full.runes.toList().sublist(span[0] as int, span[1] as int));
      expect(response.endsWith("\x17"), isTrue);
      // Stars are metadata only.
      for (final String s in ["★", "⭐", "☆"]) {
        expect(full.contains(s), isFalse);
        expect(line.contains(s), isFalse);
      }
      for (final dynamic m in messages) {
        expect(((m as Map)["content"] as String).contains("star"), isFalse);
      }
    }
    expect(types, {"sft", "reward", "preference"});
    final Map<String, dynamic> reward = (lines.map((String l) => jsonDecode(l) as Map<String, dynamic>).firstWhere((Map<String, dynamic> j) => j["type"] == "reward"))["reward"] as Map<String, dynamic>;
    expect(reward["value"], 1.0);
    expect(((reward["annotations"] as List).single as Map)["source_kind"], "praise");

    final Map<String, dynamic> manifest = jsonDecode(bundle.manifestJson) as Map<String, dynamic>;
    expect(manifest["schema_version"], 1);
    expect(manifest["field_definitions"], isA<Map<String, dynamic>>());
    expect(((manifest["training_metadata"] as Map)["templates"] as List).single["id"], kLogiTemplateId);
    expect(bundle.transcript.contains("Hallo, Mama! 💖"), isTrue);
    await db.close();
  });
}
