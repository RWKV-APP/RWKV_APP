// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/gen/l10n.dart';
import 'package:zone/store/p.dart';

/// Composer star. While it is on, the next message you send rewards Logi's
/// previous reply. The star is never added to the message text.
class RewardStarToggle extends ConsumerWidget {
  const RewardStarToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final armed = ref.watch(P.journal.starArmed);
    final ready = ref.watch(P.journal.ready);
    final editing = ref.watch(P.msg.editingBotMessage);
    if (!ready || editing) return const SizedBox.shrink();
    final color = armed ? theme.colorScheme.primary : theme.colorScheme.onSurface.withValues(alpha: .45);
    return Tooltip(
      message: armed ? s.journal_star_on : s.journal_star_tooltip,
      child: Semantics(
        button: true,
        toggled: armed,
        label: s.journal_star_tooltip,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: P.journal.toggleStar,
          child: Padding(
            padding: const .only(left: 4, right: 2, bottom: 10, top: 10),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: Icon(
                armed ? Icons.star_rounded : Icons.star_border_rounded,
                key: ValueKey<bool>(armed),
                color: color,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
