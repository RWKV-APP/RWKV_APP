// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/model/demo_type.dart';
import 'package:zone/model/iterum_palette.dart';
import 'package:zone/store/p.dart';

class SendingInteraction extends ConsumerWidget {
  final DemoType preferredDemoType;

  const SendingInteraction({super.key, required this.preferredDemoType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generating = ref.watch(P.rwkvGeneration.generating);
    final localAgentRunning = ref.watch(P.agent.localRunning);
    final hiddenPrefilling = ref.watch(P.rwkvGeneration.hiddenPrefilling);
    // final waitingImagePath = ref.watch(P.see.waitingImagePath);
    final waitingText = ref.watch(P.see.waitingText);

    if (!localAgentRunning && (!generating || (hiddenPrefilling && waitingText == null))) {
      return _Send(preferredDemoType: preferredDemoType);
    }

    return const _Stop();
  }
}

class _Send extends ConsumerWidget {
  final DemoType preferredDemoType;
  const _Send({required this.preferredDemoType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(P.app.theme);
    final sendingButtonColor = appTheme.sendingButtonC;

    final editingBotMessage = ref.watch(P.msg.editingBotMessage);
    final inSee = ref.watch(P.app.pageKey) == .see;
    final imagePath = ref.watch(P.see.imagePath);
    final hasAtLeastOneImage = ref.watch(P.msg.hasAtLeastOneImage);
    final inputHasContent = ref.watch(P.chat.inputHasContent);
    final sendingButtonTouchMinSize = appTheme.sendingButtonTouchMinSize;
    final sendingButtonVisualSize = appTheme.sendingButtonVisualSize;
    final sendingButtonDisabledOpacity = appTheme.sendingButtonDisabledOpacity;
    final hasText = ref.watch(P.chat.inputHasContent);

    final readyForSee = (imagePath != null || hasAtLeastOneImage) && inputHasContent;
    final opacity = inSee
        ? (!hasText ? sendingButtonDisabledOpacity : (readyForSee ? 1.0 : .38))
        : (hasText ? 1.0 : sendingButtonDisabledOpacity);

    final style = ref.watch(P.preference.appStyle);
    final iterum = style.isGlitter ? IterumPalette.forTheme(appTheme) : null;
    final fill = iterum?.chipOn ?? sendingButtonColor;
    final ink = iterum?.chipOnInk ?? Theme.of(context).colorScheme.onPrimary;
    // A plain filled circle with a separate arrow: the old filled-circle glyph
    // showed rim artifacts at some sizes.
    final double diameter = iterum != null ? 44 : sendingButtonVisualSize.width;
    final icon = editingBotMessage ? Icons.edit_outlined : Icons.arrow_upward_rounded;

    return AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(milliseconds: 250),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => P.chat.onSendButtonPressed(preferredDemoType: preferredDemoType),
        child: Container(
          constraints: BoxConstraints(
            minWidth: sendingButtonTouchMinSize.width,
            minHeight: sendingButtonTouchMinSize.height,
          ),
          padding: iterum != null ? const EdgeInsets.all(3) : EdgeInsets.zero,
          alignment: Alignment.center,
          child: Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Icon(icon, color: ink, size: diameter * .55),
          ),
        ),
      ),
    );
  }
}

class _Stop extends ConsumerWidget {
  const _Stop();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(P.app.theme);
    final sendingButtonColor = appTheme.sendingButtonC;
    final sendingButtonTouchMinSize = appTheme.sendingButtonTouchMinSize;

    return GestureDetector(
      onTap: P.chat.onStopButtonPressed,
      child: Container(
        decoration: const BoxDecoration(color: Colors.transparent),
        child: Stack(
          children: [
            SizedBox(
              width: sendingButtonTouchMinSize.width,
              height: sendingButtonTouchMinSize.height,
              child: Center(
                child: Container(
                  decoration: BoxDecoration(color: sendingButtonColor, borderRadius: BorderRadius.circular(2)),
                  width: 12,
                  height: 12,
                ),
              ),
            ),
            SizedBox(
              width: sendingButtonTouchMinSize.width,
              height: sendingButtonTouchMinSize.height,
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: sendingButtonColor.withValues(alpha: .5),
                    strokeWidth: 3,
                    strokeCap: StrokeCap.round,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
