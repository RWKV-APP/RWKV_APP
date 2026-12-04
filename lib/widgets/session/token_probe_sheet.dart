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
  static const String rawLegend = "Raw model: softmax of the model's logits, before penalties, masks and sampling.";
  static const String sampledLegend =
      "Sampling-adjusted: the distribution the sampler drew from, after penalties, masks, temperature, top-k and top-p.";
  static const String rawColumn = "Raw model · before penalties & sampling";
  static const String sampledColumn = "Sampling-adjusted · penalties, masks, temperature, top-k, top-p";
  static const String nothing = "No capture is stored for this reply.";
  static const String notInReply = "not in reply";
  static const String devicePath = "Chosen on a device sampler: the CPU never saw these logits, so nothing was measured for this token.";
}

/// Pink / lilac palette for the inspector.
abstract final class TokenProbePalette {
  static const Color sheet = Color(0xFFFCF6FB);
  static const Color card = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF4A2B4F);
  static const Color muted = Color(0xFF8E7593);
  static const Color pink = Color(0xFFE58BB8);
  static const Color pinkSoft = Color(0xFFFBE3EF);
  static const Color lilac = Color(0xFFA98BDB);
  static const Color lilacSoft = Color(0xFFEDE5FA);
  static const Color line = Color(0xFFEAD9EC);
}

const String _font = "Comfortaa";

TextStyle _text({double size = 13, Color color = TokenProbePalette.ink, FontWeight weight = FontWeight.w400}) =>
    TextStyle(fontFamily: _font, fontSize: size, color: color, fontWeight: weight, height: 1.3);

String formatProb(double p) => formatProbability(p);

String _formatNats(double h) => h.isNaN ? "—" : "${h.toStringAsFixed(3)} nats";

String _formatLogit(double v) => v.isNaN ? "—" : v.toStringAsFixed(3);

/// Small pill under a reply that has a stored capture.
class MessageTokenProbeChip extends ConsumerWidget {
  final model.Message msg;

  const MessageTokenProbeChip({super.key, required this.msg});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool has = ref.watch(P.session.probeMessages.select((Set<int> ids) => ids.contains(msg.id)));
    if (!has) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 2, left: 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => P.session.showTokenProbeSheet(context, msg),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: TokenProbePalette.lilacSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: TokenProbePalette.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.bar_chart_rounded, size: 14, color: TokenProbePalette.lilac),
              const SizedBox(width: 4),
              Text(TokenProbeStrings.chip, style: _text(size: 11, color: TokenProbePalette.ink)),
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
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .7,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return FutureBuilder<(List<TokenProbeRecord>, RwkvVocab?)>(
          future: _data,
          builder: (BuildContext context, AsyncSnapshot<(List<TokenProbeRecord>, RwkvVocab?)> snap) {
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator(color: TokenProbePalette.lilac));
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
            return ListView(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                Text(TokenProbeStrings.title, style: _text(size: 18, weight: FontWeight.w700)),
                const SizedBox(height: 6),
                _Legend(color: TokenProbePalette.pink, text: TokenProbeStrings.rawLegend),
                _Legend(color: TokenProbePalette.lilac, text: TokenProbeStrings.sampledLegend),
                const SizedBox(height: 4),
                Text(TokenProbeStrings.tapHint, style: _text(size: 12, color: TokenProbePalette.muted)),
                const SizedBox(height: 12),
                if (captures.isEmpty) Text(TokenProbeStrings.nothing, style: _text(color: TokenProbePalette.muted)),
                for (int i = 0; i < captures.length; i++)
                  _CaptureCard(
                    record: captures[i].$1,
                    capture: captures[i].$2,
                    vocab: vocab,
                    label: captures.length > 1 ? "Capture ${i + 1} of ${captures.length}" : null,
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String text;

  const _Legend({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 3, right: 8),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
          ),
          Expanded(
            child: Text(text, style: _text(size: 12, color: TokenProbePalette.muted)),
          ),
        ],
      ),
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
        color: TokenProbePalette.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: TokenProbePalette.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) Text(label!, style: _text(weight: FontWeight.w700)),
          Text(
            "${c.steps.length} sampled tokens · ${c.inputIds.length} input tokens (${c.cachedPrefixTokens} from the state cache) · ${c.status.wire}"
            "${c.truncated ? " · truncated" : ""}",
            style: _text(size: 12, color: TokenProbePalette.muted),
          ),
          const SizedBox(height: 2),
          Text(settings, style: _text(size: 12, color: TokenProbePalette.muted)),
          if (record.meta["response_text_match"] == false)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                "The decoded tokens differ from the stored reply text (it may have been edited).",
                style: _text(size: 12, color: TokenProbePalette.pink),
              ),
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
                    backgroundColor: TokenProbePalette.sheet,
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
    final double p = step.sampledProb.isNaN ? 0 : step.sampledProb;
    // Darker lilac = the sampler was more certain of this token.
    final Color fill = Color.lerp(TokenProbePalette.pinkSoft, TokenProbePalette.lilacSoft, p)!;
    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: step.emitted ? fill : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: step.emitted ? TokenProbePalette.line : TokenProbePalette.pink),
        ),
        child: Text(
          step.emitted ? label : "$label (${TokenProbeStrings.notInReply})",
          style: _text(size: 13, color: step.emitted ? TokenProbePalette.ink : TokenProbePalette.muted),
        ),
      ),
    );
  }
}

