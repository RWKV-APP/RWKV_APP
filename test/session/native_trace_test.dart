// Dart imports:
import 'dart:convert';
import 'dart:io';

// Package imports:
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/session/evaluated_prompt.dart';
import 'package:zone/func/session/rwkv_vocab.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/model/session.dart';

import 'session_fixtures.dart';

/// Greedy longest-match encoder over the vocabulary bytes (how the RWKV World
/// trie tokenizer works). Test-only: the app never encodes in Dart.
List<int> greedyEncode(RwkvVocab vocab, String text) {
  final Map<String, int> byKey = {};
  int maxLen = 0;
  for (int id = 1; id <= 65535; id++) {
    final Uint8List? b = vocab.bytesOf(id);
    if (b == null) continue;
    byKey[b.join(",")] = id;
    if (b.length > maxLen) maxLen = b.length;
  }
  final List<int> bytes = utf8.encode(text);
  final List<int> out = [];
  int i = 0;
  while (i < bytes.length) {
    int found = -1;
    int len = 0;
    for (int n = maxLen < bytes.length - i ? maxLen : bytes.length - i; n > 0; n--) {
      final int? id = byKey[bytes.sublist(i, i + n).join(",")];
      if (id != null) {
        found = id;
        len = n;
        break;
      }
    }
    if (found < 0) throw StateError("no token at $i");
    out.add(found);
    i += len;
  }
  return out;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late RwkvVocab vocab;

  setUpAll(() {
    vocab = RwkvVocab.parse(File("assets/config/chat/rwkv_vocab_v20230424.txt").readAsStringSync());
  });

  test("the runtime's vocabulary parses completely with matching byte lengths", () {
    expect(vocab.length, 65529);
    expect(vocab.decode([0]).unknownIds, [0], reason: "0 is end-of-text and has no bytes");
    final List<int> ids = greedyEncode(vocab, "User: Hi Logi!\n\nAssistant: Ünïcödé 🎀\x17");
    expect(vocab.decode(ids).text, "User: Hi Logi!\n\nAssistant: Ünïcödé 🎀\x17");
  });

  test("parses the Glitter native token trace and keeps only complete request blocks", () {
    const String info =
        "text = User\nlife span = 3\n"
        "\nGlitter native token trace (last two completed single-chat requests)\n"
        "cached prefix IDs: 1 2 3\n"
        "evaluated prefill IDs: 4 5\n"
        "evaluated decode IDs: 6 7\n"
        "last sampled ID: 7\n\n"
        "cached prefix IDs:\n"
        "evaluated prefill IDs: 8 9\n"
        "evaluated prefill IDs: 10\n"
        "evaluated decode IDs: 11\n"
        "last sampled ID: 0\n\n"
        "cached prefix IDs: 99\n";
    final List<NativeTokenTrace> traces = parseNativeTokenTraces(info);
    expect(traces, hasLength(2));
    expect(traces[0].cachedPrefixIds, [1, 2, 3]);
    expect(traces[0].stateCacheReused, isTrue);
    expect(traces[1].cachedPrefixIds, isEmpty);
    expect(traces[1].stateCacheReused, isFalse);
    expect(traces[1].prefillChunks, [
      [8, 9],
      [10],
    ]);
    expect(traces[1].prefillIds, [8, 9, 10]);
    expect(traces[1].decodeIds, [11]);
    expect(traces[1].lastSampledId, 0);
    expect(parseNativeTokenTraces("text = User\nno trace here"), isEmpty);
    final Map<String, Object?> facts = stateCacheFacts(traces[0], nullReason: null);
    expect(facts["reused"], isTrue);
    expect(facts["prefix_token_count"], 3);
    expect(facts["prefill_token_count"], 2);
    expect(stateCacheFacts(null, nullReason: "x")["null_reason"], "x");
  });

  test("debug trace decodes the native IDs and confirms they match the evaluated prompt", () async {
    final SessionService service = memoryService();
    final List<String> history = ["Hi Logi!", "Hi mom!", "Count to three"];
    final RequestRecord r = await recordResponse(
      service,
      conversationId: 5,
      responseId: 52,
      history: history,
      ids: [49, 50, 51],
      nowMs: 52,
    );
    final String evaluated = (r.payload["evaluated_prompt"] as Map)["text"] as String;
    // Pretend the first turn was cached: the prefix ends after "Hi mom!\x17\n\n".
    const String cachedText = "${kSystem}User: Hi Logi!\n\nAssistant: Hi mom!\x17\n\n";
    expect(evaluated.startsWith(cachedText), isTrue);
    final List<int> all = [...greedyEncode(vocab, cachedText), ...greedyEncode(vocab, evaluated.substring(cachedText.length))];
    final int cut = greedyEncode(vocab, cachedText).length;
    final List<int> decode = greedyEncode(vocab, " One, two, three!\x17");
    final String raw =
        "cached prefix IDs: ${all.sublist(0, cut).join(" ")}\n"
        "evaluated prefill IDs: ${all.sublist(cut).join(" ")}\n"
        "evaluated decode IDs: ${decode.join(" ")}\n"
        "last sampled ID: ${decode.last}\n";
    final NativeTokenTrace trace = parseNativeTokenTraces("$kNativeTraceHeader\n$raw").single;
    final RequestRecord? done = await service.completeForMessage(
      52,
      status: RequestStatus.completed,
      completion: const {"response_text_at_completion": " One, two, three!\x17"},
      nowMs: 60,
    );
    await service.addTrace(done!, kind: kTraceKindNative, payload: trace.toJson(), nowMs: 61);
    final SessionData data = (await service.load(5))!;
    final StoredConversation conv = StoredConversation(
      conversationId: 5,
      title: "t",
      updatedAtUS: null,
      treeJson: linearTree(5, [49, 50, 51, 52]).toJson(),
      messages: [user(49, "Hi Logi!"), bot(50, "Hi mom!"), user(51, "Count to three"), bot(52, " One, two, three!\x17")],
      space: "chat",
    );
    final SessionExportContext ctx = SessionExportContext(app: const {}, exportedAt: DateTime.utc(2026, 12, 4), vocab: vocab);
    final Map<String, Object?> doc = buildDebugTraceDocument(conv, data, ctx);
    final Map req = (doc["requests"] as List).single as Map;
    expect(req["session_id"], data.session.sessionId);
    expect(req["segment_id"], data.segments.single.segmentId);
    expect((req["state_cache"] as Map)["reused"], isTrue);
    expect((req["state_cache"] as Map)["prefix_token_count"], cut);
    final Map decoded = ((req["traces"] as List).single as Map)["decoded"] as Map;
    expect(decoded["input_matches_evaluated_prompt"], isTrue);
    expect(decoded["prefilled_text"], "User: Count to three\n\nAssistant:");
    expect(decoded["response_text_at_completion_matches"], isTrue);

    final Map<String, Object?> prompts = buildEvaluatedPromptsDocument(conv, data, ctx);
    final Map rec = (prompts["records"] as List).single as Map;
    expect(rec["prefilled_text"], "User: Count to three\n\nAssistant:");
    expect(rec["model_input"], history, reason: "exact turns sent, separate from the visible messages");
    expect((rec["evaluated_prompt"] as Map)["text"], evaluated);
  });
}
