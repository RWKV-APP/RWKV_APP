// Dart imports:
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/widgets/session/token_probe_sheet.dart';

/// Galaxy Z Flip5 main screen, logical width.
const Size kNarrow = Size(360, 760);

Uint8List golden() => File("test/session/fixtures/token_probe_golden.bin").readAsBytesSync();

/// A step with every flag and the widest values the sheet can show.
TokenProbeStep wideStep() => TokenProbeStep(
  token: 65530,
  flags: ProbeStepFlag.emitted | ProbeStepFlag.masked | ProbeStepFlag.greedy | ProbeStepFlag.notInNucleus | ProbeStepFlag.stopToken,
  rawRank: 65535,
  postRank: -1,
  nucleusSize: 65536,
  rawLogit: -12345.678,
  postLogit: -98765.432,
  rawProb: 0.000012345,
  sampledProb: 0.123456,
  rawEntropy: 10.123456,
  postEntropy: 9.87654,
  rawIds: const [65530, 65000, 12, -1],
  rawProbs: const [0.5, 0.25, 0.0000123, 0],
  postIds: const [65000, 65530, 7, 65535],
  postProbs: const [0.6, 0.123456, 0.004, 0.0001],
);

TokenProbeCapture withSteps(TokenProbeCapture g, List<TokenProbeStep> steps) => TokenProbeCapture(
  seq: g.seq,
  status: g.status,
  topK: 4,
  startedMs: g.startedMs,
  finishedMs: g.finishedMs,
  vocab: 65536,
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
  steps: steps,
);

/// [tall] keeps the 360 dp width but makes the view tall enough that the
/// whole lazily built list is laid out at once, so every label can be checked.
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

/// Scrolls the sheet's list to the end on the real 360 x 760 view, failing on any overflow on the way.
Future<void> scrollThrough(WidgetTester tester) async {
  for (int i = 0; i < 12; i++) {
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: "after scrolling ${(i + 1) * 300} px");
  }
}

/// Every Text and RichText in the tree laid out on one line where it must be.
void expectSingleLine(WidgetTester tester, String text) {
  final Finder f = find.text(text, findRichText: true);
  expect(f, findsWidgets, reason: text);
  for (final Element e in f.evaluate()) {
    final RenderParagraph p = e.renderObject! as RenderParagraph;
    final double line = p.text.style!.fontSize! * 1.3;
    final double scaled = p.textScaler.scale(line);
    expect(p.size.height, lessThan(scaled * 1.5), reason: "\"$text\" wrapped onto a second line");
    expect(p.didExceedMaxLines, isFalse, reason: "\"$text\" was cut");
  }
}

