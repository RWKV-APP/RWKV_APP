// Dart imports:
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

// Package imports:
import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/db/db.dart';
import 'package:zone/db/session_db.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/msg_node.dart';
import 'package:zone/model/session.dart';

import 'session_fixtures.dart';

/// Written by tools/logi/test_probe.cpp (glitter::probe::serialize) from the
/// logits below; the native CI test checks the same file.
Uint8List golden() => File("test/session/fixtures/token_probe_golden.bin").readAsBytesSync();

const List<double> kRaw0 = [0.5, 2.0, -1.0, 1.5, 0.0, 3.0, -2.0, 1.0];
const List<double> kPost0 = [0.5, 2.0, -1.0, 1.5, 0.0, 0.8, -2.0, 1.0]; // presence penalty on token 5
const List<double> kRaw1 = [1.0, 0.2, 0.3, 2.5, -0.5, 0.0, 1.2, 2.4];

const int kConvA = 1764817800000000; // microseconds
const int kConvB = 1764817900000000;

Matcher closeRel(double v, [double tol = 1e-5]) => closeTo(v, math.max(tol, v.abs() * tol));

/// The golden capture with another sequence number and token list, as a fresh blob.
Uint8List variant({required int seq, int topK = 3}) {
  final TokenProbeCapture g = TokenProbeCapture.parse(golden());
  return TokenProbeCapture(
    seq: seq,
    status: g.status,
    topK: g.topK,
    startedMs: g.startedMs,
    finishedMs: g.finishedMs,
    vocab: g.vocab,
    cachedPrefixTokens: g.cachedPrefixTokens,
    flags: g.flags,
    temperature: g.temperature,
    samplerTopK: g.samplerTopK,
    topP: g.topP,
    presencePenalty: g.presencePenalty,
    frequencyPenalty: g.frequencyPenalty,
    penaltyDecay: g.penaltyDecay,
    inputIds: g.inputIds,
    generatedIds: g.generatedIds,
    steps: g.steps,
  ).encode();
}

Future<StoredConversation> storeConv(AppDatabase chat, int convId, int u, int b) {
  final MsgNode root = MsgNode(0, createAtInUS: convId);
  root.add(MsgNode(u)).add(MsgNode(b));
  return storeAndRead(chat, convId, root, [user(u, "Hi Logi!"), bot(b, "Hi mom!\x17")]);
}

