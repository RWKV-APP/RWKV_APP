// Package imports:
import 'package:drift/native.dart';

// Project imports:
import 'package:zone/config.dart';
import 'package:zone/db/db.dart';
import 'package:zone/db/session_db.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/model/message.dart';
import 'package:zone/model/msg_node.dart';
import 'package:zone/model/session.dart';

/// Shared helpers for test/session. Names are placeholders only.

const String kSystem = "System: You are Logi, a small robot child. Your mom is Rüya.\n\n";

const ModelIdentity kLogiA = ModelIdentity(
  name: "Logi 13r3",
  fileName: "Logi-13r3-Q8_0.gguf",
  path: "/models/Logi-13r3-Q8_0.gguf",
  size: 1234,
  mtimeMs: 99,
  backend: "llamacpp",
);

const ModelIdentity kLogiB = ModelIdentity(
  name: "Logi 14",
  fileName: "Logi-14-Q8_0.gguf",
  path: "/models/Logi-14-Q8_0.gguf",
  size: 5678,
  mtimeMs: 100,
  backend: "llamacpp",
);

const ModelIdentity kOther = ModelIdentity(
  name: "RWKV7 G1 0.4B",
  fileName: "rwkv7-g1-0.4b.gguf",
  path: "/models/rwkv7-g1-0.4b.gguf",
  size: 42,
  mtimeMs: 7,
  backend: "llamacpp",
);

const Map<String, Object?> kFixed = {"preset": "fixed", "temperature": 1.0, "top_p": 0.3, "top_k": 0};

Message user(int id, String text) => Message(id: id, content: "$text${Config.userMsgModifierSep}", isMine: true, paused: false);

Message bot(int id, String text, {String model = "Logi 13r3"}) =>
    Message(id: id, content: text, isMine: false, paused: false, modelName: model);

/// Deterministic IDs so failures are readable.
String Function() counterIds(String prefix) {
  int n = 0;
  return () {
    n++;
    final String hex = n.toRadixString(16).padLeft(12, "0");
    return "$prefix-0000-4000-8000-$hex";
  };
}

/// A linear conversation tree from [ids] (root 0 first child = ids.first).
MsgNode linearTree(int conversationId, List<int> ids) {
  final MsgNode root = MsgNode(0, createAtInUS: conversationId);
  MsgNode at = root;
  for (final int id in ids) {
    at = at.add(MsgNode(id));
  }
  return root;
}

/// Stores the conversation in a real chat database (schema 8) and reads it back.
Future<StoredConversation> storeAndRead(
  AppDatabase chat,
  int conversationId,
  MsgNode tree,
  List<Message> messages, {
  String title = "Counting",
}) async {
  await chat.customStatement(
    "INSERT INTO conv (created_at_u_s, updated_at_u_s, title, subtitle, data, app_build_number) VALUES (?, ?, ?, ?, ?, ?)",
    [conversationId, conversationId + 5, title, null, tree.toJson(), "1012"],
  );
  for (final Message m in messages) {
    await chat.upsertMsg(m);
  }
  final ConversationData conv = (await chat.findConvByCreateAtInUS(conversationId))!;
  final MsgNode node = MsgNode.fromJson(conv.data, createAtInUS: conversationId);
  final List<Message> stored = await chat.getMessagesByIds(node.allMsgIdsFromRoot);
  return StoredConversation(
    conversationId: conversationId,
    title: conv.title,
    updatedAtUS: conv.updatedAtUS,
    treeJson: conv.data,
    messages: stored,
    space: "chat",
  );
}

AppDatabase memoryChat() => AppDatabase(NativeDatabase.memory());

SessionService memoryService({String prefix = "aaaaaaaa"}) =>
    SessionService(SessionDatabase(NativeDatabase.memory()), newId: counterIds(prefix));

SessionExportContext ctxAt(int ms, {Map<String, String> hashes = const {}}) => SessionExportContext(
  app: const {
    "name": "RWKV Glitter",
    "application_id": "com.ruya.rwkvglitter",
    "version": "4.9.3",
    "build_number": "1013",
    "platform": "android",
  },
  exportedAt: DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
  modelHashes: hashes,
);

/// Records one response request the way the app does.
Future<RequestRecord> recordResponse(
  SessionService service, {
  required int conversationId,
  required int responseId,
  required List<String> history,
  required List<int?> ids,
  required int nowMs,
  ModelIdentity model = kLogiA,
  String system = kSystem,
  Map<String, Object?> sampling = kFixed,
}) {
  return service.recordRequest(
    conversationId: conversationId,
    kind: RequestKind.response,
    responseMessageId: responseId,
    model: model,
    systemPrompt: system,
    sampling: sampling,
    payload: buildRequestPayload(
      modelInput: history,
      modelInputMessageIds: ids,
      rawPrompt: system,
      sampling: sampling,
      model: model,
      batchSize: 1,
      multiRoute: false,
      webSearch: false,
      remoteRuntime: false,
      stateEpoch: 1,
      appBuild: "1013",
    ),
    nowMs: nowMs,
    appBuild: "1013",
  );
}
