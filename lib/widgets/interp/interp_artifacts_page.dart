// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/interp/giart_compat.dart';
import 'package:zone/func/interp/interp_library.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/interp/interp_ui.dart';
import 'package:zone/widgets/session/token_probe_sheet.dart';

/// Interp artifacts screen, opened from the Session export sheet.
class InterpArtifactsPage extends ConsumerWidget {
  const InterpArtifactsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final List<InterpArtifact> artifacts = ref.watch(P.interp.artifacts);
    final Set<String> optIn = ref.watch(P.interp.transferredOptIn);
    final bool capture = ref.watch(P.interp.captureEnabled);
    final int layer = ref.watch(P.interp.captureLayer);
    final bool importing = ref.watch(P.interp.importing);
    final InterpModelState state = ref.watch(P.interp.modelState);
    final String? fileName = ref.watch(P.interp.modelFileName);
    ref.watch(P.interp.modelIdentity);
    return Scaffold(
      backgroundColor: c.sheet,
      appBar: AppBar(
        backgroundColor: c.sheet,
        foregroundColor: c.ink,
        title: InterpOneLine(InterpStrings.title, style: interpText(c, size: 18, weight: FontWeight.w700)),
      ),
      body: InterpArtifactsView(
        artifacts: artifacts,
        verdictOf: P.interp.verdictForLoadedModel,
        optIn: optIn,
        captureOn: capture,
        captureLayer: layer,
        importing: importing,
        modelLine: modelStateLine(state, fileName),
        onCapture: (bool v) => P.interp.setCaptureEnabled(v),
        onImport: () => P.interp.pickAndImport(),
        onOptIn: (InterpArtifact a, bool v) => P.interp.setTransferredOptIn(a.sha256, v),
        onDelete: (InterpArtifact a) => P.interp.deleteArtifact(a),
      ),
    );
  }
}

String modelStateLine(InterpModelState state, String? fileName) => switch (state) {
  InterpModelState.none => InterpStrings.noModel,
  InterpModelState.notGguf => InterpStrings.notGguf,
  InterpModelState.hashing => "${fileName ?? ""} · ${InterpStrings.hashing}",
  InterpModelState.failed => "${fileName ?? ""} · ${InterpStrings.fingerprintFailed}",
  InterpModelState.ready => fileName ?? "",
};

/// The body of [InterpArtifactsPage], without the store.
class InterpArtifactsView extends StatelessWidget {
  final List<InterpArtifact> artifacts;
  final GiartVerdict Function(InterpArtifact) verdictOf;
  final Set<String> optIn;
  final bool captureOn;
  final int captureLayer;
  final bool importing;
  final String modelLine;
  final ValueChanged<bool> onCapture;
  final VoidCallback onImport;
  final void Function(InterpArtifact, bool) onOptIn;
  final void Function(InterpArtifact) onDelete;

