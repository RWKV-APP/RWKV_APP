// Dart imports:
import 'dart:convert';
import 'dart:io';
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
import 'package:zone/func/interp/gguf_container.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/msg_node.dart';
import 'package:zone/model/session.dart';

import 'session_fixtures.dart';

/// Written by test/session/fixtures/make_resid_golden.py (same rows as
/// kResidRows in tools/logi/test_probe.cpp).
Uint8List residGolden() => File("test/session/fixtures/resid_golden.bin").readAsBytesSync();

Uint8List probeGolden() => File("test/session/fixtures/token_probe_golden.bin").readAsBytesSync();

/// numpy float32 -> float16 values of the golden rows.
const List<List<double>> kRows = [
  [0.0999755859375, -2.5, 1.0013580322265625e-05, 65504.0],
  [double.infinity, 3.140625, -0.0, 0.0],
  [0.333251953125, 100.5, 2048.0, 6.097555160522461e-05],
  [-1.0, 0.5, 2.0, -1000.0],
];

/// A residual blob in the native layout (glitter_probe.h serialize_resid).
Uint8List residBlob({
  required int layer,
  required int dim,
  required List<int> tokens,
  required List<List<double>> rows,
  int cached = 0,
  int input = 0,
  int flags = 0,
}) {
  final ByteData b = ByteData(kResidHeaderBytes + 4 * tokens.length + 2 * rows.length * dim);
  b.setUint32(0, kResidMagic, Endian.little);
  b.setUint32(4, kResidFormatVersion, Endian.little);
  b.setUint64(8, 0, Endian.little);
  b.setInt32(16, layer, Endian.little);
  b.setInt32(20, dim, Endian.little);
  b.setInt32(24, rows.length, Endian.little);
  b.setInt32(28, tokens.length, Endian.little);
  b.setUint32(32, flags, Endian.little);
  b.setInt32(36, cached, Endian.little);
  b.setInt32(40, input, Endian.little);
  int o = kResidHeaderBytes;
  for (final int t in tokens) {
    b.setInt32(o, t, Endian.little);
    o += 4;
  }
  for (final List<double> r in rows) {
    for (final double v in r) {
      b.setUint16(o, float16Bits(v), Endian.little);
      o += 2;
    }
  }
  return b.buffer.asUint8List();
}

const int kConv = 1764817800000000;

