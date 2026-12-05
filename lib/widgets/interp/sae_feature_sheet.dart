// Dart imports:
import 'dart:isolate';
import 'dart:math' as math;

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/interp/gguf_identity.dart';
import 'package:zone/func/interp/giart.dart';
import 'package:zone/func/interp/giart_compat.dart';
import 'package:zone/func/interp/interp_library.dart';
import 'package:zone/func/session/rwkv_vocab.dart';
import 'package:zone/func/session/sae_capture.dart';
import 'package:zone/func/session/token_probe.dart';
import 'package:zone/model/message.dart' as model;
import 'package:zone/store/p.dart';
import 'package:zone/widgets/interp/interp_ui.dart';
import 'package:zone/widgets/session/token_probe_sheet.dart';

/// [driftOnCapture] in a background isolate.
Future<SaeDrift> measureDrift(Sae sae, ResidCapture c) => Isolate.run(() => driftOnCapture(sae, c));

/// An artifact's standing for one capture.
typedef SaeOption = ({InterpArtifact artifact, GiartVerdict verdict, bool usable});

/// Picks the artifact to show: an exact match first, then an opted-in transfer.
SaeOption? pickSaeOption(List<SaeOption> options) {
  for (final SaeOption o in options) {
    if (o.usable && o.verdict.match == GiartMatch.exact) return o;
  }
  for (final SaeOption o in options) {
    if (o.usable) return o;
  }
  return null;
}

/// Small pill under a reply that has a stored residual capture.
class MessageSaeFeatureChip extends ConsumerWidget {
  final model.Message msg;

  const MessageSaeFeatureChip({super.key, required this.msg});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool has = ref.watch(P.interp.residMessages.select((Set<int> ids) => ids.contains(msg.id)));
    if (!has) return const SizedBox.shrink();
    final TokenProbeColors c = TokenProbeColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 2, left: 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => P.interp.showFeatureSheet(context, msg),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: c.pinkSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: c.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.scatter_plot_outlined, size: 14, color: c.pinkBar),
              const SizedBox(width: 4),
              Text(InterpStrings.chip, style: interpText(c, size: 11), maxLines: 1, softWrap: false),
            ],
          ),
        ),
      ),
    );
  }
}

/// Everything the viewer shows for one reply.
final class SaeSheetData {
  final TokenProbeRecord? record;
  final TokenProbeCapture? capture;
  final ResidCapture? resid;
  final List<SaeOption> options;
  final SaeOption? active;
  final Sae? sae;
  final SaeDrift? drift;
  final InterpExamples? examples;
  final RwkvVocab? vocab;

  const SaeSheetData({
    this.record,
    this.capture,
    this.resid,
    this.options = const [],
    this.active,
    this.sae,
    this.drift,
    this.examples,
    this.vocab,
  });

  bool get transferred => active?.verdict.match == GiartMatch.transferable;
}

Future<SaeSheetData> loadSaeSheetData(int messageId) async {
  final List<TokenProbeRecord> records = await P.session.tokenProbesForMessage(messageId);
  final RwkvVocab? vocab = await P.session.loadVocab();
  for (final TokenProbeRecord r in records.reversed) {
    if (r.resid == null) continue;
    final TokenProbeCapture capture;
    final ResidCapture resid;
    try {
      capture = r.capture;
      resid = ResidCapture.parse(r.resid!);
    } on FormatException {
      continue;
    }
    final GgufIdentity? id = identityOfCaptureMeta(r.meta, P.interp.identityCache);
    final Set<String> optIn = P.interp.transferredOptIn.q;
    final List<SaeOption> options = [
      for (final InterpArtifact a in P.interp.artifacts.q)
        () {
          final GiartVerdict v = classifyForCapture(a.info, id, resid);
          return (artifact: a, verdict: v, usable: giartUsable(v, optedIn: optIn.contains(a.sha256)));
        }(),
    ];
    final SaeOption? active = pickSaeOption(options);
    Sae? sae;
    SaeDrift? drift;
    InterpExamples? examples;
    if (active != null) {
      sae = await P.interp.loadSae(active.artifact);
      drift = driftRows(resid).isNotEmpty ? await measureDrift(sae, resid) : null;
      examples = await P.interp.loadExamples(active.artifact);
    }
    return SaeSheetData(
      record: r,
      capture: capture,
      resid: resid,
      options: options,
      active: active,
      sae: sae,
      drift: drift,
      examples: examples,
      vocab: vocab,
    );
  }
  return SaeSheetData(vocab: vocab);
}