  const InterpArtifactsView({
    super.key,
    required this.artifacts,
    required this.verdictOf,
    required this.optIn,
    required this.captureOn,
    required this.captureLayer,
    required this.importing,
    required this.modelLine,
    required this.onCapture,
    required this.onImport,
    required this.onOptIn,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: c.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InterpOneLine(InterpStrings.capture, style: interpText(c, size: 14, weight: FontWeight.w700)),
                  ),
                  Switch(value: captureOn, onChanged: onCapture),
                ],
              ),
              Text(InterpStrings.captureHint, style: interpText(c, size: 12, color: c.muted)),
              if (captureOn && captureLayer >= 0) ...[
                const SizedBox(height: 4),
                InterpOneLine(
                  InterpStrings.heading(captureLayer),
                  style: interpText(c, size: 12, color: c.lilacBar, weight: FontWeight.w700),
                ),
              ],
              const SizedBox(height: 10),
              InterpOneLine(InterpStrings.loadedModel, style: interpText(c, size: 11, color: c.muted)),
              InterpOneLine(modelLine.isEmpty ? InterpStrings.noModel : modelLine, style: interpText(c, size: 13)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 44,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: c.lilacBar, foregroundColor: c.card),
            onPressed: importing ? null : onImport,
            icon: const Icon(Icons.file_open_outlined, size: 18),
            label: InterpOneLine(
              importing ? InterpStrings.importing : InterpStrings.import,
              style: interpText(c, size: 14, color: c.card, weight: FontWeight.w700),
              alignment: Alignment.center,
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (artifacts.isEmpty) Text(InterpStrings.empty, style: interpText(c, color: c.muted)),
        for (final InterpArtifact a in artifacts)
          _ArtifactCard(
            artifact: a,
            verdict: verdictOf(a),
            optedIn: optIn.contains(a.sha256),
            onOptIn: (bool v) => onOptIn(a, v),
            onDelete: () => _confirmDelete(context, a),
          ),
      ],
    );
  }

  Future<void> _confirmDelete(BuildContext context, InterpArtifact a) async {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        backgroundColor: c.card,
        title: Text(InterpStrings.deleteTitle, style: interpText(c, size: 16, weight: FontWeight.w700)),
        content: Text("${a.fileName}\n\n${InterpStrings.deleteBody}", style: interpText(c)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(InterpStrings.cancel, style: interpText(c)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              InterpStrings.delete,
              style: interpText(c, color: c.warn, weight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    if (ok == true) onDelete(a);
  }
}

class _ArtifactCard extends StatelessWidget {
  final InterpArtifact artifact;
  final GiartVerdict verdict;
  final bool optedIn;
  final ValueChanged<bool> onOptIn;
  final VoidCallback onDelete;

  const _ArtifactCard({
    required this.artifact,
    required this.verdict,
    required this.optedIn,
    required this.onOptIn,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final TokenProbeColors c = TokenProbeColors.of(context);
    final InterpArtifact a = artifact;
    final (String label, Color fill, Color border, Color ink) = switch (verdict.match) {
      GiartMatch.exact => (InterpStrings.exact, c.lilacSoft, c.lilac, c.ink),
      GiartMatch.transferable => (InterpStrings.transferred, c.pinkSoft, c.pink, c.ink),
      GiartMatch.refused => (InterpStrings.refused, c.card, c.warn, c.warn),
    };
    final double? fvu = a.info.heldoutFvu;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: InterpOneLine(InterpStrings.heading(a.info.siteLayer), style: interpText(c, size: 14, weight: FontWeight.w700)),
              ),
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 110),
                child: InterpBadge(text: label, fill: fill, border: border, ink: ink),
              ),
            ],
          ),
          const SizedBox(height: 2),
          InterpOneLine(a.fileName, style: interpText(c, size: 12, color: c.muted)),
          InterpOneLine(
            "${a.info.nLatents} features · TopK k=${a.info.k} · d=${a.info.dModel}",
            style: interpText(c, size: 12, color: c.muted),
          ),
          InterpOneLine(
            "fit FVU ${formatFvu(fvu)} · ${a.examplesPath != null ? InterpStrings.examplesAttached : InterpStrings.noExamples}",
            style: interpText(c, size: 12, color: c.muted),
          ),
          if (a.info.model.label.isNotEmpty) InterpOneLine("fit on ${a.info.model.label}", style: interpText(c, size: 12, color: c.muted)),
          const SizedBox(height: 6),
          Text(
            verdict.message,
            style: interpText(c, size: 12, color: verdict.match == GiartMatch.refused ? c.warn : c.ink),
          ),
          if (verdict.match == GiartMatch.transferable) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: InterpOneLine(InterpStrings.allowTransferred, style: interpText(c, size: 13, weight: FontWeight.w700)),
                ),
                Switch(value: optedIn, onChanged: onOptIn),
              ],
            ),
            Text(InterpStrings.allowTransferredHint, style: interpText(c, size: 11, color: c.muted)),
          ],
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: onDelete,
              icon: Icon(Icons.delete_outline_rounded, size: 18, color: c.warn),
              label: InterpOneLine(InterpStrings.delete, style: interpText(c, size: 13, color: c.warn)),
            ),
          ),
        ],
      ),
    );
  }
}
