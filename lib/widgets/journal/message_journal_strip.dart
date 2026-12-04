// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/journal/reward_target.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/model/message.dart' as model;
import 'package:zone/store/p.dart';

/// Small row under a Logi reply: the reward star (tap to toggle) and a
/// bookmark when the reply is saved in the Training Journal. Long-press the
/// reply itself for the full menu.
class MessageJournalStrip extends ConsumerWidget {
  final model.Message msg;

  const MessageJournalStrip({super.key, required this.msg});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final ready = ref.watch(P.journal.ready);
    if (!ready || rewardableMiss(msg) != null) return const SizedBox.shrink();
    final annotations = ref.watch(P.journal.rewards.select((Map<int, List<RewardAnnotation>> m) => m[msg.id]));
    final saved = ref.watch(P.journal.savedTargets.select((Set<int> ids) => ids.contains(msg.id)));
    final rewarded = annotations != null && annotations.isNotEmpty;
    final muted = theme.colorScheme.onSurface.withValues(alpha: .38);
    return Padding(
      padding: const .only(top: 2),
      child: Row(
        mainAxisSize: .min,
        children: [
          Tooltip(
            message: rewarded ? s.journal_remove_reward : s.journal_reward,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => P.journal.onMessageStarTapped(msg),
              child: Padding(
                padding: const .all(4),
                child: Icon(
                  rewarded ? Icons.star_rounded : Icons.star_border_rounded,
                  size: 20,
                  color: rewarded ? theme.colorScheme.primary : muted,
                ),
              ),
            ),
          ),
          if (saved)
            Tooltip(
              message: s.journal_saved,
              child: Padding(
                padding: const .all(4),
                child: Icon(Icons.bookmark_rounded, size: 18, color: theme.colorScheme.primary.withValues(alpha: .8)),
              ),
            ),
        ],
      ),
    );
  }
}