class SaeFeatureSheet extends StatefulWidget {
  final int messageId;

  const SaeFeatureSheet({super.key, required this.messageId});

  @override
  State<SaeFeatureSheet> createState() => _SaeFeatureSheetState();
}

class _SaeFeatureSheetState extends State<SaeFeatureSheet> {
  late final Future<SaeSheetData> _data = loadSaeSheetData(widget.messageId);

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .7,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return FutureBuilder<SaeSheetData>(
          future: _data,
          builder: (BuildContext context, AsyncSnapshot<SaeSheetData> snap) {
            if (snap.hasError) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Text("${snap.error}", style: interpText(c, color: c.warn)),
              );
            }
            if (!snap.hasData) return Center(child: CircularProgressIndicator(color: c.lilac));
            return SaeCaptureView(
              data: snap.data!,
              controller: controller,
              onOpenArtifacts: () {
                Navigator.of(context).pop();
                P.interp.showArtifactsScreen(context);
              },
            );
          },
        );
      },
    );
  }
}

/// The reply's tokens, tappable, under the active artifact's heading.
class SaeCaptureView extends StatelessWidget {
  final SaeSheetData data;
  final ScrollController? controller;
  final VoidCallback? onOpenArtifacts;

  const SaeCaptureView({super.key, required this.data, this.controller, this.onOpenArtifacts});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final ResidCapture? resid = data.resid;
    final TokenProbeCapture? capture = data.capture;
    final SaeOption? active = data.active;
    final int? layer = active?.artifact.info.siteLayer ?? resid?.layer;
    return ListView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        InterpOneLine(InterpStrings.heading(layer), style: interpText(c, size: 18, weight: FontWeight.w700)),
        const SizedBox(height: 6),
        if (resid == null || capture == null)
          Text(InterpStrings.nothing, style: interpText(c, color: c.muted))
        else if (active == null) ...[
          Text(InterpStrings.noUsable, style: interpText(c, weight: FontWeight.w700)),
          const SizedBox(height: 6),
          for (final SaeOption o in data.options)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InterpOneLine(o.artifact.fileName, style: interpText(c, size: 12, weight: FontWeight.w700)),
                  Text(
                    o.verdict.match == GiartMatch.transferable
                        ? "${o.verdict.message} (${InterpStrings.allowTransferred}: off)"
                        : o.verdict.message,
                    style: interpText(c, size: 12, color: o.verdict.match == GiartMatch.refused ? c.warn : c.muted),
                  ),
                ],
              ),
            ),
          if (onOpenArtifacts != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: onOpenArtifacts,
                child: InterpOneLine(
                  InterpStrings.openArtifacts,
                  style: interpText(c, color: c.lilacBar, weight: FontWeight.w700),
                ),
              ),
            ),
        ] else ...[
          SaeStandingRow(transferred: data.transferred, drift: data.drift, fitFvu: active.artifact.info.heldoutFvu),
          const SizedBox(height: 4),
          InterpOneLine(active.artifact.fileName, style: interpText(c, size: 12, color: c.muted)),
          Text(
            "${capture.steps.length} reply tokens · ${resid.rows} residual rows${resid.flags != 0 ? " · ${ResidFlag.names(resid.flags).join(", ")}" : ""}",
            style: interpText(c, size: 12, color: c.muted),
          ),
          const SizedBox(height: 4),
          Text(InterpStrings.fvuExplain, style: interpText(c, size: 11, color: c.muted)),
          const SizedBox(height: 8),
          if (!resid.aligned)
            Text(InterpStrings.misaligned, style: interpText(c, color: c.warn))
          else ...[
            Text(InterpStrings.tapHint, style: interpText(c, size: 12, color: c.muted)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 3,
              runSpacing: 4,
              children: [
                for (int i = 0; i < capture.steps.length; i++)
                  _SaeTokenChip(
                    label: probeTokenLabel(data.vocab, capture.steps[i].token),
                    row: resid.rowForStep(capture, i),
                    onTap: (int row) => _openToken(context, i, row),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(InterpStrings.noRowHint, style: interpText(c, size: 11, color: c.muted)),
          ],
        ],
      ],
    );
  }

  void _openToken(BuildContext context, int step, int row) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final Sae sae = data.sae!;
    final SaeEncoding enc = sae.encode(data.resid!.row(row));
    final int token = data.capture!.steps[step].token;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: c.sheet,
      builder: (BuildContext _) => SaeTokenFeaturesSheet(
        tokenLabel: probeTokenLabel(data.vocab, token),
        tokenId: token,
        position: step,
        positions: data.capture!.steps.length,
        layer: data.active!.artifact.info.siteLayer,
        encoding: enc,
        transferred: data.transferred,
        drift: data.drift,
        fitFvu: data.active!.artifact.info.heldoutFvu,
        examples: data.examples,
      ),
    );
  }
}

