// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/format_debug_panel_text.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/router/method.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/debug_text_display_settings_section.dart';
import 'package:zone/widgets/session/session_export_sheet.dart';

class StatePanel extends ConsumerWidget {
  static const String panelKey = 'StatePanel';

  static Future<void> show() async {
    await P.ui.showPanel(
      key: panelKey,
      beforeShow: () async {
        P.rwkvDebug.statePanelShown.q = true;
        P.rwkvDebug.refreshStatePanel();
      },
      afterHide: (_) {
        P.rwkvDebug.statePanelShown.q = false;
      },
      initialChildSize: .8,
      maxChildSize: .905,
      builder: (scrollController) => StatePanel(scrollController: scrollController),
    );
  }

  const StatePanel({super.key, required this.scrollController});

  final ScrollController scrollController;

  static double get _listPadding => P.app.isMobile.q ? 8 : 12;

  void _onRefreshPressed() {
    Alert.info(S.current.refreshed);
    P.rwkvDebug.refreshStatePanel();
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final stateLogList = ref.watch(P.rwkvDebug.stateLogList);
    final qb = ref.watch(P.app.qb);
    final appTheme = ref.watch(P.app.theme);
    final renderNewlineDirectly = ref.watch(P.rwkvDebug.renderNewlineDirectly);
    final renderSpaceSymbol = ref.watch(P.rwkvDebug.renderSpaceSymbol);
    final paddingBottom = ref.watch(P.app.quantizedIntPaddingBottom);

    return ClipRRect(
      borderRadius: const .only(
        topLeft: .circular(16),
        topRight: .circular(16),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          _StatePanelBar(
            listPadding: _listPadding,
            onRefresh: _onRefreshPressed,
          ),
          Expanded(
            child: stateLogList.isEmpty
                ? Center(
                    child: Text(
                      S.current.state_panel,
                      style: TextStyle(color: qb.withValues(alpha: .5), fontSize: 14),
                    ),
                  )
                : ListView.builder(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: stateLogList.length,
                    padding: .only(
                      left: _listPadding,
                      top: 8,
                      right: _listPadding,
                      bottom: _listPadding + 16,
                    ),
                    itemBuilder: (context, index) {
                      final log = stateLogList[index];
                      final textStyle = TextStyle(color: qb.withValues(alpha: .9), fontSize: 12).copyWith(
                        fontFamily: 'monospace',
                        fontFamilyFallback: const ['Menlo', 'Monaco', 'Courier'],
                      );
                      final symbolTextColor = textStyle.color ?? qb.withValues(alpha: .9);
                      final formattedTextSpan = buildDebugPanelTextSpan(
                        text: log.text,
                        baseStyle: textStyle,
                        renderNewlineDirectly: renderNewlineDirectly,
                        renderSpaceSymbol: renderSpaceSymbol,
                        spaceTextColor: symbolTextColor,
                        spaceBackgroundColor: Colors.transparent,
                        newlineTextColor: symbolTextColor,
                        newlineBackgroundColor: Colors.transparent,
                      );
                      return Container(
                        decoration: BoxDecoration(
                          color: appTheme.settingItem,
                          borderRadius: .circular(8),
                          border: .all(color: qb.withValues(alpha: .2), width: .5),
                        ),
                        padding: const .symmetric(horizontal: 10, vertical: 8),
                        margin: const .only(bottom: 8),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Text:',
                              style: TextStyle(color: qb.withValues(alpha: .7), fontWeight: .w700, fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            SelectableText.rich(
                              formattedTextSpan,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Life Span:',
                              style: TextStyle(color: qb.withValues(alpha: .7), fontWeight: .w700, fontSize: 12),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              log.lifeSpan.toString(),
                              style: TextStyle(color: qb.withValues(alpha: .85), fontSize: 13),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          Container(
            width: double.infinity,
            padding: .only(left: _listPadding, right: _listPadding, top: 8, bottom: 8 + paddingBottom),
            decoration: BoxDecoration(
              color: appTheme.settingItem,
              border: Border(
                top: BorderSide(color: theme.colorScheme.outlineVariant, width: .5),
              ),
            ),
            child: const DebugTextDisplaySettingsSection(),
          ),
        ],
      ),
    );
  }
}

class _StatePanelBar extends ConsumerWidget {
  final double listPadding;
  final VoidCallback onRefresh;

  const _StatePanelBar({
    required this.listPadding,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(P.app.theme);
    final qb = ref.watch(P.app.qb);

    return Container(
      constraints: const BoxConstraints(minHeight: kToolbarHeight - 4),
      padding: const .only(top: 4),
      decoration: BoxDecoration(
        color: appTheme.settingItem,
        border: Border(
          bottom: BorderSide(color: qb.withValues(alpha: .12), width: .5),
        ),
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          SizedBox(width: listPadding),
          IconButton(
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: S.current.refresh,
            style: IconButton.styleFrom(visualDensity: .compact),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Icon(Icons.dashboard_rounded, size: 20, color: appTheme.primary),
                const SizedBox(width: 10),
                Text(
                  S.current.state_panel,
                  style: const TextStyle(fontSize: 18, fontWeight: .w600),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => P.session.showExportSheet(context),
            icon: const Icon(Icons.archive_outlined),
            tooltip: SessionStrings.title,
            style: IconButton.styleFrom(visualDensity: .compact),
          ),
          IconButton(
            onPressed: pop,
            icon: const Icon(Icons.close_rounded),
            tooltip: S.current.close,
            style: IconButton.styleFrom(visualDensity: .compact),
          ),
          SizedBox(width: (listPadding + 4)),
        ],
      ),
    );
  }
}
