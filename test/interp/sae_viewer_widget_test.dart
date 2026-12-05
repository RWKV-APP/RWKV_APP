// Dart imports:
import 'dart:io';
import 'dart:typed_data';

// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/giart_compat.dart';
import 'package:zone/func/interp/interp_library.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/widgets/interp/interp_artifacts_page.dart';
import 'package:zone/widgets/interp/interp_ui.dart';
import 'package:zone/widgets/interp/sae_feature_sheet.dart';
import 'package:zone/widgets/session/token_probe_sheet.dart';

/// Galaxy Z Flip5 main screen, logical width.
const Size kNarrow = Size(360, 760);
const String kDir = "test/interp/fixtures";

Future<void> pumpAt(WidgetTester tester, Widget child, {required Brightness brightness, required double scale, bool tall = false}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = tall ? Size(kNarrow.width, 4000) : kNarrow;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(brightness: brightness),
      builder: (BuildContext context, Widget? app) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: app!,
      ),
      home: Builder(
        builder: (BuildContext context) => Scaffold(backgroundColor: TokenProbeColors.of(context).sheet, body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> scrollThrough(WidgetTester tester) async {
  for (int i = 0; i < 10; i++) {
    await tester.drag(find.byType(ListView).first, const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: "after scrolling ${(i + 1) * 300} px");
  }
}

/// Every match is laid out on one line and not cut.
void expectSingleLine(WidgetTester tester, String text) {
  final Finder f = find.text(text, findRichText: true);
  expect(f, findsWidgets, reason: text);
  for (final Element e in f.evaluate()) {
    final RenderParagraph p = e.renderObject! as RenderParagraph;
    final double line = p.text.style!.fontSize! * 1.3;
    expect(p.size.height, lessThan(p.textScaler.scale(line) * 1.5), reason: "\"$text\" wrapped onto a second line");
    expect(p.didExceedMaxLines, isFalse, reason: "\"$text\" was cut");
  }
}

/// The widest artifact the screens can show: the release's sizes, a long name.
GiartInfo wideInfo(GiartInfo tiny) => GiartInfo(
  formatVersion: 1,
  kind: "resid_sae",
  method: "topk_sae(k=32, n_latents=3072)",
  model: GiartModel(
    arch: "rwkv7",
    weightsSha256: tiny.model.weightsSha256,
    fileSha256: "",
    archFingerprint: tiny.model.archFingerprint,
    tokenizerSha256: tiny.model.tokenizerSha256,
    fileType: "Q8_0",
    label: "rwkv7-g1d-0.1b-20260129-ctx8192-q8_0.gguf",
  ),
  site: "l_out-11",
  layers: const [11],
  normalization: "center+scale",
  tensorLayout: "",
  captureEngine: "",
  metrics: const {
    "heldout": {"fvu_normalized_space": 0.1963043213675053},
  },
  dModel: 768,
  nLatents: 3072,
  k: 32,
);

InterpArtifact artifact(GiartInfo info, String sha, {String? name, bool examples = true}) => InterpArtifact(
  sha256: sha,
  path: "",
  fileName: name ?? "rwkv7-g1d-0.1b-sae-l_out-6-with-an-unusually-long-file-name-from-the-downloads-folder.giart",
  sizeBytes: 9467712,
  importedAtMs: 0,
  info: info,
  examplesPath: examples ? "x" : null,
);

/// A residual blob for the golden token probe: rows for the uncached input and every fed-back token.
ResidCapture residFor(TokenProbeCapture p, {required int dim}) {
  final List<int> fed = [...p.inputIds.sublist(p.cachedPrefixTokens), for (int i = 0; i < p.steps.length - 1; i++) p.steps[i].token];
  final Uint16List data = Uint16List(fed.length * dim);
  for (int i = 0; i < data.length; i++) {
    data[i] = float16Bits(((i * 37) % 11 - 5) / 2);
  }
  return ResidCapture(
    seq: 1,
    layer: 6,
    dim: dim,
    rows: fed.length,
    flags: 0,
    cachedPrefixTokens: p.cachedPrefixTokens,
    inputTokens: p.inputIds.length,
    tokens: fed,
    data: data,
  );
}

SaeEncoding wideEncoding() => SaeEncoding(
  active: [for (int i = 0; i < 32; i++) (3071 - i * 7, 123.456 - i * 3.5)],
  normalized: Float64List(8),
  reconstruction: Float64List(8),
  squaredError: 0.123456,
  squaredNorm: 1.0,
);

void main() {
  final Sae sae = Sae.load(File("$kDir/tiny_sae.giart").readAsBytesSync());
  final InterpExamples examples = InterpExamples.parse(File("$kDir/tiny_sae.giart-examples").readAsBytesSync());
  final TokenProbeCapture probe = TokenProbeCapture.parse(File("test/session/fixtures/token_probe_golden.bin").readAsBytesSync());
  final ResidCapture resid = residFor(probe, dim: 8);
  final TokenProbeRecord record = TokenProbeRecord(
    probeId: "p",
    requestId: "r",
    sessionId: "s",
    segmentId: "g",
    responseMessageId: 1,
    capturedAtMs: 0,
    meta: const {},
    blob: Uint8List(0),
  );
  final InterpArtifact tinyArt = artifact(sae.info, "a" * 64);
  final InterpArtifact wideArt = artifact(wideInfo(sae.info), "b" * 64);
  const GiartVerdict transfer = GiartVerdict(GiartMatch.transferable, "Fit on different weights of the same architecture and tokenizer.");
  const GiartVerdict exact = GiartVerdict(GiartMatch.exact, "Exact match: fit on this model's weights.");
  const GiartVerdict refused = GiartVerdict(
    GiartMatch.refused,
    "The loaded model uses a different tokenizer than the one this artifact was fit with.",
  );

  for (final Brightness brightness in Brightness.values) {
    for (final double scale in [1.0, 1.3]) {
      final String tag = "${brightness.name} at text scale $scale";

      testWidgets("artifacts screen fits 360 dp in every compatibility state, $tag", (WidgetTester tester) async {
        final List<InterpArtifact> arts = [
          artifact(wideInfo(sae.info), "1" * 64),
          artifact(wideInfo(sae.info), "2" * 64, examples: false),
          artifact(wideInfo(sae.info), "3" * 64),
        ];
        final Map<String, GiartVerdict> v = {arts[0].sha256: exact, arts[1].sha256: transfer, arts[2].sha256: refused};
        Widget view() => InterpArtifactsView(
          artifacts: arts,
          verdictOf: (InterpArtifact a) => v[a.sha256]!,
          optIn: {arts[1].sha256},
          captureOn: true,
          captureLayer: 11,
          importing: false,
          modelLine: "rwkv7-g1d-0.1b-20260129-ctx8192-q8_0.gguf · ${InterpStrings.hashing}",
          onCapture: (_) {},
          onImport: () {},
          onOptIn: (_, _) {},
          onDelete: (_) {},
        );
        await pumpAt(tester, view(), brightness: brightness, scale: scale);
        expect(tester.takeException(), isNull);
        await scrollThrough(tester);
        await pumpAt(tester, view(), brightness: brightness, scale: scale, tall: true);
        expect(tester.takeException(), isNull);
        for (final String label in [
          InterpStrings.capture,
          InterpStrings.import,
          InterpStrings.exact,
          InterpStrings.transferred,
          InterpStrings.refused,
          InterpStrings.allowTransferred,
          "SAE features · layer 11 residual",
          "3072 features · TopK k=32 · d=768",
          "fit FVU 0.196 · ${InterpStrings.noExamples}",
        ]) {
          expectSingleLine(tester, label);
        }
        expect(find.textContaining("neuron"), findsNothing);
        expect(find.textContaining("✦"), findsNothing);
        expect(find.textContaining("✧"), findsNothing);
        expect(find.text(refused.message), findsOneWidget);
      });

      testWidgets("empty artifacts screen fits 360 dp, $tag", (WidgetTester tester) async {
        await pumpAt(
          tester,
          InterpArtifactsView(
            artifacts: const [],
            verdictOf: (_) => exact,
            optIn: const {},
            captureOn: false,
            captureLayer: -1,
            importing: true,
            modelLine: InterpStrings.notGguf,
            onCapture: (_) {},
            onImport: () {},
            onOptIn: (_, _) {},
            onDelete: (_) {},
          ),
          brightness: brightness,
          scale: scale,
        );
        expect(tester.takeException(), isNull);
        expect(find.text(InterpStrings.empty), findsOneWidget);
        expectSingleLine(tester, InterpStrings.importing);
      });

      testWidgets("reply view: transferred badge with measured FVU, token tap opens features, $tag", (WidgetTester tester) async {
        final SaeSheetData data = SaeSheetData(
          record: record,
          capture: probe,
          resid: resid,
          options: [(artifact: tinyArt, verdict: transfer, usable: true)],
          active: (artifact: tinyArt, verdict: transfer, usable: true),
          sae: sae,
          drift: driftOnCapture(sae, resid),
          examples: examples,
        );
        await pumpAt(
          tester,
          SaeCaptureView(data: data),
          brightness: brightness,
          scale: scale,
        );
        expect(tester.takeException(), isNull);
        expectSingleLine(tester, "SAE features · layer 6 residual");
        expectSingleLine(tester, InterpStrings.transferred);
        expect(find.textContaining("FVU ${formatFvu(data.drift!.fvu)} on ${data.drift!.rows} rows"), findsOneWidget);
        // The first reply token has a row; tapping it opens the feature list.
        await tester.tap(find.byType(InkWell).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(SaeTokenFeaturesSheet), findsOneWidget);
        expect(find.textContaining("position FVU"), findsOneWidget);
      });

      testWidgets("reply view without a usable artifact lists the reasons, $tag", (WidgetTester tester) async {
        final SaeSheetData data = SaeSheetData(
          record: record,
          capture: probe,
          resid: resid,
          options: [(artifact: wideArt, verdict: refused, usable: false), (artifact: tinyArt, verdict: transfer, usable: false)],
        );
        await pumpAt(
          tester,
          SaeCaptureView(data: data, onOpenArtifacts: () {}),
          brightness: brightness,
          scale: scale,
          tall: true,
        );
        expect(tester.takeException(), isNull);
        expect(find.text(InterpStrings.noUsable), findsOneWidget);
        expect(find.text(refused.message), findsOneWidget);
        expectSingleLine(tester, InterpStrings.openArtifacts);
        await pumpAt(
          tester,
          const SaeCaptureView(data: SaeSheetData()),
          brightness: brightness,
          scale: scale,
        );
        expect(find.text(InterpStrings.nothing), findsOneWidget);
      });

      testWidgets("token features sheet fits 360 dp with 32 wide rows, $tag", (WidgetTester tester) async {
        Widget sheet() => SaeTokenFeaturesSheet(
          tokenLabel: "⏎⏎ a rather long token label",
          tokenId: 65530,
          position: 1234,
          positions: 4096,
          layer: 11,
          encoding: wideEncoding(),
          transferred: true,
          drift: const SaeDrift(rows: 512, fvu: 12.3456, meanL0: 32, relativeError: 1),
          fitFvu: 0.1963,
          examples: examples,
        );
        await pumpAt(tester, sheet(), brightness: brightness, scale: scale);
        expect(tester.takeException(), isNull);
        await scrollThrough(tester);
        await pumpAt(tester, sheet(), brightness: brightness, scale: scale, tall: true);
        expect(tester.takeException(), isNull);
        for (final String label in [
          "SAE features · layer 11 residual",
          "feature #3071",
          "feature #2854",
          "123.46",
          "position FVU 0.123 · 32 active",
          "FVU 12.346 on 512 rows · fit 0.196",
          "Token 1235 of 4096",
        ]) {
          expectSingleLine(tester, label);
        }
      });

      testWidgets("feature examples sheet fits 360 dp, $tag", (WidgetTester tester) async {
        await pumpAt(
          tester,
          SaeFeatureExamplesSheet(feature: 3, activation: 1234.5678, layer: 6, examples: examples.of(3)),
          brightness: brightness,
          scale: scale,
          tall: true,
        );
        expect(tester.takeException(), isNull);
        expectSingleLine(tester, "feature #3");
        expect(find.textContaining("fox", findRichText: true), findsWidgets);
        expect(find.text(InterpStrings.examplesNote), findsOneWidget);
        await pumpAt(
          tester,
          const SaeFeatureExamplesSheet(feature: 7, activation: 1, layer: 6, examples: null),
          brightness: brightness,
          scale: scale,
        );
        expect(find.text(InterpStrings.noExamplesForFeature), findsOneWidget);
      });
    }
  }
}
