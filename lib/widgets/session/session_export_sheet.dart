// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/model/session.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/interp/interp_ui.dart';
import 'package:zone/widgets/session/token_probe_sheet.dart';

/// Strings for session exports. English only for now (like the journal's
/// additions to the language files).
abstract final class SessionStrings {
  static const String title = "Session export";
  static const String menuEntry = "Session export";
  static const String record = "Record sessions on this device";
  static const String recordHint =
      "Keeps session and model segment IDs, the exact prompts sent, and token traces for new replies. Local only.";
  static const String sessionId = "Session ID";
  static const String noSessionYet = "No session recorded yet";
  static const String share = "Share";
  static const String saveToFolder = "Save to folder";
  static const String currentConversation = "This conversation";
  static const String markdown = "Conversation as Markdown";
  static const String json = "Conversation as JSON";
  static const String debugTrace = "Debug trace (this session only)";
  static const String bundle = "Research bundle (ZIP)";
  static const String bundleHint = "JSON, Markdown, debug trace, evaluated prompts and manifest.json with SHA-256 for each file";
  static const String allSessions = "All sessions (ZIP)";
  static const String allSessionsHint = "Every stored conversation, one folder per session. Separate from the export above.";
  static const String exported = "Exported";
  static const String exportFailed = "Export failed";
  static const String nothingToExport = "This conversation has no stored messages yet";
  static const String waitForGeneration = "Please wait for the reply to finish first";
  static const String copied = "Session ID copied";
  static const String segments = "model segments";
  static const String requests = "recorded requests";
}

class SessionExportSheet extends ConsumerWidget {
  const SessionExportSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final exporting = ref.watch(P.session.exporting);
    final recording = ref.watch(P.session.recordingEnabled);
    final target = ref.watch(P.session.exportTarget);
    final sessionId = ref.watch(P.session.currentSessionId);
    final segments = ref.watch(P.session.currentSegmentCount);
    final requests = ref.watch(P.session.currentRequestCount);
    final probeOn = ref.watch(P.session.tokenProbeEnabled);
    final probeTopK = ref.watch(P.session.tokenProbeTopK);
    final muted = theme.colorScheme.onSurface.withValues(alpha: .65);

    Widget item(IconData icon, String label, SessionExportKind kind, {String? hint}) {
      return ListTile(
        contentPadding: const .symmetric(horizontal: 4),
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(label),
        subtitle: hint == null ? null : Text(hint, style: TextStyle(color: muted, fontSize: 12)),
        enabled: !exporting,
        onTap: () => P.session.exportCurrent(kind),
      );
    }

    return SingleChildScrollView(
      padding: const .fromLTRB(16, 16, 16, 24),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        children: [
          Text(SessionStrings.title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text("$kSessionSchemaName/$kSessionSchemaVersion", style: TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 12),
          InkWell(
            borderRadius: .circular(8),
            onTap: sessionId == null
                ? null
                : () async {
                    await Clipboard.setData(ClipboardData(text: sessionId));
                    Alert.success(SessionStrings.copied);
                  },
            child: Padding(
              padding: const .symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(SessionStrings.sessionId, style: TextStyle(color: muted, fontSize: 12)),
                  const SizedBox(height: 2),
                  Text(sessionId ?? SessionStrings.noSessionYet, style: theme.textTheme.bodyMedium?.copyWith(fontFamily: "monospace")),
                  if (sessionId != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      "$segments ${SessionStrings.segments} · $requests ${SessionStrings.requests}",
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(SessionStrings.record, style: theme.textTheme.bodyMedium),
                    Text(SessionStrings.recordHint, style: TextStyle(color: muted, fontSize: 12)),
                  ],
                ),
              ),
              Switch(value: recording, onChanged: (bool v) => P.session.setRecordingEnabled(v)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(TokenProbeStrings.toggle, style: theme.textTheme.bodyMedium),
                    Text(TokenProbeStrings.toggleHint, style: TextStyle(color: muted, fontSize: 12)),
                  ],
                ),
              ),
              Switch(value: probeOn, onChanged: recording ? (bool v) => P.session.setTokenProbeEnabled(v) : null),
            ],
          ),
          if (probeOn)
            Row(
              children: [
                Expanded(
                  child: Text(TokenProbeStrings.topK, style: TextStyle(color: muted, fontSize: 12)),
                ),
                DropdownButton<int>(
                  value: const [5, 10, 20, 40, 64].contains(probeTopK) ? probeTopK : 20,
                  items: [
                    for (final int k in const [5, 10, 20, 40, 64]) DropdownMenuItem<int>(value: k, child: Text("$k")),
                  ],
                  onChanged: (int? v) {
                    if (v != null) P.session.setTokenProbeTopK(v);
                  },
                ),
              ],
            ),
          ListTile(
            contentPadding: const .symmetric(horizontal: 4),
            leading: Icon(Icons.scatter_plot_outlined, color: theme.colorScheme.primary),
            title: const Text(InterpStrings.menuEntry, maxLines: 1, softWrap: false, overflow: TextOverflow.ellipsis),
            subtitle: Text(InterpStrings.menuHint, style: TextStyle(color: muted, fontSize: 12)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => P.interp.showArtifactsScreen(context),
          ),
          const SizedBox(height: 12),
          SegmentedButton<SessionExportTarget>(
            segments: const [
              ButtonSegment(value: SessionExportTarget.share, icon: Icon(Icons.ios_share_rounded), label: Text(SessionStrings.share)),
              ButtonSegment(
                value: SessionExportTarget.folder,
                icon: Icon(Icons.folder_open_rounded),
                label: Text(SessionStrings.saveToFolder),
              ),
            ],
            selected: {target},
            onSelectionChanged: exporting ? null : (Set<SessionExportTarget> v) => P.session.exportTarget.q = v.first,
          ),
          const SizedBox(height: 12),
          Text(SessionStrings.currentConversation, style: theme.textTheme.labelLarge),
          item(Icons.description_outlined, SessionStrings.markdown, SessionExportKind.markdown),
          item(Icons.data_object_rounded, SessionStrings.json, SessionExportKind.json),
          item(Icons.timeline_rounded, SessionStrings.debugTrace, SessionExportKind.debugTrace),
          item(Icons.archive_outlined, SessionStrings.bundle, SessionExportKind.bundle, hint: SessionStrings.bundleHint),
          const Divider(height: 24),
          item(Icons.inventory_2_outlined, SessionStrings.allSessions, SessionExportKind.allSessions, hint: SessionStrings.allSessionsHint),
          if (exporting) ...[
            const SizedBox(height: 8),
            const LinearProgressIndicator(),
          ],
        ],
      ),
    );
  }
}