void main() {
  group("residual blob", () {
    test("the native golden blob parses: header, tokens and half-float rows", () {
      final ResidCapture c = ResidCapture.parse(residGolden());
      expect(c.layer, 6);
      expect(c.site, "l_out-6");
      expect(c.dim, 4);
      expect(c.rows, 4);
      expect(c.tokens, [12, 13, 14, 2]);
      expect(c.cachedPrefixTokens, 1);
      expect(c.inputTokens, 4);
      expect(c.prefillRows, 3);
      expect(c.flags, 0);
      expect(c.aligned, isTrue);
      for (int i = 0; i < 4; i++) {
        final List<double> r = c.row(i);
        for (int j = 0; j < 4; j++) {
          expect(r[j], kRows[i][j], reason: "row $i col $j");
        }
      }
      expect(c.summary()["aligned"], isTrue);
    });

    test("malformed blobs are refused", () {
      final Uint8List g = residGolden();
      expect(() => ResidCapture.parse(Uint8List.sublistView(g, 0, 20)), throwsFormatException);
      expect(() => ResidCapture.parse(Uint8List.sublistView(g, 0, g.length - 2)), throwsFormatException);
      final Uint8List bad = Uint8List.fromList(g)..[0] = 0;
      expect(() => ResidCapture.parse(bad), throwsFormatException);
      final Uint8List ver = Uint8List.fromList(g)..[4] = 9;
      expect(() => ResidCapture.parse(ver), throwsFormatException);
    });

    test("decode steps map to rows only where the fed token matches", () {
      final TokenProbeCapture p = TokenProbeCapture.parse(probeGolden());
      final int prefill = p.inputIds.length - p.cachedPrefixTokens;
      final List<int> fed = [...p.inputIds.sublist(p.cachedPrefixTokens), for (int i = 0; i < p.steps.length - 1; i++) p.steps[i].token];
      final ResidCapture c = ResidCapture.parse(
        residBlob(
          layer: 6,
          dim: 2,
          tokens: fed,
          rows: [
            for (int i = 0; i < fed.length; i++) [i.toDouble(), -i.toDouble()],
          ],
          cached: p.cachedPrefixTokens,
          input: p.inputIds.length,
        ),
      );
      expect(c.rowForStep(p, 0), prefill);
      // The last sampled token is never fed back: no row.
      expect(c.rowForStep(p, p.steps.length - 1), isNull);
      expect(c.rowForStep(p, -1), isNull);
      // Unannounced rows: nothing is placed.
      final ResidCapture mis = ResidCapture.parse(
        residBlob(
          layer: 6,
          dim: 2,
          tokens: fed,
          rows: [
            [0, 0],
          ],
          cached: p.cachedPrefixTokens,
          input: p.inputIds.length,
          flags: ResidFlag.unannounced,
        ),
      );
      expect(mis.aligned, isFalse);
      expect(mis.rowForStep(p, 0), isNull);
      // A different token at that row: not placed either.
      final List<int> wrong = [...fed]..[prefill] = fed[prefill] + 1;
      final ResidCapture other = ResidCapture.parse(
        residBlob(
          layer: 6,
          dim: 2,
          tokens: wrong,
          rows: [
            for (int i = 0; i < wrong.length; i++) [0, 0],
          ],
          cached: p.cachedPrefixTokens,
          input: p.inputIds.length,
        ),
      );
      expect(other.rowForStep(p, 0), isNull);
    });

    test("halfToDouble agrees with the token probe's float16 decoder", () {
      for (final int bits in [0x0000, 0x8000, 0x3C00, 0xC000, 0x7BFF, 0x7C00, 0x0001, 0x6800, 0x3555]) {
        expect(halfToDouble(bits), float16Value(bits), reason: bits.toRadixString(16));
      }
    });
  });

  group("database v3", () {
    test("a v2 database gains the nullable resid column additively", () async {
      final Directory dir = Directory.systemTemp.createTempSync("sess-v2-");
      final File f = File("${dir.path}/s.sqlite");
      final SessionDatabase v2 = SessionDatabase(NativeDatabase(f));
      await v2.customSelect("SELECT 1").get();
      await v2.close();
      // Drop back to a v2 table shape.
      final SessionDatabase raw = SessionDatabase(
        NativeDatabase(
          f,
          setup: (db) {
            db.execute("ALTER TABLE token_probe DROP COLUMN resid");
            db.execute("PRAGMA user_version = 2");
          },
        ),
      );
      await raw.customSelect("SELECT 1").get();
      expect(raw.schemaVersion, 3);
      final List<QueryRow> cols = await raw.customSelect("PRAGMA table_info(token_probe)").get();
      expect(cols.map((QueryRow r) => r.read<String>("name")), contains("resid"));
      final QueryRow v = await raw.customSelect("PRAGMA user_version").getSingle();
      expect(v.read<int>("user_version"), 3);
      await raw.close();
      dir.deleteSync(recursive: true);
    });
  });

  group("export (schema 1.2)", () {
    test("residual sidecars sit next to the token probe ones with valid dtype, shape, hash and site", () async {
      final AppDatabase chat = memoryChat();
      const int u = 1764817800001, b = 1764817800002;
      final MsgNode root = MsgNode(0, createAtInUS: kConv);
      root.add(MsgNode(u)).add(MsgNode(b));
      final StoredConversation conv = await storeAndRead(chat, kConv, root, [user(u, "Hi Logi!"), bot(b, "Hi mom!\x17")]);
      final SessionService s = memoryService();
      await recordResponse(s, conversationId: kConv, responseId: b, history: ["Hi Logi!"], ids: [u], nowMs: b);
      final RequestRecord r = (await s.completeForMessage(
        b,
        status: RequestStatus.completed,
        completion: const {"response_text_at_completion": "Hi mom!", "token_probe_null_reason": null},
        nowMs: b + 500,
      ))!;
      final TokenProbeRecord p = await s.addTokenProbe(
        r,
        blob: probeGolden(),
        resid: residGolden(),
        meta: const {
          "model_identity": {"state": "ready"},
        },
        nowMs: b + 600,
      );
      expect(p.resid, isNotNull);
      final SessionData data = (await s.load(kConv))!;
      expect(data.tokenProbes.single.resid, residGolden());
      final SessionExportContext ctx = ctxAt(b + 1000);
      final Uint8List zip = buildBundleZip(
        sessions: [
          BundleSession(
            sessionId: data.session.sessionId,
            conversationId: kConv,
            title: conv.title,
            directory: "",
            files: buildSessionFiles(conv, data, ctx),
            tensors: buildSessionTensors(data),
          ),
        ],
        bundleType: "session",
        ctx: ctx,
      );
      final Map<String, List<int>> entries = {
        for (final ArchiveFile e in ZipDecoder().decodeBytes(zip).files)
          if (e.isFile) e.name: e.content as List<int>,
      };
      final Map manifest = jsonDecode(utf8.decode(entries[kFileManifest]!)) as Map;
      expect(manifest["schema_version"], "1.2");
      expect(kSessionSchemaVersion, "1.2");
      final List<Map> tensors = (manifest["tensors"] as List).cast<Map>();
      final List<Map> residT = [
        for (final Map t in tensors)
          if (t["capture_site"] == "l_out-6") t,
      ];
      expect(residT, hasLength(2));
      const Map<String, int> width = {"i32": 4, "f16": 2};
      for (final Map t in residT) {
        for (final String field in kTensorEntryFields) {
          expect(t.containsKey(field), isTrue, reason: "$field in ${t["path"]}");
        }
        final List<int> bytes = entries[t["path"]]!;
        expect(t["sha256"], sha256.convert(bytes).toString());
        final int count = (t["shape"] as List).fold<int>(1, (int a, Object? d) => a * (d as int));
        expect(bytes.length, count * width[t["dtype"]]!);
        expect(t["request_id"], r.requestId);
        expect(t["token_range"], [1, 5]);
        expect((t["path"] as String).startsWith("tensors/${r.requestId}/"), isTrue);
      }
      final Map rows = residT.firstWhere((Map t) => t["dtype"] == "f16");
      expect(rows["path"], "tensors/${r.requestId}/resid_l_out-6.f16.bin");
      expect(rows["shape"], [4, 4]);
      final ByteData f16 = ByteData.sublistView(Uint8List.fromList(entries[rows["path"]]!));
      expect(halfToDouble(f16.getUint16(2 * 5, Endian.little)), 3.140625);
      final Map trace = jsonDecode(utf8.decode(entries[kFileDebugTrace]!)) as Map;
      final Map req = (trace["requests"] as List).single as Map;
      expect(trace["schema_version"], "1.2");
      expect(req["resid_capture_null_reason"], isNull);
      final Map rc = req["resid_capture"] as Map;
      expect(rc["site"], "l_out-6");
      expect(rc["rows"], 4);
      expect((rc["tensor_paths"] as List).toSet(), {for (final Map t in residT) t["path"]});
      await chat.close();
    });

    test("with residual capture off, the request says why and no residual tensors are written", () async {
      final AppDatabase chat = memoryChat();
      const int u = 1764817800001, b = 1764817800002;
      final MsgNode root = MsgNode(0, createAtInUS: kConv);
      root.add(MsgNode(u)).add(MsgNode(b));
      await storeAndRead(chat, kConv, root, [user(u, "Hi Logi!"), bot(b, "Hi mom!\x17")]);
      final SessionService s = memoryService();
      await recordResponse(s, conversationId: kConv, responseId: b, history: ["Hi Logi!"], ids: [u], nowMs: b);
      final RequestRecord r = (await s.completeForMessage(b, status: RequestStatus.completed, completion: const {}, nowMs: b + 5))!;
      await s.addTokenProbe(r, blob: probeGolden(), meta: const {}, nowMs: b + 6);
      final SessionData data = (await s.load(kConv))!;
      expect([
        for (final TensorFile t in buildSessionTensors(data))
          if (t.path.contains("resid")) t,
      ], isEmpty);
      await expectLater(s.addTokenProbe(r, blob: probeGolden(), resid: Uint8List(3), meta: const {}, nowMs: b + 7), throwsFormatException);
      await chat.close();
    });
  });
}
