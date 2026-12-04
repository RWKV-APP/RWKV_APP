// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/db/db.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/store/p.dart';

/// Learning: structured lessons and practice in sessions of their own, kept
/// apart from ordinary chats.
class PageLearning extends ConsumerWidget {
  const PageLearning({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final appTheme = ref.watch(P.app.theme);
    final lessons = ref.watch(P.journal.learningConversations);
    final parked = ref.watch(P.journal.parkedLesson);
    final inLearning = ref.watch(P.journal.inLearning);
    final canContinue = parked != null && !inLearning && lessons.any((ConversationData c) => c.createdAtUS == parked);
    final paddingBottom = ref.watch(P.app.paddingBottom);
    return Scaffold(
      backgroundColor: appTheme.settingBg,
      appBar: AppBar(
        title: Text(s.journal_learning),
        actions: [
          IconButton(
            tooltip: s.journal_training_journal,
            icon: const Icon(Icons.menu_book_rounded),
            onPressed: P.journal.openJournal,
          ),
        ],
      ),
      body: ListView(
        padding: .only(left: 16, right: 16, top: 8, bottom: paddingBottom + 24),
        children: [
          Text(s.journal_learning_intro, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: .75))),
          const SizedBox(height: 16),
          if (canContinue) ...[
            FilledButton.icon(
              onPressed: P.journal.continueLesson,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(s.journal_continue_lesson),
            ),
            const SizedBox(height: 8),
          ],
          FilledButton.icon(
            onPressed: P.journal.startLesson,
            icon: const Icon(Icons.add_rounded),
            label: Text(s.journal_new_lesson),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: P.journal.openJournal,
            icon: const Icon(Icons.menu_book_rounded),
            label: Text(s.journal_training_journal),
          ),
          const SizedBox(height: 24),
          Text(s.journal_lessons, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          if (lessons.isEmpty) Text(s.journal_no_lessons, style: theme.textTheme.bodySmall),
          for (final ConversationData c in lessons) _LessonRow(conversation: c),
        ],
      ),
    );
  }
}

class _LessonRow extends ConsumerWidget {
  final ConversationData conversation;

  const _LessonRow({required this.conversation});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final appTheme = ref.watch(P.app.theme);
    final style = ref.watch(P.preference.appStyle);
    final corners = BorderRadius.circular(style.radius);
    final subtitle = conversation.subtitle;
    return Padding(
      padding: const .only(bottom: 8),
      child: DecoratedBox(
        decoration: style.box(appTheme, corners, fill: appTheme.settingItem),
        child: Material(
          type: .transparency,
          child: InkWell(
            borderRadius: corners,
            onTap: () => P.journal.openLesson(conversation),
            child: Padding(
              padding: const .only(left: 14, right: 4, top: 10, bottom: 10),
              child: Row(
                children: [
                  Icon(Icons.school_rounded, color: theme.colorScheme.primary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(conversation.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall),
                        if (subtitle != null && subtitle.isNotEmpty)
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: .6)),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: s.journal_delete_lesson,
                    icon: Icon(Icons.delete_outline_rounded, color: theme.colorScheme.onSurface.withValues(alpha: .5)),
                    onPressed: () => P.journal.deleteLesson(context, conversation),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
