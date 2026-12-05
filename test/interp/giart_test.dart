// Dart imports:
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/interp/gguf_container.dart';
import 'package:zone/func/interp/gguf_identity.dart';
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/interp_library.dart';

/// Fixtures written by test/interp/fixtures/make_interp_fixtures.py.
const String kDir = "test/interp/fixtures";

Uint8List bytes(String name) => File("$kDir/$name").readAsBytesSync();

Map<String, Object?> reference() => (jsonDecode(File("$kDir/tiny_reference.json").readAsStringSync()) as Map).cast<String, Object?>();

void main() {
  final Map<String, Object?> ref = reference();
  final Map ident = ref["model_identity"] as Map;

  group(".giart header", () {
    test("the tiny fixture parses with its model pin, site and sizes", () {
      final GiartInfo info = parseGiartInfo(GgufBytesSource(bytes("tiny_sae.giart")));
      expect(info.kind, "resid_sae");
      expect(info.site, "l_out-6");
      expect(info.siteLayer, 6);
      expect(info.layers, [6]);
      expect(info.dModel, 8);
      expect(info.nLatents, 16);
      expect(info.k, 4);
      expect(info.heldoutFvu, 0.25);
      expect(info.model.arch, "rwkv7");
      expect(info.model.weightsSha256, ident["weights_sha256"]);
      expect(info.model.archFingerprint, ident["arch_fingerprint"]);
      expect(info.model.tokenizerSha256, ident["tokenizer_sha256"]);
      expect(info.model.fileSha256, ident["file_sha256"]);
    });

    test("a model GGUF is refused as an artifact", () {
      expect(
        () => parseGiartInfo(GgufBytesSource(bytes("tiny_model.gguf"))),
        throwsA(
          isA<GgufFormatException>().having((GgufFormatException e) => e.message, "message", contains("Model files can't be imported")),
        ),
      );
    });

    test("truncated or foreign bytes are refused", () {
      final Uint8List g = bytes("tiny_sae.giart");
      expect(() => Sae.load(Uint8List.sublistView(g, 0, g.length - 64)), throwsA(isA<FormatException>()));
      expect(() => parseGiartInfo(GgufBytesSource(Uint8List.fromList(utf8.encode("not a gguf at all")))), throwsA(isA<FormatException>()));
    });
  });

  group("model identity", () {
    test("matches the glitter-interp pipeline on the tiny model", () {
      final GgufIdentity id = ggufIdentitySync("$kDir/tiny_model.gguf");
      expect(id.arch, ident["arch"]);
      expect(id.weightsSha256, ident["weights_sha256"]);
      expect(id.archFingerprint, ident["arch_fingerprint"]);
      expect(id.tokenizerSha256, ident["tokenizer_sha256"]);
      expect(id.nVocab, ident["n_vocab"]);
      expect(id.nLayer, ident["n_layer"]);
      expect(id.nEmbd, ident["n_embd"]);
      expect(id.fileType, ident["file_type"]);
      expect(GgufIdentity.fromJson(id.toJson()).toJson(), id.toJson());
    });

    test("hashing never writes the model file", () {
      final File f = File("$kDir/tiny_model.gguf");
      final Uint8List before = f.readAsBytesSync();
      final DateTime mtime = f.lastModifiedSync();
      ggufIdentitySync(f.path);
      expect(f.readAsBytesSync(), before);
      expect(f.lastModifiedSync(), mtime);
    });
  });

  group("TopK encoder", () {
    final Sae sae = Sae.load(bytes("tiny_sae.giart"));
    final List rows = ref["rows"] as List;

    test("matches the numpy reference row by row", () {
      for (int r = 0; r < rows.length; r++) {
        final Map want = rows[r] as Map;
        final List<double> x = [for (final Object? v in want["x"] as List) (v as num).toDouble()];
        final SaeEncoding e = sae.encode(x);
        final List wantActive = want["active"] as List;
        expect(e.active.length, wantActive.length, reason: "row $r");
        for (int i = 0; i < wantActive.length; i++) {
          final List a = wantActive[i] as List;
          expect(e.active[i].$1, a[0], reason: "row $r rank $i id");
          expect(e.active[i].$2, closeTo((a[1] as num).toDouble(), 1e-5), reason: "row $r rank $i activation");
        }
        final List xhat = want["xhat"] as List;
        for (int j = 0; j < xhat.length; j++) {
          expect(e.reconstruction[j], closeTo((xhat[j] as num).toDouble(), 1e-5), reason: "row $r xhat $j");
        }
        expect(e.squaredError, closeTo((want["squared_error"] as num).toDouble(), 1e-5));
        final Object? rel = want["relative_error"];
        if (rel == null) {
          expect(e.relativeError.isNaN, isTrue, reason: "row $r sits on the mean");
        } else {
          expect(e.relativeError, closeTo((rel as num).toDouble(), 1e-6));
        }
      }
    });

    test("keeps at most k features, all positive, strongest first", () {
      for (final Object? row in rows) {
        final SaeEncoding e = sae.encode([for (final Object? v in (row as Map)["x"] as List) (v as num).toDouble()]);
        expect(e.active.length, lessThanOrEqualTo(sae.k));
        for (int i = 0; i < e.active.length; i++) {
          expect(e.active[i].$2, greaterThan(0));
          if (i > 0) expect(e.active[i].$2, lessThanOrEqualTo(e.active[i - 1].$2));
        }
      }
    });

    test("top-k is taken on pre-activations, then negative kept values are dropped", () {
      for (final double fill in [-1e4, -3.0, 0.5, 1e4]) {
        final List<double> x = List<double>.filled(8, fill);
        final List<double> xn = sae.normalize(x);
        final List<double> pre = [
          for (int i = 0; i < sae.n; i++)
            sae.encB[i] +
                [for (int j = 0; j < sae.d; j++) sae.encW[i * sae.d + j] * (xn[j] - sae.decB[j])].reduce((double a, double b) => a + b),
        ];
        final List<int> order = List<int>.generate(sae.n, (int i) => i)
          ..sort((int a, int b) => pre[b] != pre[a] ? pre[b].compareTo(pre[a]) : a.compareTo(b));
        final List<int> want = [
          for (final int i in order.take(sae.k))
            if (pre[i] > 0) i,
        ];
        expect([for (final (int, double) a in sae.encode(x).active) a.$1], want, reason: "fill $fill");
      }
    });

    test("drift FVU over the rows matches the pipeline's definition", () {
      final SaeDrift d = sae.drift([
        for (final Object? row in rows) [for (final Object? v in (row as Map)["x"] as List) (v as num).toDouble()],
      ]);
      final Map want = ref["drift"] as Map;
      expect(d.rows, rows.length);
      expect(d.fvu, closeTo((want["fvu"] as num).toDouble(), 1e-6));
      expect(d.meanL0, (want["mean_l0"] as num).toDouble());
      expect(sae.drift(const []).rows, 0);
    });
  });

  group("examples sidecar", () {
    test("parses and is keyed to its artifact by SHA-256", () {
      final InterpExamples ex = InterpExamples.parse(bytes("tiny_sae.giart-examples"));
      expect(ex.giartSha256, ref["giart_sha256"]);
      expect(ex.site, "l_out-6");
      expect(ex.nLatents, 16);
      expect(ex.features.length, 16);
      expect(ex.of(3)!.frequency, 0.0125);
      expect(ex.of(3)!.top.first.token, " fox");
      expect(ex.of(3)!.top.first.activation, 4.5);
      expect(ex.of(0)!.top, isEmpty);
      expect(ex.of(99), isNull);
    });

    test("anything else is refused", () {
      expect(() => InterpExamples.parse(bytes("tiny_sae.giart")), throwsA(isA<FormatException>()));
      expect(() => InterpExamples.parse(gzip.encode(utf8.encode('{"format":"other"}'))), throwsA(isA<FormatException>()));
    });
  });
}