/// "Exact" or "Transferred", with the FVU measured on this reply.
class SaeStandingRow extends StatelessWidget {
  final bool transferred;
  final SaeDrift? drift;
  final double? fitFvu;

  const SaeStandingRow({super.key, required this.transferred, required this.drift, required this.fitFvu});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final String measured = drift == null ? "FVU —" : "FVU ${formatFvu(drift!.fvu)} on ${drift!.rows} rows";
    return Row(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 120),
          child: InterpBadge(
            text: transferred ? InterpStrings.transferred : InterpStrings.exact,
            fill: transferred ? c.pinkSoft : c.lilacSoft,
            border: transferred ? c.pink : c.lilac,
            ink: c.ink,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: InterpOneLine(
            "$measured · fit ${formatFvu(fitFvu)}",
            style: interpText(c, size: 12, color: c.muted),
          ),
        ),
      ],
    );
  }
}

class _SaeTokenChip extends StatelessWidget {
  final String label;
  final int? row;
  final ValueChanged<int> onTap;

  const _SaeTokenChip({required this.label, required this.row, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final int? r = row;
    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: r == null ? null : () => onTap(r),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: r == null ? Colors.transparent : c.lilacSoft,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: r == null ? c.pink : c.line),
        ),
        child: Text(
          r == null ? "$label (${InterpStrings.noRow})" : label,
          style: interpText(c, size: 13, color: r == null ? c.muted : c.ink),
        ),
      ),
    );
  }
}

/// One token: its active SAE features, strongest first.
class SaeTokenFeaturesSheet extends StatelessWidget {
  final String tokenLabel;
  final int tokenId;
  final int position;
  final int positions;
  final int? layer;
  final SaeEncoding encoding;
  final bool transferred;
  final SaeDrift? drift;
  final double? fitFvu;
  final InterpExamples? examples;