/// One generated token: rank, raw and sampled probability, entropy, and the
/// top alternatives of both distributions side by side.
class TokenDetailSheet extends StatelessWidget {
  final TokenProbeCapture capture;
  final int index;
  final RwkvVocab? vocab;

  const TokenDetailSheet({super.key, required this.capture, required this.index, required this.vocab});

  @override
  Widget build(BuildContext context) {
    final TokenProbeStep s = capture.steps[index];
    final List<String> flags = ProbeStepFlag.names(s.flags);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .75,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Text("Token ${index + 1} of ${capture.steps.length}", style: _text(size: 12, color: TokenProbePalette.muted)),
            const SizedBox(height: 2),
            Text("“${probeTokenLabel(vocab, s.token)}”  ·  id ${s.token}", style: _text(size: 18, weight: FontWeight.w700)),
            if (flags.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [
                  for (final String f in flags)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: TokenProbePalette.lilacSoft, borderRadius: BorderRadius.circular(8)),
                      child: Text(f.replaceAll("_", " "), style: _text(size: 11)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            if (!s.observed)
              Text(TokenProbeStrings.devicePath, style: _text(color: TokenProbePalette.muted))
            else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _StatBox(
                      color: TokenProbePalette.pink,
                      soft: TokenProbePalette.pinkSoft,
                      title: "Raw model",
                      rows: [
                        ("probability", formatProb(s.rawProb)),
                        ("rank", s.rawRank < 0 ? "—" : "#${s.rawRank}"),
                        ("entropy", _formatNats(s.rawEntropy)),
                        ("logit", _formatLogit(s.rawLogit)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatBox(
                      color: TokenProbePalette.lilac,
                      soft: TokenProbePalette.lilacSoft,
                      title: "Sampling-adjusted",
                      rows: [
                        ("probability", formatProb(s.sampledProb)),
                        ("rank", s.postRank < 0 ? "outside" : "#${s.postRank}"),
                        ("entropy", _formatNats(s.postEntropy)),
                        ("logit seen", _formatLogit(s.postLogit)),
                        ("tokens kept", "${s.nucleusSize}"),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _AlternativesTable(
                title: TokenProbeStrings.rawColumn,
                color: TokenProbePalette.pink,
                soft: TokenProbePalette.pinkSoft,
                ids: s.rawIds,
                probs: s.rawProbs,
                selected: s.token,
                vocab: vocab,
              ),
              const SizedBox(height: 16),
              _AlternativesTable(
                title: TokenProbeStrings.sampledColumn,
                color: TokenProbePalette.lilac,
                soft: TokenProbePalette.lilacSoft,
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

class _StatBox extends StatelessWidget {
  final Color color;
  final Color soft;
  final String title;
  final List<(String, String)> rows;

  const _StatBox({required this.color, required this.soft, required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: _text(weight: FontWeight.w700)),
          const SizedBox(height: 6),
          for (final (String k, String v) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Row(
                children: [
                  Expanded(
                    child: Text(k, style: _text(size: 12, color: TokenProbePalette.muted)),
                  ),
                  Text(v, style: _text(size: 12, weight: FontWeight.w700)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AlternativesTable extends StatelessWidget {
  final String title;
  final Color color;
  final Color soft;
  final List<int> ids;
  final List<double> probs;
  final int selected;
  final RwkvVocab? vocab;
  final String? footer;

  const _AlternativesTable({
    required this.title,
    required this.color,
    required this.soft,
    required this.ids,
    required this.probs,
    required this.selected,
    required this.vocab,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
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
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
            ),
            Expanded(
              child: Text(title, style: _text(weight: FontWeight.w700)),
            ),
          ],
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
                  width: 26,
                  child: Text("${i + 1}", style: _text(size: 12, color: TokenProbePalette.muted)),
                ),
                Expanded(
                  flex: 5,
                  child: Text(
                    probeTokenLabel(vocab, ids[i]),
                    style: _text(size: 13, weight: ids[i] == selected ? FontWeight.w700 : FontWeight.w400),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 56,
                  child: Text("${ids[i]}", style: _text(size: 11, color: TokenProbePalette.muted)),
                ),
                Expanded(
                  flex: 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (probs[i] / top).clamp(0.0, 1.0),
                      minHeight: 6,
                      color: color,
                      backgroundColor: soft,
                    ),
                  ),
                ),
                SizedBox(
                  width: 58,
                  child: Text(formatProb(probs[i]), textAlign: TextAlign.right, style: _text(size: 12)),
                ),
              ],
            ),
          ),
        if (rows.isEmpty) Text("—", style: _text(color: TokenProbePalette.muted)),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(footer!, style: _text(size: 11, color: TokenProbePalette.muted)),
          ),
      ],
    );
  }
}
