// Dart imports:
import 'dart:math' as math;

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/session/rwkv_vocab.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/message.dart' as model;
import 'package:zone/store/p.dart';

/// Strings for the token probability inspector. English only for now.
abstract final class TokenProbeStrings {
  static const String toggle = "Capture token probabilities";
  static const String toggleHint =
      "For new replies: each generated token's raw model probability, the probability it was actually sampled with, "
      "entropy and the top alternatives. Read-only; never changes what is sampled. Local only. Needs session recording.";
  static const String topK = "Alternatives kept per token";
  static const String unavailable = "This build's native library has no token probability inspector";
  static const String chip = "Token probs";
  static const String title = "Token probabilities";
  static const String tapHint = "Tap a token for its rank, probabilities and alternatives.";
  static const String rawTitle = "Raw model";
  static const String sampledTitle = "Sampled";
  static const String rawLegend = "Raw model: softmax of the model's logits, before penalties, masks and sampling.";
  static const String sampledLegend =
      "Sampled: the distribution the sampler drew from, after penalties, masks, temperature, top-k and top-p.";
  static const String rawAlternatives = "Top alternatives before penalties and sampling";
  static const String sampledAlternatives = "Top alternatives after penalties, masks, temperature, top-k and top-p";
  static const String statsNote = "Entropy is in nats. The sampled logit is the one the sampler saw, after penalties and masks.";
  static const String nothing = "No capture is stored for this reply.";
  static const String notInReply = "not in reply";
  static const String devicePath = "Chosen on a device sampler: the CPU never saw these logits, so nothing was measured for this token.";
  static const String textMismatch = "The decoded tokens differ from the stored reply text (it may have been edited).";
}

/// What a per-step flag (glitter_probe.h) means, as a short chip label and one plain sentence.
abstract final class TokenProbeFlagText {
  static const Map<int, (String, String)> _byFlag = {
    ProbeStepFlag.emitted: ("in reply", "This token was added to the reply text."),
    ProbeStepFlag.stopToken: ("stop sequence", "This token completed a stop sequence, so it isn't shown in the reply."),
    ProbeStepFlag.endToken: ("end of text", "Token 0 (end of text): generation stopped here."),
    ProbeStepFlag.greedy: ("greedy", "The sampler took the single most likely token (top-k 1 or top-p 0)."),
    ProbeStepFlag.devicePath: ("device sampler", "Chosen on a device sampler; the CPU never saw the logits."),
    ProbeStepFlag.masked: (
      "mask applied",
      "A thinking-tag or language mask blocked some tokens before this step was sampled. This token itself was allowed.",
    ),
    ProbeStepFlag.notInNucleus: (
      "outside kept set",
      "The sampled token is missing from the rebuilt sampling distribution, so the capture and the sampler disagree here.",
    ),
    ProbeStepFlag.stopSignal: ("discarded", "You pressed stop after this token was sampled, so it was thrown away."),
  };

  /// (label, explanation) for every flag set in [flags], in bit order.
  static List<(String, String)> of(int flags) => [
    for (final MapEntry<int, (String, String)> e in _byFlag.entries)
      if (flags & e.key != 0) e.value,
  ];
}

/// Pink / lilac palette for the inspector, following the app's light or dark theme.
@immutable
class TokenProbeColors {
  final Color sheet;
  final Color card;
  final Color ink;
  final Color muted;

  /// Accent swatches, column borders and the selected-row outline.
  final Color pink;
  final Color lilac;

  /// Probability bars (at least 3:1 against their track and the card).
  final Color pinkBar;
  final Color lilacBar;
  final Color pinkSoft;
  final Color lilacSoft;
  final Color line;

  /// Text that warns (decoded tokens differ from the stored reply).
  final Color warn;

  const TokenProbeColors({
    required this.sheet,
    required this.card,
    required this.ink,
    required this.muted,
    required this.pink,
    required this.lilac,
    required this.pinkBar,
    required this.lilacBar,
    required this.pinkSoft,
    required this.lilacSoft,
    required this.line,
    required this.warn,
  });

