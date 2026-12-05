// Dart imports:
import 'dart:convert';

// Package imports:
import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/config.dart';
import 'package:zone/db/db.dart';
import 'package:zone/func/journal/logi_template.dart';
import 'package:zone/func/session/evaluated_prompt.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/model/message.dart';
import 'package:zone/model/msg_node.dart';
import 'package:zone/model/session.dart';

import 'session_fixtures.dart';

const int kConv = 1764817800000000; // microseconds
const int kU1 = 1764817800001;
const int kB1 = 1764817800002;
const int kU2 = 1764817800010;
const int kB2 = 1764817800011;
const int kB2alt = 1764817800020; // regenerated reply on another branch

Future<({StoredConversation conv, SessionData data, SessionService service})> fixture(AppDatabase chat) async {
  final MsgNode root = MsgNode(0, createAtInUS: kConv);
  final MsgNode u1 = root.add(MsgNode(kU1));
  final MsgNode b1 = u1.add(MsgNode(kB1));
  final MsgNode u2 = b1.add(MsgNode(kU2));
  u2.add(MsgNode(kB2alt));
  u2.add(MsgNode(kB2)); // latest
  final StoredConversation conv = await storeAndRead(chat, kConv, root, [
    user(kU1, "Hi Logi!"),
    bot(kB1, "Hi mom!\x17"),
    user(kU2, "Count to three. Ünïcödé ok?"),
    bot(kB2alt, "One, two.\x17"),
    bot(kB2, "One, two, three!\x17"),
  ]);
  final SessionService service = memoryService();
  // The session starts before the first message (recorded from its first request).
  await recordResponse(service, conversationId: kConv, responseId: kB1, history: ["Hi Logi!"], ids: [kU1], nowMs: kB1);
  await service.completeForMessage(
    kB1,
    status: RequestStatus.completed,
    completion: const {"response_text_at_completion": "Hi mom!"},
    nowMs: kB1 + 900,
  );
  await recordResponse(
    service,
    conversationId: kConv,
    responseId: kB2alt,
    history: ["Hi Logi!", "Hi mom!", "Count to three. Ünïcödé ok?"],
    ids: [kU1, kB1, kU2],
    nowMs: kB2alt,
  );
  await recordResponse(
    service,
    conversationId: kConv,
    responseId: kB2,
    history: ["Hi Logi!", "Hi mom!", "Count to three. Ünïcödé ok?"],
    ids: [kU1, kB1, kU2],
    nowMs: kB2,
    model: kLogiB,
  );
  return (conv: conv, data: (await service.load(kConv))!, service: service);
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test("JSON export holds exactly the stored messages with speaker, order and timestamps", () async {
    final AppDatabase chat = memoryChat();
    final f = await fixture(chat);
    final List<Message> stored = await chat.getMessagesByIds([kU1, kB1, kU2, kB2, kB2alt]);
    final Map<int, Message> byId = {for (final Message m in stored) m.id: m};

    final Map<String, Object?> doc = buildConversationDocument(f.conv, f.data, ctxAt(kB2 + 5000));
    final Map<String, Object?> parsed = (jsonDecode(utf8.decode(utf8.encode(jsonEncode(doc)))) as Map).cast<String, Object?>();
    expect(parsed["schema"], kSessionSchemaName);
    expect(parsed["schema_version"], kSessionSchemaVersion);
    expect(parsed["kind"], "conversation");
    expect((parsed["session"] as Map)["session_id"], f.data.session.sessionId);
    expect((parsed["conversation"] as Map)["local_id"], kConv);
    expect(parsed["active_path"], [kU1, kB1, kU2, kB2]);

    final List msgs = parsed["messages"] as List;
    expect(msgs, hasLength(5));
    expect([for (final m in msgs) (m as Map)["local_id"]], [kU1, kB1, kU2, kB2alt, kB2], reason: "tree order, as stored");
    for (int i = 0; i < msgs.length; i++) {
      final Map m = msgs[i] as Map;
      final Message s = byId[m["local_id"] as int]!;
      expect(m["order"], i);
      expect(m["role"], s.isMine ? "user" : "assistant");
      expect(m["content_stored"], s.content);
      expect(m["content"], s.isMine ? s.content.split(Config.userMsgModifierSep).first : s.content);
      expect(m["created_at_ms"], s.id);
      expect(m["created_at"], DateTime.fromMillisecondsSinceEpoch(s.id, isUtc: true).toIso8601String());
      expect(m["session_id"], f.data.session.sessionId);
      expect(m["message_uuid"], sessionMessageUuid(f.data.session.sessionId, s.id));
    }
    final Map alt = msgs[3] as Map;
    expect(alt["on_active_path"], isFalse);
    expect(alt["sibling_count"], 2);
    final Map b2 = msgs[4] as Map;
    expect(b2["active_path_position"], 3);
    expect(b2["content"], "One, two, three!\x17");
    expect(b2["segment_id"], f.data.segments[1].segmentId);
    expect(b2["request_id"], f.data.requests.firstWhere((RequestRecord r) => r.responseMessageId == kB2).requestId);
    final Map b1 = msgs[1] as Map;
    expect(b1["segment_id"], f.data.segments[0].segmentId);
    expect(b1["completed_at"], isNotNull);
    final Map u1 = msgs[0] as Map;
    expect(u1["request_id"], isNull);
    expect(u1["request_null_reason"], contains("user messages"));
    expect((u1["consumed_by_request_ids"] as List), hasLength(3));
    expect(parsed["segments"], hasLength(2));
    await chat.close();
  });

  test("Markdown export lists the active path in order with speakers and timestamps", () async {
    final AppDatabase chat = memoryChat();
    final f = await fixture(chat);
    final String md = buildConversationMarkdown(buildConversationDocument(f.conv, f.data, ctxAt(kB2 + 5000)));
    expect(md, startsWith("# ${f.conv.title}\n"));
    expect(md, contains("Session: ${f.data.session.sessionId}"));
    final List<String> headings = RegExp(
      r"^### (\d+)\. (User|Assistant)$",
      multiLine: true,
    ).allMatches(md).map((Match m) => "${m[1]} ${m[2]}").toList();
    expect(headings, ["1 User", "2 Assistant", "3 User", "4 Assistant"]);
    int at = -1;
    for (final String text in ["Hi Logi!", r"Hi mom!`\x17`", "Count to three. Ünïcödé ok?", r"One, two, three!`\x17`"]) {
      final int next = md.indexOf(text);
      expect(next, greaterThan(at), reason: "$text in order");
      at = next;
    }
    expect(md.contains("One, two."), isFalse, reason: "other branch is not on the active path");
    expect(md, contains("1 more stored message(s) are on other branches"));
    expect(md, contains(DateTime.fromMillisecondsSinceEpoch(kU2, isUtc: true).toIso8601String()));
    expect(md, contains("Logi-14-Q8_0.gguf"));
    expect(md.contains("\x17"), isFalse);
    await chat.close();
  });

  test("research bundle ZIP: manifest lists every file with matching bytes and SHA-256", () async {
    final AppDatabase chat = memoryChat();
    final f = await fixture(chat);
    final SessionExportContext ctx = ctxAt(kB2 + 5000, hashes: {kLogiA.key: "a" * 64});
    final Map<String, Uint8List> files = buildSessionFiles(f.conv, f.data, ctx);
    final Uint8List zip = buildBundleZip(
      sessions: [
        BundleSession(sessionId: f.data.session.sessionId, conversationId: kConv, title: f.conv.title, directory: "", files: files),
      ],
      bundleType: "session",
      ctx: ctx,
    );
    final Archive archive = ZipDecoder().decodeBytes(zip);
    final Map<String, List<int>> entries = {
      for (final ArchiveFile e in archive.files)
        if (e.isFile) e.name: e.content as List<int>,
    };
    expect(entries.keys.toSet(), {kFileConversationJson, kFileConversationMd, kFileDebugTrace, kFileEvaluatedPrompts, kFileManifest});

    final Map manifest = jsonDecode(utf8.decode(entries[kFileManifest]!)) as Map;
    expect(manifest["schema"], "glitter.session");
    expect(manifest["schema_version"], "1.2");
    expect(manifest["kind"], "bundle_manifest");
    expect((manifest["app"] as Map)["application_id"], "com.ruya.rwkvglitter");
    expect((manifest["app"] as Map)["version"], "4.9.3");
    expect(manifest["tensors"], isEmpty);
    expect(manifest["tensor_entry_fields"], containsAll(["dtype", "shape", "layout", "capture_site", "sha256"]));
    final List listed = manifest["files"] as List;
    expect(listed.map((e) => (e as Map)["path"]).toSet(), entries.keys.toSet()..remove(kFileManifest));
    for (final Object? e in listed) {
      final Map file = e as Map;
      final List<int> bytes = entries[file["path"]]!;
      expect(file["bytes"], bytes.length);
      expect(file["sha256"], sha256.convert(bytes).toString());
      expect(file["session_id"], f.data.session.sessionId);
    }
    for (final String name in [kFileConversationJson, kFileDebugTrace, kFileEvaluatedPrompts]) {
      final Map doc = jsonDecode(utf8.decode(entries[name]!)) as Map;
      expect(doc["schema"], "glitter.session", reason: name);
      expect(doc["schema_version"], "1.2", reason: name);
    }
    final Map conv = jsonDecode(utf8.decode(entries[kFileConversationJson]!)) as Map;
    final List segs = conv["segments"] as List;
    expect(((segs[0] as Map)["model"] as Map)["sha256"], "a" * 64);
    expect(((segs[0] as Map)["model"] as Map)["sha256_status"], "computed");
    expect(((segs[1] as Map)["model"] as Map)["sha256"], isNull);
    expect(((segs[1] as Map)["model"] as Map)["sha256_status"], "not_computed_yet");
    await chat.close();
  });

  test("all-sessions bundle keeps one folder per session and never merges them", () async {
    final AppDatabase chat = memoryChat();
    final f = await fixture(chat);
    final StoredConversation other = await storeAndRead(chat, kConv + 1, linearTree(kConv + 1, [kU1 + 100, kB1 + 100]), [
      user(kU1 + 100, "Second chat"),
      bot(kB1 + 100, "Yes"),
    ], title: "Second");
    await recordResponse(
      f.service,
      conversationId: kConv + 1,
      responseId: kB1 + 100,
      history: ["Second chat"],
      ids: [kU1 + 100],
      nowMs: kB1 + 100,
    );
    final SessionData otherData = (await f.service.load(kConv + 1))!;
    final SessionExportContext ctx = ctxAt(kB2 + 9000);
    final Uint8List zip = buildBundleZip(
      sessions: [
        BundleSession(
          sessionId: f.data.session.sessionId,
          conversationId: kConv,
          title: "a",
          directory: "sessions/${f.data.session.sessionId}",
          files: buildSessionFiles(f.conv, f.data, ctx),
        ),
        BundleSession(
          sessionId: otherData.session.sessionId,
          conversationId: kConv + 1,
          title: "b",
          directory: "sessions/${otherData.session.sessionId}",
          files: buildSessionFiles(other, otherData, ctx),
        ),
      ],
      bundleType: "all_sessions",
      ctx: ctx,
    );
    final Archive archive = ZipDecoder().decodeBytes(zip);
    final Map manifest = jsonDecode(utf8.decode(archive.findFile(kFileManifest)!.content as List<int>)) as Map;
    expect(manifest["bundle_type"], "all_sessions");
    expect(manifest["sessions"], hasLength(2));
    for (final Object? e in manifest["files"] as List) {
      final Map file = e as Map;
      expect((file["path"] as String).startsWith("sessions/${file["session_id"]}/"), isTrue);
      final List<int> bytes = archive.findFile(file["path"] as String)!.content as List<int>;
      expect(file["sha256"], sha256.convert(bytes).toString());
      if ((file["path"] as String).endsWith(".json")) {
        final String text = utf8.decode(bytes);
        final String otherId = file["session_id"] == f.data.session.sessionId ? otherData.session.sessionId : f.data.session.sessionId;
        expect(text.contains(otherId), isFalse, reason: "${file["path"]} must not mention the other session");
      }
    }
    await chat.close();
  });

  test("old data: messages from before recording carry null records with a reason", () async {
    final AppDatabase chat = memoryChat();
    const int conv = 1700000000000000;
    final StoredConversation stored = await storeAndRead(
      chat,
      conv,
      linearTree(conv, [1700000000001, 1700000000002, 1700000000003, 1700000000004]),
      [
        user(1700000000001, "Old question"),
        bot(1700000000002, "Old answer"),
        user(1700000000003, "New question"),
        bot(1700000000004, "New answer"),
      ],
    );
    final SessionService service = memoryService();

    // No session at all (never recorded, never exported).
    final Map<String, Object?> none = buildConversationDocument(stored, null, ctxAt(1700000009000));
    expect(none["session"], isNull);
    expect(none["session_null_reason"], isNotNull);
    expect(((none["messages"] as List)[1] as Map)["request_id"], isNull);
    expect(((none["messages"] as List)[1] as Map)["request_null_reason"], contains("no session was recorded"));
    final Map<String, Object?> noneTrace = buildDebugTraceDocument(stored, null, ctxAt(1700000009000));
    expect(noneTrace["session_id"], isNull);
    expect(noneTrace["requests"], isEmpty);

    // Recording starts with this build: only the last reply has a request.
    await service.ensureSession(conv, nowMs: 1700000000003, appBuild: "1013");
    await recordResponse(
      service,
      conversationId: conv,
      responseId: 1700000000004,
      history: ["Old question", "Old answer", "New question"],
      ids: [1700000000001, 1700000000002, 1700000000003],
      nowMs: 1700000000004,
    );
    final SessionData data = (await service.load(conv))!;
    final Map<String, Object?> doc = buildConversationDocument(stored, data, ctxAt(1700000009000));
    final Map oldBot = (doc["messages"] as List)[1] as Map;
    expect(oldBot["request_id"], isNull);
    expect(oldBot["segment_id"], isNull);
    expect(oldBot["completed_at"], isNull);
    expect(oldBot["request_null_reason"], contains("before session recording started"));
    final Map newBot = (doc["messages"] as List)[3] as Map;
    expect(newBot["request_id"], isNotNull);
    expect(newBot["completed_at"], isNull, reason: "not completed yet");
    expect((newBot["requests"] as List).single["completed_at_null_reason"], isNotNull);

    final Map<String, Object?> prompts = buildEvaluatedPromptsDocument(stored, data, ctxAt(1700000009000));
    expect(prompts["records"], hasLength(1));
    final List missing = prompts["missing"] as List;
    expect(missing, hasLength(1));
    expect((missing.single as Map)["local_id"], 1700000000002);
    expect((missing.single as Map)["evaluated_prompt"], isNull);
    expect((missing.single as Map)["reason"], contains("before session recording started"));
    final Map record = (prompts["records"] as List).single as Map;
    expect((record["state_cache"] as Map)["reused"], isNull);
    expect((record["state_cache"] as Map)["null_reason"], isNotNull);
    expect(record["prefilled_text"], isNull);
    expect(record["prefilled_text_null_reason"], isNotNull);
    await chat.close();
  });

  test("evaluated prompt: exact Logi template text, separate from visible messages; non-Logi is null with a reason", () {
    final List<String> input = ["Hi Logi!", "Hi mom!", "Count to three"];
    final Map<String, Object?> logi = buildEvaluatedPrompt(
      rawPrompt: kSystem,
      modelInput: input,
      modelPath: "/models/Logi-13r3-Q8_0.gguf",
      remoteRuntime: false,
      multiRoute: false,
      batchSize: 1,
    );
    expect(logi["exact"], isTrue);
    expect(logi["template_id"], kLogiTemplateId);
    expect(logi["add_generation_prompt"], isTrue);
    expect(logi["text"], "${kSystem}User: Hi Logi!\n\nAssistant: Hi mom!\x17\n\nUser: Count to three\n\nAssistant:");

    final Map<String, Object?> noSystem = buildEvaluatedPrompt(
      rawPrompt: "You are helpful\n\n",
      modelInput: ["Hi"],
      modelPath: "/models/Logi-13r3-Q8_0.gguf",
      remoteRuntime: false,
      multiRoute: false,
      batchSize: 1,
    );
    expect(noSystem["text"], "User: Hi\n\nAssistant:");
    expect(noSystem["system_dropped"], isNotNull);

    final Map<String, Object?> other = buildEvaluatedPrompt(
      rawPrompt: kSystem,
      modelInput: input,
      modelPath: kOther.path,
      remoteRuntime: false,
      multiRoute: false,
      batchSize: 1,
    );
    expect(other["text"], isNull);
    expect(other["exact"], isFalse);
    expect(other["text_null_reason"], contains("non-Logi"));

    final Map<String, Object?> multi = buildEvaluatedPrompt(
      rawPrompt: kSystem,
      modelInput: input,
      modelPath: "/models/Logi-13r3-Q8_0.gguf",
      remoteRuntime: false,
      multiRoute: true,
      batchSize: 2,
    );
    expect(multi["exact"], isFalse);
  });
}
