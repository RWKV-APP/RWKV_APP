// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:zone/model/app_theme.dart';
import 'package:zone/model/iterum_palette.dart';

enum InteractionVisualState {
  unavailable,
  idleInteractive,
  available,
  enabled,
}

class InteractionVisualColors {
  const InteractionVisualColors({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;
}

InteractionVisualColors interactionVisualColors({
  required AppTheme appTheme,
  required InteractionVisualState state,
  bool themed = false,
}) {
  if (themed) {
    return InteractionVisualColors(
      background: state == .enabled ? appTheme.userMsgBg : appTheme.settingItem,
      foreground: switch (state) {
        .unavailable => appTheme.qb9,
        .idleInteractive => appTheme.qb6,
        .available => appTheme.qb4,
        .enabled => appTheme.primary,
      },
      border: switch (state) {
        .unavailable => appTheme.qb13,
        .enabled => appTheme.primary,
        _ => appTheme.qb11,
      },
    );
  }
  final qw = appTheme.isLight ? Colors.white : Colors.black;

  final unavailableColors = InteractionVisualColors(
    // background: Color.lerp(appTheme.g1, appTheme.scaffoldBg, .33) ?? appTheme.g1,
    // background: Colors.transparent,
    background: qw,
    foreground: Color.lerp(appTheme.g5, appTheme.scaffoldBg, .33) ?? appTheme.g5,
    border: Color.lerp(appTheme.g2, appTheme.scaffoldBg, .33) ?? appTheme.g2,
  );

  final availableColors = InteractionVisualColors(
    // background: appTheme.qb144,
    // background: Colors.transparent,
    background: qw,
    foreground: appTheme.qb4,
    border: appTheme.qb11,
  );

  return switch (state) {
    .unavailable => unavailableColors,
    .idleInteractive => InteractionVisualColors(
      // background: Color.lerp(unavailableColors.background, availableColors.background, .55) ?? availableColors.background,
      // background: appTheme.isLight ? Colors.white : Colors.black,
      background: qw,
      foreground: Color.lerp(unavailableColors.foreground, availableColors.foreground, .45) ?? availableColors.foreground,
      border: Color.lerp(unavailableColors.border, availableColors.border, .5) ?? availableColors.border,
    ),
    .available => availableColors,
    .enabled => InteractionVisualColors(
      background: appTheme.qb5,
      // background: Colors.transparent,
      foreground: appTheme.g1,
      border: appTheme.qb5,
    ),
  };
}

/// Iterum chips: on chips share the send button's colour, every other state is
/// the soft off style (fainter while the chip can't be used).
InteractionVisualColors iterumInteractionColors({
  required AppTheme appTheme,
  required InteractionVisualState state,
}) {
  final IterumPalette c = IterumPalette.forTheme(appTheme);
  return switch (state) {
    .enabled => InteractionVisualColors(background: c.chipOn, foreground: c.chipOnInk, border: c.chipOn),
    .unavailable => InteractionVisualColors(
      background: c.chipOff.withValues(alpha: .6),
      foreground: c.chipOffInk.withValues(alpha: .55),
      border: Colors.transparent,
    ),
    _ => InteractionVisualColors(background: c.chipOff, foreground: c.chipOffInk, border: Colors.transparent),
  };
}