  static const TokenProbeColors light = TokenProbeColors(
    sheet: Color(0xFFFCF6FB),
    card: Color(0xFFFFFFFF),
    ink: Color(0xFF4A2B4F),
    muted: Color(0xFF7A5F80),
    pink: Color(0xFFE58BB8),
    lilac: Color(0xFFA98BDB),
    pinkBar: Color(0xFFCC5F98),
    lilacBar: Color(0xFF8A6BCB),
    pinkSoft: Color(0xFFFBE3EF),
    lilacSoft: Color(0xFFEDE5FA),
    line: Color(0xFFEAD9EC),
    warn: Color(0xFFB0447A),
  );

  static const TokenProbeColors dark = TokenProbeColors(
    sheet: Color(0xFF1E1622),
    card: Color(0xFF2A1F2F),
    ink: Color(0xFFF6E9F4),
    muted: Color(0xFFC9B4CD),
    pink: Color(0xFFF09AC6),
    lilac: Color(0xFFBBA3EC),
    pinkBar: Color(0xFFF09AC6),
    lilacBar: Color(0xFFBBA3EC),
    pinkSoft: Color(0xFF4A2A3E),
    lilacSoft: Color(0xFF372D4F),
    line: Color(0xFF4D3B54),
    warn: Color(0xFFF5A3CB),
  );

  /// The app sets [ThemeData.brightness] from its own light / dark theme (main.dart).
  static TokenProbeColors of(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? dark : light;
}

const String _font = "Comfortaa";

TextStyle _text(TokenProbeColors c, {double size = 13, Color? color, FontWeight weight = FontWeight.w400}) =>
    TextStyle(fontFamily: _font, fontSize: size, color: color ?? c.ink, fontWeight: weight, height: 1.3);

String formatProb(double p) => formatProbability(p);

String _formatNats(double h) => h.isNaN ? "—" : h.toStringAsFixed(3);

String _formatLogit(double v) => v.isNaN ? "—" : v.toStringAsFixed(3);

/// One line of text that never wraps: it shrinks to fit its box instead.
class _OneLine extends StatelessWidget {
  final String text;
  final TextStyle style;
  final AlignmentGeometry alignment;

  const _OneLine(this.text, {required this.style, this.alignment = AlignmentDirectional.centerStart});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: Text(text, style: style, maxLines: 1, softWrap: false),
    );
  }
}

/// Small pill under a reply that has a stored capture.
class MessageTokenProbeChip extends ConsumerWidget {
  final model.Message msg;

  const MessageTokenProbeChip({super.key, required this.msg});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool has = ref.watch(P.session.probeMessages.select((Set<int> ids) => ids.contains(msg.id)));
    if (!has) return const SizedBox.shrink();
    final TokenProbeColors c = TokenProbeColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 2, left: 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => P.session.showTokenProbeSheet(context, msg),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: c.lilacSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: c.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bar_chart_rounded, size: 14, color: c.lilac),
              const SizedBox(width: 4),
              Text(TokenProbeStrings.chip, style: _text(c, size: 11), maxLines: 1, softWrap: false),
            ],
          ),
        ),
      ),
    );
  }
}

/// All captures of one reply, as tappable tokens.
class TokenProbeSheet extends StatefulWidget {
  final int messageId;

  const TokenProbeSheet({super.key, required this.messageId});

  @override
  State<TokenProbeSheet> createState() => _TokenProbeSheetState();
}