  const SaeTokenFeaturesSheet({
    super.key,
    required this.tokenLabel,
    required this.tokenId,
    required this.position,
    required this.positions,
    required this.layer,
    required this.encoding,
    required this.transferred,
    required this.drift,
    required this.fitFvu,
    required this.examples,
  });

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final List<(int, double)> active = encoding.active;
    final double top = active.isEmpty ? 1 : math.max(active.first.$2, 1e-9);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .75,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            InterpOneLine("Token ${position + 1} of $positions", style: interpText(c, size: 12, color: c.muted)),
            const SizedBox(height: 2),
            Text("“$tokenLabel”  ·  id $tokenId", style: interpText(c, size: 18, weight: FontWeight.w700)),
            const SizedBox(height: 2),
            InterpOneLine(
              InterpStrings.heading(layer),
              style: interpText(c, size: 13, color: c.lilacBar, weight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            SaeStandingRow(transferred: transferred, drift: drift, fitFvu: fitFvu),
            const SizedBox(height: 4),
            InterpOneLine(
              "position FVU ${formatFvu(encoding.relativeError)} · ${active.length} active",
              style: interpText(c, size: 12, weight: FontWeight.w700),
            ),
            Text(InterpStrings.positionFvuExplain, style: interpText(c, size: 11, color: c.muted)),
            const SizedBox(height: 10),
            if (active.isEmpty) Text(InterpStrings.noFeatures, style: interpText(c, color: c.muted)),
            for (int r = 0; r < active.length; r++)
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => showModalBottomSheet<void>(
                  context: context,
                  useSafeArea: true,
                  isScrollControlled: true,
                  backgroundColor: c.sheet,
                  builder: (BuildContext _) => SaeFeatureExamplesSheet(
                    feature: active[r].$1,
                    activation: active[r].$2,
                    layer: layer,
                    examples: examples?.of(active[r].$1),
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  decoration: BoxDecoration(
                    color: r.isEven ? c.lilacSoft.withValues(alpha: .45) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 24,
                        child: InterpOneLine("${r + 1}", style: interpText(c, size: 12, color: c.muted)),
                      ),
                      Expanded(
                        flex: 4,
                        child: InterpOneLine("feature #${active[r].$1}", style: interpText(c, size: 13, weight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        flex: 3,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: (active[r].$2 / top).clamp(0.0, 1.0),
                            minHeight: 6,
                            color: c.lilacBar,
                            backgroundColor: c.lilacSoft,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 56,
                        child: InterpOneLine(
                          formatActivation(active[r].$2),
                          style: interpText(c, size: 12),
                          alignment: AlignmentDirectional.centerEnd,
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, size: 16, color: c.muted),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// One feature: its strongest public-corpus snippets. Never a name.
class SaeFeatureExamplesSheet extends StatelessWidget {
  final int feature;
  final double activation;
  final int? layer;
  final FeatureExamples? examples;

  const SaeFeatureExamplesSheet({super.key, required this.feature, required this.activation, required this.layer, required this.examples});

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final FeatureExamples? ex = examples;
    String clean(String s) => s.replaceAll("\n", " ↵ ");
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .7,
      maxChildSize: .95,
      builder: (BuildContext context, ScrollController controller) {
        return ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            InterpOneLine(InterpStrings.heading(layer), style: interpText(c, size: 12, color: c.muted)),
            const SizedBox(height: 2),
            InterpOneLine("feature #$feature", style: interpText(c, size: 18, weight: FontWeight.w700)),
            InterpOneLine(
              "activation here ${formatActivation(activation)}${ex == null ? "" : " · fires on ${formatProbability(ex.frequency)} of tokens"}",
              style: interpText(c, size: 12, color: c.muted),
            ),
            const SizedBox(height: 6),
            Text(InterpStrings.examplesNote, style: interpText(c, size: 11, color: c.muted)),
            const SizedBox(height: 10),
            if (ex == null || ex.top.isEmpty) Text(InterpStrings.noExamplesForFeature, style: interpText(c, color: c.muted)),
            if (ex != null)
              for (final FeatureExample e in ex.top)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: c.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: c.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InterpOneLine("activation ${formatActivation(e.activation)}", style: interpText(c, size: 11, color: c.muted)),
                      const SizedBox(height: 2),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: clean(e.left)),
                            TextSpan(
                              text: clean(e.token),
                              style: interpText(c, weight: FontWeight.w700).copyWith(backgroundColor: c.pinkSoft),
                            ),
                            TextSpan(text: clean(e.right)),
                          ],
                        ),
                        style: interpText(c),
                      ),
                    ],
                  ),
                ),
          ],
        );
      },
    );
  }
}
