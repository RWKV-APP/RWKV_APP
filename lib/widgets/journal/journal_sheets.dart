// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/journal/journal_service.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/store/p.dart';

String journalTypeLabel(S s, JournalExampleType type) {
  switch (type) {
    case JournalExampleType.sft:
      return s.journal_type_sft;
    case JournalExampleType.reward:
      return s.journal_type_reward;
    case JournalExampleType.preference:
      return s.journal_type_preference;
  }
}

/// Read-only view of an example's context turns.
class JournalContextView extends StatelessWidget {
  final JournalSnapshot snapshot;
  final int? maxTurns;

  const JournalContextView({super.key, required this.snapshot, this.maxTurns});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final List<JournalContextMessage> turns = snapshot.context;
    final int limit = maxTurns ?? turns.length;
    final List<JournalContextMessage> shown = turns.length > limit ? turns.sublist(turns.length - limit) : turns;
    return Column(
      crossAxisAlignment: .start,
      children: [
        for (final JournalContextMessage m in shown)
          Padding(
            padding: const .only(bottom: 6),
            child: Text(
              "${m.role == "user" ? "User" : "Logi"}: ${m.content}",
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: .75)),
              maxLines: maxTurns == null ? null : 3,
              overflow: maxTurns == null ? null : TextOverflow.ellipsis,
            ),
          ),
      ],
    );
  }
}

/// Bottom sheet to review and edit one journal entry. Edits change only this
/// journal copy, never the chat it came from.
class JournalExampleEditor extends ConsumerStatefulWidget {
  final JournalExample example;

  const JournalExampleEditor({super.key, required this.example});

  @override
  ConsumerState<JournalExampleEditor> createState() => _JournalExampleEditorState();
}

class _JournalExampleEditorState extends ConsumerState<JournalExampleEditor> {
  late final TextEditingController _corrected = TextEditingController(text: widget.example.correctedResponse ?? "");
  late final TextEditingController _value = TextEditingController(text: widget.example.rewardValue?.toString() ?? "");
  late final TextEditingController _reason = TextEditingController(text: widget.example.rewardReason ?? "");
  late final TextEditingController _chosen = TextEditingController(text: widget.example.chosen ?? "");
  late final TextEditingController _rejected = TextEditingController(text: widget.example.rejected ?? "");
  late final TextEditingController _note = TextEditingController(text: widget.example.note ?? "");

  @override
  void dispose() {
    _corrected.dispose();
    _value.dispose();
    _reason.dispose();
    _chosen.dispose();
    _rejected.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final bool ok = await P.journal.saveEdits(
      widget.example,
      corrected: _corrected.text,
      rewardValue: _value.text,
      reason: _reason.text,
      chosen: _chosen.text,
      rejected: _rejected.text,
      note: _note.text,
    );
    if (ok && mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final bool deleted = await P.journal.deleteExample(context, widget.example);
    if (deleted && mounted) Navigator.of(context).pop();
  }

  Future<void> _makePreference() async {
    await P.journal.makePreference(widget.example);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final e = widget.example;
    final annotations = ref.watch(P.journal.allRewards.select((Map<int, List<RewardAnnotation>> m) => m[e.targetMessageId]));
    final effective = JournalService.effectiveRewardValue(e, annotations ?? const <RewardAnnotation>[]);
    final isPreference = e.type == JournalExampleType.preference;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final reconstructible = e.snapshot.provenance["context_reconstructible"] == true;
    final labelStyle = theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary);

    final form = Flexible(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .stretch,
          mainAxisSize: .min,
          children: [
            Row(
              children: [
                Expanded(child: Text(journalTypeLabel(s, e.type), style: theme.textTheme.titleMedium)),
                IconButton(
                  tooltip: s.journal_delete,
                  icon: Icon(Icons.delete_outline_rounded, color: theme.colorScheme.error),
                  onPressed: _delete,
                ),
              ],
            ),
            if (!reconstructible)
              Padding(
                padding: const .only(bottom: 8),
                child: Text(s.journal_not_reconstructible, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
              ),
            Text(s.journal_context, style: labelStyle),
            const SizedBox(height: 6),
            JournalContextView(snapshot: e.snapshot),
            const SizedBox(height: 8),
            Text(s.journal_original_response, style: labelStyle),
            const SizedBox(height: 6),
            SelectableText(e.snapshot.originalResponse, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            if (!isPreference)
              TextField(
                controller: _corrected,
                minLines: 2,
                maxLines: 8,
                decoration: InputDecoration(labelText: s.journal_corrected_response, border: const OutlineInputBorder()),
              ),
            if (isPreference) ...[
              TextField(
                controller: _chosen,
                minLines: 2,
                maxLines: 8,
                decoration: InputDecoration(labelText: s.journal_chosen, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _rejected,
                minLines: 2,
                maxLines: 8,
                decoration: InputDecoration(labelText: s.journal_rejected, border: const OutlineInputBorder()),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _value,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                    decoration: InputDecoration(
                      labelText: s.journal_reward_value,
                      hintText: effective?.toString(),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _reason,
                    decoration: InputDecoration(labelText: s.journal_reason, border: const OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _note,
              decoration: InputDecoration(labelText: s.journal_note, border: const OutlineInputBorder()),
            ),
          ],
        ),
      ),
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: .only(left: 16, right: 16, top: 12, bottom: keyboardInset + 16),
        child: Column(
          crossAxisAlignment: .stretch,
          mainAxisSize: .min,
          children: [
            form,
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: .centerLeft,
                    child: isPreference
                        ? null
                        : TextButton(
                            onPressed: _makePreference,
                            child: Text(s.journal_make_preference),
                          ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(s.journal_cancel),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _save, child: Text(s.journal_save)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Export options: include excluded entries, then share or save the files.
class JournalExportSheet extends ConsumerWidget {
  const JournalExportSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final includeExcluded = ref.watch(P.journal.exportIncludeExcluded);
    final exporting = ref.watch(P.journal.exporting);
    return Padding(
      padding: const .all(16),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        children: [
          Text(s.journal_export, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: Text(s.journal_export_include_excluded, style: theme.textTheme.bodyMedium)),
              Switch(
                value: includeExcluded,
                onChanged: (bool v) => P.journal.exportIncludeExcluded.q = v,
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: exporting ? null : P.journal.exportShare,
            icon: const Icon(Icons.ios_share_rounded),
            label: Text(s.journal_export_share),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: exporting ? null : P.journal.exportToFolder,
            icon: const Icon(Icons.folder_open_rounded),
            label: Text(s.journal_export_save),
          ),
        ],
      ),
    );
  }
}