class _TokenProbeSheetState extends State<TokenProbeSheet> {
  late final Future<(List<TokenProbeRecord>, RwkvVocab?)> _data = () async {
    final List<TokenProbeRecord> records = await P.session.tokenProbesForMessage(widget.messageId);
    return (records, await P.session.loadVocab());
  }();

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .7,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return FutureBuilder<(List<TokenProbeRecord>, RwkvVocab?)>(
          future: _data,
          builder: (BuildContext context, AsyncSnapshot<(List<TokenProbeRecord>, RwkvVocab?)> snap) {
            if (!snap.hasData) {
              return Center(child: CircularProgressIndicator(color: c.lilac));
            }
            final (List<TokenProbeRecord> records, RwkvVocab? vocab) = snap.data!;
            final List<(TokenProbeRecord, TokenProbeCapture)> captures = [];
            for (final TokenProbeRecord r in records) {
              try {
                captures.add((r, r.capture));
              } on FormatException {
                continue;
              }
            }
            return TokenProbeCaptureList(captures: captures, vocab: vocab, controller: controller);
          },
        );
      },
    );
  }
}

/// The body of [TokenProbeSheet], without the database lookup.
class TokenProbeCaptureList extends StatelessWidget {
  final List<(TokenProbeRecord, TokenProbeCapture)> captures;
  final RwkvVocab? vocab;
  final ScrollController? controller;

  const TokenProbeCaptureList({super.key, required this.captures, required this.vocab, this.controller});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    return ListView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text(TokenProbeStrings.title, style: _text(c, size: 18, weight: FontWeight.w700)),
        const SizedBox(height: 6),
        _Legend(color: c.pink, text: TokenProbeStrings.rawLegend),
        _Legend(color: c.lilac, text: TokenProbeStrings.sampledLegend),
        const SizedBox(height: 4),
        Text(TokenProbeStrings.tapHint, style: _text(c, size: 12, color: c.muted)),
        const SizedBox(height: 12),
        if (captures.isEmpty) Text(TokenProbeStrings.nothing, style: _text(c, color: c.muted)),
        for (int i = 0; i < captures.length; i++)
          _CaptureCard(
            record: captures[i].$1,
            capture: captures[i].$2,
            vocab: vocab,
            label: captures.length > 1 ? "Capture ${i + 1} of ${captures.length}" : null,
          ),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String text;

  const _Legend({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Swatch(color: color, top: 3),
          Expanded(
            child: Text(text, style: _text(c, size: 12, color: c.muted)),
          ),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  final Color color;
  final double top;

  const _Swatch({required this.color, this.top = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      margin: EdgeInsets.only(top: top, right: 8),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
    );
  }
}

class _CaptureCard extends StatelessWidget {
  final TokenProbeRecord record;
  final TokenProbeCapture capture;
  final RwkvVocab? vocab;
  final String? label;

  const _CaptureCard({required this.record, required this.capture, required this.vocab, required this.label});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors colors = TokenProbeColors.of(context);
    final TokenProbeCapture c = capture;
    final String settings = [
      "temperature ${c.temperature.toStringAsFixed(2)}",
      "top-k ${c.samplerTopK <= 0 ? "off" : c.samplerTopK}",
      "top-p ${c.topP.toStringAsFixed(2)}",
      c.penaltiesActive
          ? "penalties on (presence ${c.presencePenalty.toStringAsFixed(2)}, frequency ${c.frequencyPenalty.toStringAsFixed(2)}, decay ${c.penaltyDecay.toStringAsFixed(3)})"
          : "penalties off",
    ].join(" · ");
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) Text(label!, style: _text(colors, weight: FontWeight.w700)),
          Text(
            "${c.steps.length} sampled tokens · ${c.inputIds.length} input tokens (${c.cachedPrefixTokens} from the state cache) · ${c.status.wire}"
            "${c.truncated ? " · truncated" : ""}",
            style: _text(colors, size: 12, color: colors.muted),
          ),
          const SizedBox(height: 2),
          Text(settings, style: _text(colors, size: 12, color: colors.muted)),
          if (record.meta["response_text_match"] == false)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(TokenProbeStrings.textMismatch, style: _text(colors, size: 12, color: colors.warn)),
            ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 3,
            runSpacing: 4,
            children: [
              for (int i = 0; i < c.steps.length; i++)
                _TokenChip(
                  step: c.steps[i],
                  label: probeTokenLabel(vocab, c.steps[i].token),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    useSafeArea: true,
                    isScrollControlled: true,
                    backgroundColor: colors.sheet,
                    builder: (BuildContext _) => TokenDetailSheet(capture: c, index: i, vocab: vocab),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TokenChip extends StatelessWidget {
  final TokenProbeStep step;
  final String label;
  final VoidCallback onTap;

  const _TokenChip({required this.step, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final double p = step.sampledProb.isNaN ? 0 : step.sampledProb;
    // More lilac = the sampler was more certain of this token.
    final Color fill = Color.lerp(c.pinkSoft, c.lilacSoft, p)!;
    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: step.emitted ? fill : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: step.emitted ? c.line : c.pink),
        ),
        child: Text(
          step.emitted ? label : "$label (${TokenProbeStrings.notInReply})",
          style: _text(c, size: 13, color: step.emitted ? c.ink : c.muted),
        ),
      ),
    );
  }
}

/// One generated token: rank, raw and sampled probability, entropy, and the
/// top alternatives of both distributions.
class TokenDetailSheet extends StatelessWidget {
  final TokenProbeCapture capture;
  final int index;
  final RwkvVocab? vocab;