void main() {
  final TokenProbeCapture g = TokenProbeCapture.parse(golden());

  for (final Brightness brightness in Brightness.values) {
    for (final double scale in [1.0, 1.3]) {
      final String tag = "${brightness.name} at text scale $scale";

      testWidgets("token detail sheet fits 360 dp without overflow, $tag", (WidgetTester tester) async {
        final TokenProbeCapture c = withSteps(g, [wideStep(), ...g.steps]);
        await pumpAt(
          tester,
          TokenDetailSheet(capture: c, index: 0, vocab: null),
          brightness: brightness,
          scale: scale,
        );
        expect(tester.takeException(), isNull);
        await scrollThrough(tester);
        await pumpAt(
          tester,
          TokenDetailSheet(capture: c, index: 0, vocab: null),
          brightness: brightness,
          scale: scale,
          tall: true,
        );
        expect(tester.takeException(), isNull);
        for (final String label in ["Pᵢ", "rank", "H", "logit", "kept", "raw model", "adjusted", "mask applied", "in reply"]) {
          expectSingleLine(tester, label);
        }
        for (final String value in ["1.2e-5", "12.3%", "#65535", "outside", "10.123", "9.877", "-12345.678", "-98765.432", "65536"]) {
          expectSingleLine(tester, value);
        }
      });

      testWidgets("detail sheet keeps only the token line above the table, $tag", (WidgetTester tester) async {
        final TokenProbeCapture c = withSteps(g, [wideStep(), ...g.steps]);
        await pumpAt(
          tester,
          TokenDetailSheet(capture: c, index: 0, vocab: null),
          brightness: brightness,
          scale: scale,
          tall: true,
        );
        expect(find.textContaining("token 1 of ${c.steps.length}", findRichText: true), findsOneWidget);
        for (final String gone in [TokenProbeStrings.statsNote, TokenProbeStrings.rawAlternatives, TokenProbeStrings.sampledAlternatives]) {
          expect(find.text(gone), findsNothing, reason: gone);
        }
        for (final String old in ["prob", "entropy", "Raw model", "Sampled"]) {
          expect(find.text(old), findsNothing, reason: old);
        }
      });

      testWidgets("golden steps render in the detail sheet, $tag", (WidgetTester tester) async {
        for (int i = 0; i < g.steps.length; i++) {
          await pumpAt(
            tester,
            TokenDetailSheet(capture: g, index: i, vocab: null),
            brightness: brightness,
            scale: scale,
          );
          expect(tester.takeException(), isNull, reason: "step $i");
        }
      });

      testWidgets("capture list fits 360 dp without overflow, $tag", (WidgetTester tester) async {
        final TokenProbeRecord r = TokenProbeRecord(
          probeId: "p",
          requestId: "r",
          sessionId: "s",
          segmentId: "g",
          responseMessageId: 1,
          capturedAtMs: 0,
          meta: const {"response_text_match": false},
          blob: golden(),
        );
        await pumpAt(
          tester,
          TokenProbeCaptureList(captures: [(r, g), (r, g)], vocab: null),
          brightness: brightness,
          scale: scale,
        );
        expect(tester.takeException(), isNull);
        await scrollThrough(tester);
        await pumpAt(
          tester,
          TokenProbeCaptureList(captures: [(r, g), (r, g)], vocab: null),
          brightness: brightness,
          scale: scale,
          tall: true,
        );
        expect(tester.takeException(), isNull);
        expect(find.text(TokenProbeStrings.textMismatch), findsNWidgets(2));
      });
    }
  }

  testWidgets("sheet colours follow the app theme", (WidgetTester tester) async {
    late TokenProbeColors seen;
    for (final (Brightness b, TokenProbeColors want) in [
      (Brightness.light, TokenProbeColors.light),
      (Brightness.dark, TokenProbeColors.dark),
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: b),
          home: Builder(
            builder: (BuildContext context) {
              seen = TokenProbeColors.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(identical(seen, want), isTrue, reason: b.name);
    }
    // Dark mode: light text on dark surfaces.
    expect(TokenProbeColors.dark.ink.computeLuminance(), greaterThan(TokenProbeColors.dark.sheet.computeLuminance()));
    expect(TokenProbeColors.light.ink.computeLuminance(), lessThan(TokenProbeColors.light.sheet.computeLuminance()));
  });

  test("every text and bar colour meets its contrast floor in both modes", () {
    double ratio(Color a, Color b) {
      final double la = a.computeLuminance(), lb = b.computeLuminance();
      return (math.max(la, lb) + .05) / (math.min(la, lb) + .05);
    }

    for (final TokenProbeColors c in [TokenProbeColors.light, TokenProbeColors.dark]) {
      for (final Color bg in [c.sheet, c.card, c.pinkSoft, c.lilacSoft]) {
        expect(ratio(c.ink, bg), greaterThanOrEqualTo(7.0));
        expect(ratio(c.muted, bg), greaterThanOrEqualTo(4.5));
        expect(ratio(c.warn, bg), greaterThanOrEqualTo(4.3));
      }
      expect(ratio(c.pinkBar, c.pinkSoft), greaterThanOrEqualTo(3.0));
      expect(ratio(c.lilacBar, c.lilacSoft), greaterThanOrEqualTo(3.0));
      expect(ratio(c.pinkBar, c.card), greaterThanOrEqualTo(3.0));
      expect(ratio(c.lilacBar, c.card), greaterThanOrEqualTo(3.0));
    }
  });

  test("the masked flag reads as a mask applied at that step, not a masked token", () {
    final List<(String, String)> f = TokenProbeFlagText.of(ProbeStepFlag.emitted | ProbeStepFlag.masked);
    expect(f.map(((String, String) e) => e.$1), ["in reply", "mask applied"]);
    expect(f.last.$2, contains("This token itself was allowed"));
    for (final int bit in [1, 2, 4, 8, 16, 32, 64, 128]) {
      expect(TokenProbeFlagText.of(bit), hasLength(1), reason: "flag $bit has no label");
    }
  });
}
