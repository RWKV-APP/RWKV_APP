// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/journal/journal_service.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/journal/journal_sheets.dart';

/// Training Journal: saved exchanges, rewarded replies, corrections and
/// preference pairs. Nothing is included unless it was added on purpose.
class PageJournal extends ConsumerWidget {
  const PageJournal({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final appTheme = ref.watch(P.app.theme);
    final examples = ref.watch(P.journal.examples);
    final paddingBottom = ref.watch(P.app.paddingBottom);
    return Scaffold(
      backgroundColor: appTheme.settingBg,
      appBar: AppBar(
        title: Text(s.journal_training_journal),
        actions: [
          IconButton(
            tooltip: s.journal_export,
            icon: const Icon(Icons.ios_share_rounded),
            onPressed: () => P.journal.showExportSheet(context),
          ),
        ],
      ),
      body: examples.isEmpty
          ? Center(
              child: Padding(
                padding: const .all(32),
                child: Text(s.journal_empty, textAlign: .center, style: theme.textTheme.bodyMedium),
              ),
            )
          : ListView.builder(
              padding: .only(left: 12, right: 12, top: 8, bottom: paddingBottom + 24),
              itemCount: examples.length,
              itemBuilder: (BuildContext _, int index) => _JournalCard(example: examples[index]),
            ),
    );
  }
}

class _JournalCard extends ConsumerWidget {
  final JournalExample example;

  const _JournalCard({required this.example});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final appTheme = ref.watch(P.app.theme);
    final style = ref.watch(P.preference.appStyle);
    final e = example;
    final annotations = ref.watch(P.journal.allRewards.select((Map<int, List<RewardAnnotation>> m) => m[e.targetMessageId]));
    final value = JournalService.effectiveRewardValue(e, annotations ?? const <RewardAnnotation>[]);
    final corners = BorderRadius.circular(style.radius);
    final muted = theme.colorScheme.onSurface.withValues(alpha: .6);
    final date = DateTime.fromMillisecondsSinceEpoch(e.createdAtMs);
    final dateText =
        "${date.year}-${date.month.toString().padLeft(2, "0")}-${date.day.toString().padLeft(2, "0")} ${date.hour.toString().padLeft(2, "0")}:${date.minute.toString().padLeft(2, "0")}";
    final hasCorrection = (e.correctedResponse ?? "").trim().isNotEmpty;
    final response = e.type == JournalExampleType.preference ? (e.chosen ?? e.snapshot.originalResponse) : e.targetResponse;

    return Padding(
      padding: const .only(bottom: 10),
      child: Opacity(
        opacity: e.included ? 1 : .6,
        child: DecoratedBox(
          decoration: style.box(appTheme, corners, fill: appTheme.settingItem),
          child: Material(
            type: .transparency,
            child: InkWell(
              borderRadius: corners,
              onTap: () => P.journal.openEditor(context, e),
              child: Padding(
                padding: const .only(left: 14, right: 6, top: 10, bottom: 12),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const .symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: .14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(journalTypeLabel(s, e.type), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary)),
                        ),
                        if (value != null) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.star_rounded, size: 16, color: theme.colorScheme.primary),
                          const SizedBox(width: 2),
                          Text(value.toString(), style: theme.textTheme.labelSmall),
                        ],
                        if (hasCorrection) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.edit_note_rounded, size: 16, color: muted),
                          const SizedBox(width: 2),
                          Text(s.journal_corrected, style: theme.textTheme.labelSmall?.copyWith(color: muted)),
                        ],
                        if (e.snapshot.space == ChatSpace.learning) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.school_rounded, size: 16, color: muted),
                        ],
                        const Spacer(),
                        Text(e.included ? s.journal_included : s.journal_excluded, style: theme.textTheme.labelSmall?.copyWith(color: muted)),
                        Switch(
                          value: e.included,
                          onChanged: (bool v) => P.journal.setIncluded(e, v),
                        ),
                      ],
                    ),
                    JournalContextView(snapshot: e.snapshot, maxTurns: 1),
                    Text(
                      "Logi: $response",
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(dateText, style: theme.textTheme.labelSmall?.copyWith(color: muted)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