  const TokenDetailSheet({super.key, required this.capture, required this.index, required this.vocab});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final TokenProbeStep s = capture.steps[index];
    final List<(String, String)> flags = TokenProbeFlagText.of(s.flags);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .75,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Text("Token ${index + 1} of ${capture.steps.length}", style: _text(c, size: 12, color: c.muted)),
            const SizedBox(height: 2),
            Text("“${probeTokenLabel(vocab, s.token)}”  ·  id ${s.token}", style: _text(c, size: 18, weight: FontWeight.w700)),
            if (flags.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [
                  for (final (String name, String meaning) in flags)
                    Tooltip(
                      message: meaning,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: c.lilacSoft, borderRadius: BorderRadius.circular(8)),
                        child: Text(name, style: _text(c, size: 11), maxLines: 1, softWrap: false),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              for (final (String name, String meaning) in flags)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "$name: ",
                          style: _text(c, size: 11, weight: FontWeight.w700, color: c.muted),
                        ),
                        TextSpan(text: meaning),
                      ],
                    ),
                    style: _text(c, size: 11, color: c.muted),
                  ),
                ),
            ],
            const SizedBox(height: 12),
            if (!s.observed)
              Text(TokenProbeStrings.devicePath, style: _text(c, color: c.muted))
            else ...[
              _StatsTable(step: s),
              const SizedBox(height: 4),
              Text(TokenProbeStrings.statsNote, style: _text(c, size: 11, color: c.muted)),
              const SizedBox(height: 16),
              _AlternativesTable(
                title: TokenProbeStrings.rawTitle,
                subtitle: TokenProbeStrings.rawAlternatives,
                color: c.pink,
                bar: c.pinkBar,
                soft: c.pinkSoft,
                ids: s.rawIds,
                probs: s.rawProbs,
                selected: s.token,
                vocab: vocab,
              ),
              const SizedBox(height: 16),
              _AlternativesTable(
                title: TokenProbeStrings.sampledTitle,
                subtitle: TokenProbeStrings.sampledAlternatives,
                color: c.lilac,
                bar: c.lilacBar,
                soft: c.lilacSoft,
                ids: s.postIds,
                probs: s.postProbs,
                selected: s.token,
                vocab: vocab,
                footer: s.nucleusSize > capture.topK ? "${s.nucleusSize - capture.topK} more kept tokens not shown" : null,
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Raw model and Sampled side by side in one table: short labels on the left,
/// one value per column, every cell a single line that shrinks instead of wrapping.
class _StatsTable extends StatelessWidget {
  final TokenProbeStep step;

  const _StatsTable({required this.step});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final TokenProbeStep s = step;
    final List<(String, String, String)> rows = [
      ("prob", formatProb(s.rawProb), formatProb(s.sampledProb)),
      ("rank", s.rawRank < 0 ? "—" : "#${s.rawRank}", s.postRank < 0 ? "outside" : "#${s.postRank}"),
      ("entropy", _formatNats(s.rawEntropy), _formatNats(s.postEntropy)),
      ("logit", _formatLogit(s.rawLogit), _formatLogit(s.postLogit)),
      ("kept", "all", "${s.nucleusSize}"),
    ];
    final TextStyle label = _text(c, size: 12, color: c.muted);
    final TextStyle value = _text(c, size: 12, weight: FontWeight.w700);
    Widget cell(Widget child, {Color? color}) => Container(
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: child,
    );
    Widget header(String title, Color accent, Color soft) => Container(
      decoration: BoxDecoration(
        color: soft,
        border: Border(top: BorderSide(color: accent, width: 3)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          _Swatch(color: accent),
          Expanded(
            child: _OneLine(title, style: _text(c, weight: FontWeight.w700)),
          ),
        ],
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: c.card,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Table(
          columnWidths: const {0: FlexColumnWidth(.8), 1: FlexColumnWidth(1), 2: FlexColumnWidth(1)},
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              children: [
                const SizedBox.shrink(),
                header(TokenProbeStrings.rawTitle, c.pink, c.pinkSoft),
                header(TokenProbeStrings.sampledTitle, c.lilac, c.lilacSoft),
              ],
            ),
            for (final (String k, String raw, String sampled) in rows)
              TableRow(
                children: [
                  cell(_OneLine(k, style: label)),
                  cell(
                    _OneLine(raw, style: value, alignment: AlignmentDirectional.centerEnd),
                    color: c.pinkSoft.withValues(alpha: .45),
                  ),
                  cell(
                    _OneLine(sampled, style: value, alignment: AlignmentDirectional.centerEnd),
                    color: c.lilacSoft.withValues(alpha: .45),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _AlternativesTable extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final Color bar;
  final Color soft;
  final List<int> ids;
  final List<double> probs;
  final int selected;
  final RwkvVocab? vocab;
  final String? footer;

  const _AlternativesTable({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.bar,
    required this.soft,
    required this.ids,
    required this.probs,
    required this.selected,
    required this.vocab,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final List<int> rows = [
      for (int i = 0; i < ids.length; i++)
        if (ids[i] >= 0) i,
    ];
    final double top = rows.isEmpty ? 1 : math.max(probs[rows.first], 1e-9);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            _Swatch(color: color),
            Expanded(
              child: _OneLine(title, style: _text(c, weight: FontWeight.w700)),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 18, top: 2),
          child: Text(subtitle, style: _text(c, size: 11, color: c.muted)),
        ),
        const SizedBox(height: 6),
        for (final int i in rows)
          Container(
            margin: const EdgeInsets.only(bottom: 2),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: ids[i] == selected ? soft : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: ids[i] == selected ? Border.all(color: color) : null,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  child: _OneLine("${i + 1}", style: _text(c, size: 12, color: c.muted)),
                ),
                Expanded(
                  flex: 5,
                  child: Text(
                    probeTokenLabel(vocab, ids[i]),
                    style: _text(c, size: 13, weight: ids[i] == selected ? FontWeight.w700 : FontWeight.w400),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 52,
                  child: _OneLine("${ids[i]}", style: _text(c, size: 11, color: c.muted)),
                ),
                Expanded(
                  flex: 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (probs[i] / top).clamp(0.0, 1.0),
                      minHeight: 6,
                      color: bar,
                      backgroundColor: soft,
                    ),
                  ),
                ),
                SizedBox(
                  width: 58,
                  child: _OneLine(formatProb(probs[i]), style: _text(c, size: 12), alignment: AlignmentDirectional.centerEnd),
                ),
              ],
            ),
          ),
        if (rows.isEmpty) Text("—", style: _text(c, color: c.muted)),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(footer!, style: _text(c, size: 11, color: c.muted)),
          ),
      ],
    );
  }
}