Future<RequestRecord> respond(SessionService s, int convId, int u, int b) async {
  await recordResponse(s, conversationId: convId, responseId: b, history: ["Hi Logi!"], ids: [u], nowMs: b);
  final RequestRecord? done = await s.completeForMessage(
    b,
    status: RequestStatus.completed,
    completion: const {"response_text_at_completion": "Hi mom!", "token_probe_null_reason": null},
    nowMs: b + 500,
  );
  return done!;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group("binary format", () {
    test("parses the native golden blob and re-encodes it byte for byte", () {
      final Uint8List bytes = golden();
      final TokenProbeCapture c = TokenProbeCapture.parse(bytes);
      expect(c.seq, 7);
      expect(c.status, ProbeStatus.completed);
      expect(c.topK, 3);
      expect(c.vocab, 8);
      expect(c.inputIds, [11, 12, 13, 14]);
      expect(c.cachedPrefixTokens, 2);
      expect(c.prefilledIds, [13, 14]);
      expect(c.generatedIds, [1, 3]);
      expect(c.steps.length, 2);
      expect(c.penaltiesActive, isTrue);
      expect(c.samplerTopK, 4);
      expect(c.topP, closeTo(0.9, 1e-6));
      expect(c.steps[1].flags & ProbeStepFlag.masked, isNonZero);
      expect(c.emittedSteps.length, 2);
      expect(c.encode(), bytes);
    });

    test("rejects bad magic, versions and truncated blobs", () {
      final Uint8List bytes = golden();
      expect(() => TokenProbeCapture.parse(Uint8List.sublistView(bytes, 0, bytes.length - 1)), throwsFormatException);
      expect(() => TokenProbeCapture.parse(Uint8List(10)), throwsFormatException);
      final Uint8List badMagic = Uint8List.fromList(bytes)..[0] = 0;
      expect(() => TokenProbeCapture.parse(badMagic), throwsFormatException);
      final Uint8List badVersion = Uint8List.fromList(bytes)..[4] = 9;
      expect(() => TokenProbeCapture.parse(badVersion), throwsFormatException);
    });
  });

  group("entropy and rank math", () {
    test("native statistics match the Dart reference on the golden logits", () {
      final TokenProbeCapture c = TokenProbeCapture.parse(golden());
      for (final (int i, List<double> raw, List<double> post) in [(0, kRaw0, kPost0), (1, kRaw1, kRaw1)]) {
        final TokenProbeStep s = c.steps[i];
        final stats = probeRawStats(raw);
        expect(s.rawEntropy, closeRel(stats.entropy), reason: "raw entropy $i");
        expect(s.rawProb, closeRel(math.exp(raw[s.token] - stats.logZ)), reason: "raw prob $i");
        expect(s.rawRank, probeRank(raw, s.token));
        expect(s.rawLogit, closeRel(raw[s.token]));
        expect(s.postLogit, closeRel(post[s.token]));
        final List<int> top = probeTopIndices(raw, c.topK);
        expect(s.rawIds, top);
        for (int j = 0; j < top.length; j++) {
          expect(s.rawProbs[j], closeRel(math.exp(raw[top[j]] - stats.logZ)));
        }
        final d = probeSamplingDistribution(post, temperature: c.temperature, topK: c.samplerTopK, topP: c.topP);
        expect(s.nucleusSize, d.ids.length);
        expect(s.postIds.take(d.ids.length).toList(), d.ids.take(c.topK).toList());
        for (int j = 0; j < math.min(c.topK, d.ids.length); j++) {
          expect(s.postProbs[j], closeRel(d.probs[j]));
        }
        expect(s.postEntropy, closeRel(probeEntropy(d.probs)));
        final int at = d.ids.indexOf(s.token);
        expect(s.sampledProb, closeRel(d.probs[at]));
        expect(s.postRank, at + 1);
      }
      // The penalty moved token 1 from raw rank 2 to sampling rank 1.
      expect(c.steps[0].rawRank, 2);
      expect(c.steps[0].postRank, 1);
      expect(c.steps[0].sampledProb, greaterThan(c.steps[0].rawProb));
    });

    test("entropy: uniform is log n, masked tokens carry no mass", () {
      expect(probeRawStats(List<double>.filled(1000, 0.25)).entropy, closeTo(math.log(1000), 1e-9));
      expect(probeRawStats([1, double.negativeInfinity, 1]).entropy, closeTo(math.log(2), 1e-12));
      expect(probeRawStats([5, -1e9, 5]).entropy, closeTo(math.log(2), 1e-9));
      expect(probeEntropy([1.0]), 0);
      expect(probeEntropy([0.5, 0.5, 0]), closeTo(math.log(2), 1e-12));
    });

    test("rank counts strictly greater logits; ties share a rank", () {
      const List<double> l = [1, 3, 3, 2];
      expect(probeRank(l, 1), 1);
      expect(probeRank(l, 2), 1);
      expect(probeRank(l, 3), 3);
      expect(probeRank(l, 0), 4);
      expect(probeRank(l, 9), -1);
      expect(probeTopIndices(l, 10), [1, 2, 3, 0]);
    });

    test("sampling distribution: greedy, temperature clamp, renormalised top-p", () {
      const List<double> l = [0.1, 2.0, 1.9, -3.0];
      expect(probeSamplingDistribution(l, temperature: 1, topK: 1, topP: 0.9).ids, [1]);
      expect(probeSamplingDistribution(l, temperature: 1, topK: 0, topP: 0).greedy, isTrue);
      final a = probeSamplingDistribution(l, temperature: 0.01, topK: 0, topP: 1);
      final b = probeSamplingDistribution(l, temperature: 0.1, topK: 0, topP: 1);
      expect(a.probs, b.probs);
      final d = probeSamplingDistribution(l, temperature: 1, topK: 0, topP: 0.5);
      expect(d.ids, [1, 2]); // the first token alone has 0.485 < 0.5, so the second is kept
      expect(d.probs.reduce((x, y) => x + y), closeTo(1, 1e-12));
      final all = probeSamplingDistribution(l, temperature: 1, topK: 3, topP: 1);
      expect(all.ids, [1, 2, 0]);
    });

    test("float16 encoding", () {
      expect(float16Bits(1.0), 0x3C00);
      expect(float16Bits(-2.0), 0xC000);
      expect(float16Bits(65504), 0x7BFF);
      expect(float16Bits(1e6), 0x7C00);
      expect(float16Bits(0.1), 0x2E66);
      expect(float16Bits(0), 0);
      expect(float16Bits(1e-9), 0);
      expect(float16Bits(math.pow(2, -24).toDouble()), 1);
      expect(float16Value(float16Bits(double.nan)).isNaN, isTrue);
      final math.Random rng = math.Random(3);
      for (int i = 0; i < 2000; i++) {
        final double p = rng.nextDouble();
        expect(float16Value(float16Bits(p)), closeTo(p, math.max(p * 1e-3, 6e-8)));
      }
    });
  });

  group("storage", () {
    test("captures belong to their request's session and segment; sessions never mix", () async {
      final SessionService s = memoryService();
      final RequestRecord a = await respond(s, kConvA, 1764817800001, 1764817800002);
      final RequestRecord b = await respond(s, kConvB, 1764817900001, 1764817900002);
      final TokenProbeRecord pa = await s.addTokenProbe(a, blob: variant(seq: 11), meta: const {"native_seq": 11}, nowMs: 1);
      final TokenProbeRecord pb = await s.addTokenProbe(b, blob: variant(seq: 12), meta: const {"native_seq": 12}, nowMs: 2);
      expect(pa.sessionId, a.sessionId);
      expect(pa.segmentId, a.segmentId);
      expect(pa.responseMessageId, a.responseMessageId);
      expect(pa.sessionId, isNot(pb.sessionId));

      final SessionData da = (await s.load(kConvA))!;
      final SessionData db = (await s.load(kConvB))!;
      expect([for (final p in da.tokenProbes) p.probeId], [pa.probeId]);
      expect([for (final p in db.tokenProbes) p.probeId], [pb.probeId]);
      expect(da.tokenProbes.single.capture.seq, 11);
      expect(da.tokenProbes.single.blob, variant(seq: 11));
      expect((await s.db.tokenProbesForMessage(a.responseMessageId!)).single.probeId, pa.probeId);
      expect(await s.db.messagesWithTokenProbes(), {a.responseMessageId, b.responseMessageId});

      // Records of B handed to A's exporter are ignored.
      final SessionData mixed = SessionData(
        session: da.session,
        segments: da.segments,
        requests: [...da.requests, ...db.requests],
        traces: da.traces,
        tokenProbes: [...da.tokenProbes, ...db.tokenProbes],
      );
      expect({for (final p in sessionTokenProbes(mixed)) p.probeId}, {pa.probeId});
      expect({for (final t in buildSessionTensors(mixed)) t.entry["session_id"]}, {a.sessionId});

      // Deleting A's conversation removes only A's captures.
      await s.forgetConversation(kConvA);
      expect(await s.db.tokenProbesForMessage(a.responseMessageId!), isEmpty);
      expect((await s.load(kConvB))!.tokenProbes.single.probeId, pb.probeId);
      expect(await s.db.messagesWithTokenProbes(), {b.responseMessageId});
    });

    test("an unreadable blob is refused before it is stored", () async {
      final SessionService s = memoryService();
      final RequestRecord a = await respond(s, kConvA, 1764817800001, 1764817800002);
      await expectLater(s.addTokenProbe(a, blob: Uint8List(12), meta: const {}, nowMs: 1), throwsFormatException);
      expect((await s.load(kConvA))!.tokenProbes, isEmpty);
    });

    test("schema 1 databases migrate additively to schema 2", () async {
      final Directory dir = Directory.systemTemp.createTempSync("token_probe_migration");
      final File file = File("${dir.path}/glitter_sessions.sqlite");
      // Build a version-1 file with the original statements.
      final SessionDatabase v1 = SessionDatabase(
        NativeDatabase(
          file,
          setup: (raw) {
            raw.execute("CREATE TABLE IF NOT EXISTS session_meta (key TEXT NOT NULL PRIMARY KEY, value TEXT NOT NULL)");
            raw.execute(
              "CREATE TABLE IF NOT EXISTS session (conversation_id INTEGER NOT NULL PRIMARY KEY, session_id TEXT NOT NULL UNIQUE, "
              "created_at_ms INTEGER NOT NULL, created_by TEXT NOT NULL, app_build TEXT NOT NULL)",
            );
            raw.execute(
              "CREATE TABLE IF NOT EXISTS segment (segment_id TEXT NOT NULL PRIMARY KEY, session_id TEXT NOT NULL, ordinal INTEGER NOT NULL, "
              "model_key TEXT NOT NULL, payload TEXT NOT NULL, started_at_ms INTEGER NOT NULL, last_activity_at_ms INTEGER NOT NULL, "
              "ended_at_ms INTEGER, end_reason TEXT, UNIQUE(session_id, ordinal))",
            );
            raw.execute(
              "CREATE TABLE IF NOT EXISTS request (request_id TEXT NOT NULL PRIMARY KEY, session_id TEXT NOT NULL, segment_id TEXT NOT NULL, "
              "conversation_id INTEGER NOT NULL, kind TEXT NOT NULL, response_message_id INTEGER, payload TEXT NOT NULL, status TEXT NOT NULL, "
              "created_at_ms INTEGER NOT NULL, completed_at_ms INTEGER, completion TEXT)",
            );
            raw.execute(
              "CREATE TABLE IF NOT EXISTS trace (trace_id TEXT NOT NULL PRIMARY KEY, request_id TEXT NOT NULL, session_id TEXT NOT NULL, "
              "segment_id TEXT NOT NULL, kind TEXT NOT NULL, payload TEXT NOT NULL, captured_at_ms INTEGER NOT NULL)",
            );
            raw.execute(
              "INSERT OR IGNORE INTO session VALUES (42, 'old-session', 1, 'request', '1013')",
            );
            raw.execute("INSERT OR REPLACE INTO session_meta VALUES ('recording_enabled', 'false')");
            raw.execute("PRAGMA user_version = 1");
          },
        ),
      );
      expect(v1.schemaVersion, 3);
      expect((await v1.sessionForConversation(42))!.sessionId, "old-session");
      expect(await v1.meta("recording_enabled"), "false");
      final List<QueryRow> tables = await v1.customSelect("SELECT name FROM sqlite_master WHERE type = 'table'").get();
      expect({for (final r in tables) r.read<String>("name")}, containsAll(["session", "request", "trace", "token_probe"]));
      final QueryRow v = await v1.customSelect("PRAGMA user_version").getSingle();
      expect(v.read<int>("user_version"), 3);
      await v1.close();
      dir.deleteSync(recursive: true);
    });
  });

  group("research bundle", () {
    test("token probe sidecars are listed in manifest.tensors with valid dtype, shape, hash and capture site", () async {
      final AppDatabase chat = memoryChat();
      const int u = 1764817800001, b = 1764817800002;
      final StoredConversation conv = await storeConv(chat, kConvA, u, b);
      final SessionService s = memoryService();
      final RequestRecord r = await respond(s, kConvA, u, b);
      final TokenProbeRecord p = await s.addTokenProbe(r, blob: golden(), meta: const {"response_text_match": true}, nowMs: b + 600);
      final SessionData data = (await s.load(kConvA))!;
      final SessionExportContext ctx = ctxAt(b + 1000);
      final Uint8List zip = buildBundleZip(
        sessions: [
          BundleSession(
            sessionId: data.session.sessionId,
            conversationId: kConvA,
            title: conv.title,
            directory: "",
            files: buildSessionFiles(conv, data, ctx),
            tensors: buildSessionTensors(data),
          ),
        ],
        bundleType: "session",
        ctx: ctx,
      );
      final Archive archive = ZipDecoder().decodeBytes(zip);
      final Map<String, List<int>> entries = {
        for (final ArchiveFile e in archive.files)
          if (e.isFile) e.name: e.content as List<int>,
      };
      final Map manifest = jsonDecode(utf8.decode(entries[kFileManifest]!)) as Map;
      expect(manifest["schema_version"], "1.2");
      final List tensors = manifest["tensors"] as List;
      expect(tensors.length, 8);
      // JSON files stay in `files`; tensors are only in `tensors`.
      expect(
        {for (final f in manifest["files"] as List) (f as Map)["path"]},
        {
          kFileConversationJson,
          kFileConversationMd,
          kFileDebugTrace,
          kFileEvaluatedPrompts,
        },
      );
      const Map<String, int> width = {"i32": 4, "f32": 4, "f16": 2};
      final Set<String> sites = {};
      final TokenProbeCapture c = p.capture;
      for (final Object? e in tensors) {
        final Map t = e as Map;
        for (final String field in kTensorEntryFields) {
          expect(t.containsKey(field), isTrue, reason: "$field in ${t["path"]}");
        }
        final List<int> bytes = entries[t["path"]]!;
        expect(t["bytes"], bytes.length);
        expect(t["sha256"], sha256.convert(bytes).toString());
        final int count = (t["shape"] as List).fold<int>(1, (int a, Object? d) => a * (d as int));
        expect(bytes.length, count * width[t["dtype"]]!, reason: t["path"] as String);
        expect(t["session_id"], data.session.sessionId);
        expect(t["segment_id"], r.segmentId);
        expect(t["request_id"], r.requestId);
        expect(t["layout"], "row_major");
        expect(t["byte_order"], "little");
        expect((t["path"] as String).startsWith("tensors/${r.requestId}/"), isTrue);
        sites.add(t["capture_site"] as String);
      }
      expect(sites, containsAll(["pre_sampler_logits_topk", "post_sampler_topk", "evaluated_input_ids", "generated_ids"]));

      // Values round-trip: f16 top-K probabilities and i32 IDs.
      final Map pre = tensors.cast<Map>().firstWhere((t) => t["capture_site"] == "pre_sampler_logits_topk" && t["dtype"] == "f16");
      expect(pre["shape"], [c.steps.length, c.topK]);
      final ByteData f16 = ByteData.sublistView(Uint8List.fromList(entries[pre["path"]]!));
      for (int i = 0; i < c.steps.length; i++) {
        for (int j = 0; j < c.topK; j++) {
          final double v = float16Value(f16.getUint16(2 * (i * c.topK + j), Endian.little));
          expect(v, closeTo(c.steps[i].rawProbs[j], 1e-3));
        }
      }
      final Map ids = tensors.cast<Map>().firstWhere((t) => t["capture_site"] == "post_sampler_topk" && t["dtype"] == "i32");
      final ByteData i32 = ByteData.sublistView(Uint8List.fromList(entries[ids["path"]]!));
      expect(i32.getInt32(0, Endian.little), c.steps[0].postIds[0]);
      final Map input = tensors.cast<Map>().firstWhere((t) => t["capture_site"] == "evaluated_input_ids");
      expect(input["cached_prefix_tokens"], 2);

      // debug_trace.json points at the sidecars.
      final Map trace = jsonDecode(utf8.decode(entries[kFileDebugTrace]!)) as Map;
      final Map req = (trace["requests"] as List).single as Map;
      final Map summary = req["token_probe"] as Map;
      expect(req["token_probe_null_reason"], isNull);
      expect(summary["probe_id"], p.probeId);
      expect(summary["steps"], 2);
      expect(summary["status"], "completed");
      expect((summary["tensor_paths"] as List).toSet(), {for (final t in tensors) (t as Map)["path"]});
      await chat.close();
    });

    test("with capture off, bundles carry no tensors and say why", () async {
      final AppDatabase chat = memoryChat();
      const int u = 1764817800001, b = 1764817800002;
      final StoredConversation conv = await storeConv(chat, kConvA, u, b);
      final SessionService s = memoryService();
      await recordResponse(s, conversationId: kConvA, responseId: b, history: ["Hi Logi!"], ids: [u], nowMs: b);
      await s.completeForMessage(
        b,
        status: RequestStatus.completed,
        completion: const {"token_probe_null_reason": "token probability capture was off for this request"},
        nowMs: b + 5,
      );
      final SessionData data = (await s.load(kConvA))!;
      expect(data.tokenProbes, isEmpty);
      expect(buildSessionTensors(data), isEmpty);
      final SessionExportContext ctx = ctxAt(b + 1000);
      final Uint8List zip = buildBundleZip(
        sessions: [
          BundleSession(
            sessionId: data.session.sessionId,
            conversationId: kConvA,
            title: conv.title,
            directory: "",
            files: buildSessionFiles(conv, data, ctx),
            tensors: buildSessionTensors(data),
          ),
        ],
        bundleType: "session",
        ctx: ctx,
      );
      final Archive archive = ZipDecoder().decodeBytes(zip);
      expect(
        {for (final e in archive.files) e.name},
        {
          kFileConversationJson,
          kFileConversationMd,
          kFileDebugTrace,
          kFileEvaluatedPrompts,
          kFileManifest,
        },
      );
      final Map manifest = jsonDecode(utf8.decode(archive.findFile(kFileManifest)!.content as List<int>)) as Map;
      expect(manifest["tensors"], isEmpty);
      final Map trace = jsonDecode(utf8.decode(archive.findFile(kFileDebugTrace)!.content as List<int>)) as Map;
      final Map req = (trace["requests"] as List).single as Map;
      expect(req["token_probe"], isNull);
      expect(req["token_probe_null_reason"], "token probability capture was off for this request");
      await chat.close();
    });

    test("all-sessions bundles keep each session's tensors in its own folder", () async {
      final AppDatabase chat = memoryChat();
      final StoredConversation ca = await storeConv(chat, kConvA, 1764817800001, 1764817800002);
      final StoredConversation cb = await storeConv(chat, kConvB, 1764817900001, 1764817900002);
      final SessionService s = memoryService();
      final RequestRecord ra = await respond(s, kConvA, 1764817800001, 1764817800002);
      final RequestRecord rb = await respond(s, kConvB, 1764817900001, 1764817900002);
      await s.addTokenProbe(ra, blob: variant(seq: 1), meta: const {}, nowMs: 1);
      await s.addTokenProbe(rb, blob: variant(seq: 2), meta: const {}, nowMs: 2);
      final SessionExportContext ctx = ctxAt(1764818000000);
      final List<BundleSession> sessions = [
        for (final (StoredConversation conv, int id) in [(ca, kConvA), (cb, kConvB)])
          await () async {
            final SessionData d = (await s.load(id))!;
            return BundleSession(
              sessionId: d.session.sessionId,
              conversationId: id,
              title: conv.title,
              directory: "sessions/${d.session.sessionId}",
              files: buildSessionFiles(conv, d, ctx),
              tensors: buildSessionTensors(d),
            );
          }(),
      ];
      final Map manifest = buildManifest(sessions: sessions, bundleType: "all_sessions", ctx: ctx);
      for (final Object? e in manifest["tensors"] as List) {
        final Map t = e as Map;
        expect((t["path"] as String).startsWith("sessions/${t["session_id"]}/tensors/${t["request_id"]}/"), isTrue);
      }
      expect({for (final t in manifest["tensors"] as List) (t as Map)["request_id"]}, {ra.requestId, rb.requestId});
      await chat.close();
    });
  });

  group("display", () {
    test("token labels show whitespace and partial UTF-8", () {
      expect(probeTokenLabel(null, 0), "⟨end⟩");
      expect(probeTokenLabel(null, 42), "#42");
      expect(probeTokenLabel(null, -1), "");
      expect(formatProbability(0.5), "50.0%");
      expect(formatProbability(0.0123), "1.23%");
      expect(formatProbability(0.00001), "1.0e-5");
      expect(formatProbability(double.nan), "—");
    });

    test("decoded emitted tokens are checked against the stored reply", () {
      final TokenProbeCapture c = TokenProbeCapture.parse(golden());
      expect(probeMatchesResponse(c, null, "anything"), isNull);
    });
  });
}
