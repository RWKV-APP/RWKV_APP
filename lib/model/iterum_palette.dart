// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:zone/model/app_theme.dart';

/// Colours of the Iterum look (the Glitter style), for the light and dark theme.
@immutable
class IterumPalette {
  final bool isLight;

  /// Top, middle and bottom of the soft vertical background gradient.
  final List<Color> background;
  final Color glowLilac;
  final Color glowPink;

  final Color ink;
  final Color muted;
  final Color accent;
  final Color userBubble;

  /// Selected / on chips and the send button share these.
  final Color chipOn;
  final Color chipOnInk;
  final Color chipOff;
  final Color chipOffInk;

  final Color composer;
  final Color composerBorder;

  final Color sheet;
  final Color sheetSelected;
  final Color divider;

  /// Home: wordmark gradient, the Chat card and the outlined cards.
  final List<Color> wordmark;
  final List<Color> chatCard;
  final Color chatCardInk;
  final Color card;
  final Color cardBorder;

  const IterumPalette({
    required this.isLight,
    required this.background,
    required this.glowLilac,
    required this.glowPink,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.userBubble,
    required this.chipOn,
    required this.chipOnInk,
    required this.chipOff,
    required this.chipOffInk,
    required this.composer,
    required this.composerBorder,
    required this.sheet,
    required this.sheetSelected,
    required this.divider,
    required this.wordmark,
    required this.chatCard,
    required this.chatCardInk,
    required this.card,
    required this.cardBorder,
  });

  static const IterumPalette light = IterumPalette(
    isLight: true,
    background: [Color(0xFFFDEBF2), Color(0xFFF6E8F6), Color(0xFFFBE7F0)],
    glowLilac: Color(0x66E5D3FA),
    glowPink: Color(0x55F7C6DC),
    ink: Color(0xFF4A1838),
    muted: Color(0xFF8A5E78),
    accent: Color(0xFFC2668F),
    userBubble: Color(0xFFF2C9DB),
    chipOn: Color(0xFFEFB9D0),
    chipOnInk: Color(0xFF4A1838),
    chipOff: Color(0xFFF4E4EC),
    chipOffInk: Color(0xFF8A5E78),
    composer: Color(0xFFFDF4F8),
    composerBorder: Color(0xFFF0D3E2),
    sheet: Color(0xFFFAEEF5),
    sheetSelected: Color(0xFFF6DCEA),
    divider: Color(0xFFEBCFDE),
    wordmark: [Color(0xFFC2668F), Color(0xFF9B7BD0)],
    chatCard: [Color(0xFFF7C6DC), Color(0xFFE5D3FA)],
    chatCardInk: Color(0xFF4A1838),
    card: Color(0x8CFFFFFF),
    cardBorder: Color(0xFFF0D3E2),
  );

  static const IterumPalette dark = IterumPalette(
    isLight: false,
    background: [Color(0xFF3A1A3B), Color(0xFF2C1530), Color(0xFF52284B)],
    glowLilac: Color(0x335E3A86),
    glowPink: Color(0x2E8A3A6A),
    ink: Color(0xFFF8E7F0),
    muted: Color(0xFFC7A6BC),
    accent: Color(0xFFE89BC0),
    userBubble: Color(0xFF7C3762),
    chipOn: Color(0xFFD27BA3),
    chipOnInk: Color(0xFF2A1028),
    chipOff: Color(0xFF46283F),
    chipOffInk: Color(0xFFC7A6BC),
    composer: Color(0xFF331A33),
    composerBorder: Color(0xFF5A3556),
    sheet: Color(0xFF33213A),
    sheetSelected: Color(0xFF5C2E52),
    divider: Color(0xFF4E3550),
    wordmark: [Color(0xFFF2A7CF), Color(0xFFC3AEF5)],
    chatCard: [Color(0xFF7C3A60), Color(0xFF4E3878)],
    chatCardInk: Color(0xFFF8E7F0),
    card: Color(0x0FFFFFFF),
    cardBorder: Color(0xFF6A4064),
  );

  static IterumPalette of(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? dark : light;

  static IterumPalette forTheme(AppTheme theme) => theme.isLight ? light : dark;
}

/// The Iterum background: a soft vertical gradient with two faint glows.
/// Fills the space it is given and paints [child] on top.
class IterumBackdrop extends StatelessWidget {
  final IterumPalette palette;
  final Widget child;

  const IterumBackdrop({super.key, required this.palette, required this.child});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: palette.background,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(.7, -.15),
            radius: .9,
            colors: [palette.glowLilac, palette.glowLilac.withValues(alpha: 0)],
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-.8, .75),
              radius: .8,
              colors: [palette.glowPink, palette.glowPink.withValues(alpha: 0)],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// A bottom sheet entry: an option row, or a divider when [divider] is set.
@immutable
class IterumSheetItem<T> {
  final T? value;
  final String label;
  final String? hint;
  final bool selected;
  final bool divider;

  const IterumSheetItem({required T this.value, required this.label, this.hint, this.selected = false}) : divider = false;

  const IterumSheetItem.divider() : value = null, label = "", hint = null, selected = false, divider = true;
}

/// A plain list sheet: optional muted title, text rows with an optional
/// right-aligned hint, no icons. Never taller than 85% of the screen, scrolls
/// when it has to, and keeps its last row above the system navigation bar.
Future<T?> showIterumSheet<T>({
  required BuildContext context,
  String? title,
  required List<IterumSheetItem<T>> items,
}) {
  final IterumPalette c = IterumPalette.of(context);
  final double maxHeight = MediaQuery.sizeOf(context).height * .85;
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: c.sheet,
    constraints: BoxConstraints(maxHeight: maxHeight),
    builder: (BuildContext context) {
      final double bottom = MediaQuery.viewPaddingOf(context).bottom;
      final TextStyle rowStyle = TextStyle(fontFamily: "Comfortaa", fontSize: 17, color: c.ink, height: 1.2);
      return SingleChildScrollView(
        padding: EdgeInsets.only(left: 10, right: 10, bottom: bottom + 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null && title.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 14, right: 14, bottom: 8),
                child: Text(
                  title,
                  style: TextStyle(fontFamily: "Comfortaa", fontSize: 14, color: c.muted),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            for (final IterumSheetItem<T> item in items)
              if (item.divider)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: Divider(height: 1, thickness: 1, color: c.divider),
                )
              else
                Material(
                  color: item.selected ? c.sheetSelected : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => Navigator.of(context).pop<T>(item.value),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 52),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.label,
                                style: rowStyle.copyWith(fontWeight: item.selected ? FontWeight.w700 : FontWeight.w400),
                                maxLines: 1,
                                softWrap: false,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (item.hint != null) ...[
                              const SizedBox(width: 12),
                              Text(
                                item.hint!,
                                style: TextStyle(
                                  fontFamily: "Comfortaa",
                                  fontSize: 12,
                                  color: c.muted,
                                  fontWeight: item.selected ? FontWeight.w700 : FontWeight.w400,
                                ),
                                maxLines: 1,
                                softWrap: false,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
          ],
        ),
      );
    },
  );
}
