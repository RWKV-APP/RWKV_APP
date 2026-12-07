// Dart imports:
import 'dart:io';
import 'dart:typed_data';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/interp/gguf_container.dart';
import 'package:zone/func/interp/gguf_identity.dart';
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/giart_compat.dart';
import 'package:zone/func/interp/interp_library.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/widgets/interp/sae_feature_sheet.dart';

const String kDir = "test/interp/fixtures";

GgufIdentity tweak(GgufIdentity m, {String? arch, String? weights, String? fp, String? tok, int? nLayer, int? nEmbd}) => GgufIdentity(
  arch: arch ?? m.arch,
  weightsSha256: weights ?? m.weightsSha256,
  archFingerprint: fp ?? m.archFingerprint,
  tokenizerSha256: tok ?? m.tokenizerSha256,
  nVocab: m.nVocab,
  nLayer: nLayer ?? m.nLayer,
  nEmbd: nEmbd ?? m.nEmbd,
  fileType: m.fileType,
);

ResidCapture resid({int layer = 6, int dim = 8, int rows = 1}) => ResidCapture(
  seq: 1,
  layer: layer,
  dim: dim,
  rows: rows,
  flags: 0,
  cachedPrefixTokens: 0,
  inputTokens: rows,
  tokens: List<int>.filled(rows, 1),
  data: Uint16List(rows * dim),
);

InterpArtifact artifactOf(GiartInfo info, String sha) =>
    InterpArtifact(sha256: sha, path: "", fileName: "$sha.giart", sizeBytes: 0, importedAtMs: 0, info: info, examplesPath: null);

void main() {
  final GiartInfo info = parseGiartInfo(GgufBytesSource(File("$kDir/tiny_sae.giart").readAsBytesSync()));
  final GgufIdentity model = ggufIdentitySync("$kDir/tiny_model.gguf");

  group("artifact vs loaded model", () {
    test("same tensor data is exact and usable without opt-in", () {
      final GiartVerdict v = classifyGiart(info, model);
      expect(v.match, GiartMatch.exact);
      expect(giartUsable(v, optedIn: false), isTrue);
    });

    test("other weights with the same architecture and tokenizer are transferred, and need opt-in", () {
      final GiartVerdict v = classifyGiart(info, tweak(model, weights: "0" * 64));
      expect(v.match, GiartMatch.transferable);
      expect(v.message, contains("Refused by default"));
      expect(giartUsable(v, optedIn: false), isFalse);
      expect(giartUsable(v, optedIn: true), isTrue);
    });

    test("a separately converted file (other layout fingerprint, same width and layers) is transferred, never exact", () {
      for (final GgufIdentity m in [tweak(model, fp: "2" * 64), tweak(model, weights: "0" * 64, fp: "2" * 64)]) {
        final GiartVerdict v = classifyGiart(info, m);
        expect(v.match, GiartMatch.transferable);
        expect(v.message, contains("Refused by default"));
        expect(giartUsable(v, optedIn: false), isFalse);
        expect(giartUsable(v, optedIn: true), isTrue);
      }
    });

    test("a different tokenizer, arch, layer or width is refused even with opt-in", () {
      for (final (String why, GgufIdentity m) in [
        ("tokenizer", tweak(model, weights: "0" * 64, tok: "1" * 64)),
        ("arch", tweak(model, arch: "llama")),
        ("layer out of range", tweak(model, nLayer: 4)),
        ("width", tweak(model, nEmbd: 768)),
      ]) {
        final GiartVerdict v = classifyGiart(info, m);
        expect(v.match, GiartMatch.refused, reason: why);
        expect(giartUsable(v, optedIn: true), isFalse, reason: why);
        expect(v.message, isNotEmpty);
      }
    });

    test("no loaded model is refused with a reason", () {
      final GiartVerdict v = classifyGiart(info, null);
      expect(v.match, GiartMatch.refused);
      expect(v.message, contains("Load a local GGUF model"));
    });
  });

  group("artifact vs one stored capture", () {
    test("checks the capture's layer and width on top of the model", () {
      expect(classifyForCapture(info, model, resid()).match, GiartMatch.exact);
      expect(classifyForCapture(info, model, resid(layer: 5)).message, contains("captured layer 5"));
      expect(classifyForCapture(info, model, resid(dim: 4)).match, GiartMatch.refused);
      expect(classifyForCapture(info, null, resid()).message, contains("unknown"));
    });

    test("the capture's recorded identity wins; the per-file cache fills in a pending one", () {
      final Map<String, GgufIdentity> cache = {"/m.gguf|1|2": model};
      expect(
        identityOfCaptureMeta({
          "model_identity": {"identity": model.toJson()},
        }, const {})!.weightsSha256,
        model.weightsSha256,
      );
      expect(
        identityOfCaptureMeta({
          "model_identity": {"identity": null, "cache_key": "/m.gguf|1|2"},
        }, cache),
        same(model),
      );
      expect(
        identityOfCaptureMeta({
          "model_identity": {"identity": null, "cache_key": "/m.gguf|1|3"},
        }, cache),
        isNull,
      );
      expect(identityOfCaptureMeta(const {}, cache), isNull);
      expect(identityCacheKey("/m.gguf", 1, 2), "/m.gguf|1|2");
    });

    test("the viewer picks an exact artifact before an opted-in transfer, never a refused one", () {
      const GiartVerdict exact = GiartVerdict(GiartMatch.exact, "");
      const GiartVerdict transfer = GiartVerdict(GiartMatch.transferable, "");
      const GiartVerdict refused = GiartVerdict(GiartMatch.refused, "");
      final InterpArtifact a = artifactOf(info, "a"), b = artifactOf(info, "b"), c = artifactOf(info, "c");
      expect(
        pickSaeOption([
          (artifact: a, verdict: transfer, usable: true),
          (artifact: b, verdict: exact, usable: true),
        ])!.artifact.sha256,
        "b",
      );
      expect(pickSaeOption([(artifact: a, verdict: transfer, usable: true)])!.artifact.sha256, "a");
      expect(pickSaeOption([(artifact: a, verdict: transfer, usable: false), (artifact: c, verdict: refused, usable: false)]), isNull);
    });
  });

  test("measured drift leaves out absolute position 0, like the fit", () {
    ResidCapture at(int cached, int rows) => ResidCapture(
      seq: 1,
      layer: 6,
      dim: 1,
      rows: rows,
      flags: 0,
      cachedPrefixTokens: cached,
      inputTokens: cached + rows,
      tokens: List<int>.filled(rows, 1),
      data: Uint16List(rows),
    );
    expect(driftRows(at(0, 4)), [1, 2, 3]);
    expect(driftRows(at(5, 3)), [0, 1, 2]);
    expect(driftRows(at(0, 1)), isEmpty);
    expect(driftRows(at(0, 2000)).length, kDriftMaxRows);
    expect(driftRows(at(0, 2000)).first, 1);
  });

  test("measured drift samples at most kDriftMaxRows evenly spaced rows", () {
    expect(sampleRows(3, 512), [0, 1, 2]);
    final List<int> s = sampleRows(2048, 512);
    expect(s.length, 512);
    expect(s.first, 0);
    expect(s.last, lessThan(2048));
    expect(s.toSet().length, 512);
  });
}
