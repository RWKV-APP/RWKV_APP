// Dart imports:
import 'dart:async';
import 'dart:io';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:collection/collection.dart';
import 'package:desktop_drop/desktop_drop.dart' as desktop_drop;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:rwkv_mobile_flutter/rwkv.dart';

// Project imports:
import 'package:zone/func/format_bytes.dart';
import 'package:zone/func/local_chat_model_filter.dart';
import 'package:zone/func/model_picker.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/demo_type.dart';
import 'package:zone/model/file_download_source.dart';
import 'package:zone/model/file_info.dart';
import 'package:zone/model/folder.dart';
import 'package:zone/model/model_picker_style.dart';
import 'package:zone/model/model_weight_sort.dart';
import 'package:zone/router/method.dart';
import 'package:zone/router/router.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/loading_progress_button_content.dart';
import 'package:zone/widgets/model_item.dart';
import 'package:zone/widgets/model_name.dart';
import 'package:zone/widgets/model_picker_catalog.dart';
import 'package:zone/widgets/model_tag.dart';
import 'package:zone/widgets/role_play_item.dart';
import 'package:zone/widgets/tts_group_item.dart';
import 'package:zone/widgets/widget_join.dart';
import 'package:zone/widgets/world_group_item.dart';

/// 模型选择器
///
/// 初始化方法为私有, 目前通过 `show` 方法来显示模型选择器
class ModelSelector extends ConsumerStatefulWidget {
  static const String panelKey = 'ModelSelector';
  static DemoType? _preferredDemoType;

  final bool _rolePlayOnly;
  final bool _showNeko;
  final ModelPickerStyle _style;
  final ScrollController _scrollController;

  static double get _listPadding => P.app.isMobile.q ? 8 : 12;

  static Future<void> show({
    bool rolePlayOnly = false,
    bool showNeko = false,
    DemoType? preferredDemoType,
  }) async {
    final style = P.preference.modelPickerStyle.q;
    final beforeShow = () async {
      if (showNeko) preferredDemoType = .chat;

      if (P.remote.modelSelectorShown.q) return;
      P.remote.modelSelectorShown.q = true;

      final context = getContext();
      if (context == null) {
        P.remote.modelSelectorShown.q = false;
        return;
      }

      unawaited(P.remote.prepareDownloadSources());

      // Fire and forget model updates
      (() async {
        P.remote.checkLocal();
        await P.app.syncConfig();
        await P.remote.syncAvailableModels();
        await P.remote.checkLocal();
        await P.remote.refreshLocalGgufFiles();
      })();

      if (P.app.pageKey.q == .talk) _preferredDemoType = .tts;

      if (preferredDemoType != null) _preferredDemoType = preferredDemoType;

      if (rolePlayOnly && P.app.pageKey.q != .rolePlaying) {
        return;
      }
    };

    final afterHide = (_) {
      P.rwkvModel.cancelDraftDownload();
      _preferredDemoType = null;
      P.remote.modelSelectorShown.q = false;
    };

    await P.ui.showPanel(
      key: panelKey,
      beforeShow: beforeShow,
      afterHide: afterHide,
      constraints: style == .original || P.app.isMobile.q ? null : BoxConstraints(maxWidth: style == .search ? 740 : 940),
      resizeForKeyboard: style == .search,
      builder: (scrollController) => ModelSelector._(
        scrollController: scrollController,
        showNeko: showNeko,
        rolePlayOnly: rolePlayOnly,
        style: style,
      ),
    );
  }

  const ModelSelector._({
    required this._scrollController,
    required this._showNeko,
    required this._rolePlayOnly,
    required this._style,
  });

  @override
  ConsumerState<ModelSelector> createState() => _ModelSelectorState();
}

class _ModelSelectorState extends ConsumerState<ModelSelector> {
  bool _showLocal = false;

  @override
  Widget build(BuildContext context) {
    final paddingBottom = ref.watch(P.app.quantizedIntPaddingBottom);
    final isMobile = ref.watch(P.app.isMobile);
    final listPadding = isMobile ? 8.0 : 12.0;
    final pageKey = ref.watch(P.app.pageKey);
    final canUsePth = pageKey == .chat || pageKey == .completion;
    final classic = ref.watch(P.preference.appStyle).isClassic;
    final alternate = widget._style != .original;
    final grouped = canUsePth && (alternate || (!isMobile && !classic));
    final s = S.of(context);
    final controller = widget._scrollController;

    final local = [
      if (canUsePth) const _ImportedLocalModels(),
      if (!isMobile && canUsePth) const _LocalPthDropZone(),
    ];
    final catalog = [
      if (alternate) const SizedBox(height: 8),
      if (!alternate) ...[
        if (!isMobile && canUsePth) ...[
          const SizedBox(height: 4),
          const _ModelsInConfigHeader(),
        ],
        const _ModelsInConfigDownloadSource(),
      ],
      _ModelsInConfigFile(showNeko: widget._showNeko, rolePlayOnly: widget._rolePlayOnly, style: widget._style),
    ];

    return ClipRRect(
      borderRadius: const .only(
        topLeft: .circular(16),
        topRight: .circular(16),
      ),
      child: Column(
        children: [
          _PanelBar(
            scrollController: controller,
            action: alternate && (!grouped || !_showLocal) ? _DownloadSourceMenu(canOpenFolder: !isMobile && canUsePth) : null,
          ),
          if (grouped)
            Padding(
              padding: const .fromLTRB(12, 0, 12, 10),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final (local, label) in [(false, s.model_picker_prebuilt), (true, s.model_picker_local)])
                    ChoiceChip(
                      label: Text(label),
                      selected: _showLocal == local,
                      onSelected: (_) {
                        if (controller.hasClients) controller.jumpTo(0);
                        setState(() => _showLocal = local);
                      },
                    ),
                ],
              ),
            ),
          Expanded(
            // Keep section semantics mounted while scrolling. Recycling these
            // few sections leaves stale child counts in Windows accessibility.
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: .only(
                left: listPadding,
                right: listPadding,
                bottom: listPadding,
              ),
              controller: controller,
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  if (!alternate && (classic || canUsePth)) const _SelectionHint(),
                  if (!grouped || _showLocal) ...local,
                  if (!grouped || !_showLocal) ...catalog,
                  SizedBox(height: 16 + paddingBottom),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelBar extends ConsumerStatefulWidget {
  final ScrollController scrollController;
  final Widget? action;
  const _PanelBar({required this.scrollController, this.action});

  @override
  ConsumerState<_PanelBar> createState() => _PanelBarState();
}

class _PanelBarState extends ConsumerState<_PanelBar> {
  double _opacity = 0.0;

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final position = widget.scrollController.position;
    double opacity = position.pixels / 100.0;
    if (opacity < 0) opacity = 0;
    if (opacity > 1) opacity = 1;
    if (opacity != _opacity) {
      _opacity = opacity;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final qb = ref.watch(P.app.qb);
    final s = S.of(context);
    final appTheme = ref.watch(P.app.theme);

    return Container(
      constraints: const BoxConstraints(
        minHeight: kToolbarHeight - 4,
      ),
      padding: const .only(top: 4),
      decoration: BoxDecoration(
        color: appTheme.settingItem.withValues(alpha: _opacity * _opacity),
        border: Border(
          bottom: BorderSide(color: qb.withValues(alpha: .2 * _opacity * _opacity), width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          SizedBox(width: (ModelSelector._listPadding + (8 * _opacity))),
          Expanded(
            child: Text(
              s.chat_please_select_a_model,
              style: const TextStyle(fontSize: 18, fontWeight: .w600),
            ),
          ),
          ?widget.action,
          const IconButton(
            onPressed: pop,
            icon: Icon(Icons.close),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

class _SelectionHint extends ConsumerWidget {
  const _SelectionHint();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final demoType = ModelSelector._preferredDemoType ?? ref.watch(P.app.demoType);
    final qb = ref.watch(P.app.qb);
    if (demoType != .chat) {
      return const SizedBox.shrink();
    }
    return Text(
      "👉${s.str_model_selection_dialog_hint}👈",
      style: TextStyle(color: qb.withValues(alpha: .7), fontSize: 12, fontWeight: .w500),
    );
  }
}

class _ModelsInConfigFile extends ConsumerWidget {
  final bool showNeko;
  final bool rolePlayOnly;
  final ModelPickerStyle style;

  const _ModelsInConfigFile({required this.showNeko, required this.rolePlayOnly, required this.style});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final demoType = ref.watch(P.app.demoType);
    final preferredDemoType = ModelSelector._preferredDemoType ?? demoType;

    Set<FileInfo> availableModels = switch (preferredDemoType) {
      .see => ref.watch(P.remote.seeWeights),
      .tts => ref.watch(P.remote.ttsWeights),
      .chat => ref.watch(P.remote.chatWeights),
      .sudoku => ref.watch(P.remote.sudokuWeights),
      .othello => ref.watch(P.remote.othelloWeights),
      .fifthteenPuzzle => ref.watch(P.remote.sudokuWeights),
    };

    final ttsCores = ref.watch(P.remote.ttsCores);
    final userType = ref.watch(P.preference.userType);
    final pageKey = ref.watch(P.app.pageKey);
    final mobile = theme.platform == .android || theme.platform == .iOS;

    if (rolePlayOnly && pageKey == .rolePlaying) {
      availableModels = availableModels.where((e) => e.state.isNotEmpty).toSet();
      availableModels.addAll(P.remote.roleplayWeights.q);
      if (style != .original) {
        return ModelPickerCatalog(
          style: style,
          mobile: mobile,
          entries: [for (final file in availableModels) (file: file, row: RolePlayItem(file: file))],
        );
      }
      return Column(
        crossAxisAlignment: .stretch,
        children: availableModels.map((e) => RolePlayItem(file: e)).toList(),
      );
    }

    final inTranslator = pageKey == .translator || pageKey == .ocr;
    final inBenchmark = pageKey == .benchmark;

    if (inTranslator) {
      availableModels = availableModels.where((e) => e.tags.contains("translate")).toSet();
    } else {
      availableModels = availableModels.where((e) => !e.tags.contains("translate")).toSet();
    }

    if (inBenchmark) {
      availableModels = availableModels.whereNot((e) => e.tags.contains('DeepEmbedding')).toSet();
    }

    // 检查是否需要显示NPU不支持提示（仅Android设备）
    final hasNpuModel = availableModels.any((e) => e.tags.contains("npu") && e.socSupported && e.platformSupported && showNeko == e.isNeko);

    final shouldShowNpuHint =
        Platform.isAndroid && !inTranslator && !inBenchmark && !rolePlayOnly && !hasNpuModel && availableModels.isNotEmpty;

    final displayModels = availableModels.where((e) => showNeko == e.isNeko).sorted(compareModelWeights);
    final worldSelections = preferredDemoType == .see
        ? sortedWorldModelSelections(availableModels: availableModels, socName: P.rwkvBackend.socName.q)
        : const <WorldModelSelection>[];
    final showTags = userType.isGreaterThan(.user);

    if (style != .original) {
      final worldFiles = {for (final file in availableModels) file.fileName: file};
      final List<ModelPickerEntry> entries = switch (preferredDemoType) {
        .see => [
          for (final selection in worldSelections)
            if (worldFiles[selection.socPair.$2] case final file?)
              (file: file, row: WorldGroupItem(selection.worldType, key: ValueKey(file), socPair: selection.socPair)),
        ],
        .tts => [
          for (final file in ttsCores.sorted(compareModelWeights)) (file: file, row: TTSGroupItem(file, key: ValueKey(file))),
        ],
        .chat || .sudoku => [
          for (final file in displayModels)
            (
              file: file,
              row: ModelItem(
                file,
                showTags,
                key: ValueKey(file),
                loadButtonTextShowLoad: inBenchmark,
                pickerSummary: modelPickerSummary(file, s),
              ),
            ),
        ],
        .fifthteenPuzzle || .othello => [],
      };
      return Column(
        crossAxisAlignment: .stretch,
        children: [
          if (shouldShowNpuHint) const _NpuNotSupportedHint(),
          ModelPickerCatalog(style: style, mobile: mobile, entries: entries),
        ],
      );
    }

    final items = switch (preferredDemoType) {
      .see => worldSelections.map((selection) => WorldGroupItem(selection.worldType, socPair: selection.socPair)).toList(),
      .tts => ttsCores.sorted(compareModelWeights).map((fileInfo) => TTSGroupItem(fileInfo)).toList(),
      .chat => _modelItemsWithNpuRecommendationDivider(
        displayModels: displayModels,
        showTags: showTags,
        loadButtonTextShowLoad: pageKey == .benchmark,
        showDivider: _shouldShowNpuRecommendationDivider(
          inTranslator: inTranslator,
          inBenchmark: inBenchmark,
        ),
      ),
      .sudoku =>
        displayModels
            .map(
              (fileInfo) => ModelItem(
                fileInfo,
                userType.isGreaterThan(.user),
                loadButtonTextShowLoad: pageKey == .benchmark,
              ),
            )
            .toList(),
      .fifthteenPuzzle || .othello => [],
    };

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        if (shouldShowNpuHint) const _NpuNotSupportedHint(),
        ...items,
      ],
    );
  }

  bool _shouldShowNpuRecommendationDivider({
    required bool inTranslator,
    required bool inBenchmark,
  }) {
    if (!Platform.isAndroid) return false;
    if (rolePlayOnly) return false;
    if (inTranslator) return false;
    if (inBenchmark) return false;
    return true;
  }

  List<Widget> _modelItemsWithNpuRecommendationDivider({
    required List<FileInfo> displayModels,
    required bool showTags,
    required bool loadButtonTextShowLoad,
    required bool showDivider,
  }) {
    final firstNonNpuIndex = displayModels.indexWhere((e) => !e.hasEffectiveTag("npu"));
    final hasNpu = firstNonNpuIndex > 0;
    final hasCpu = displayModels.any((e) => e.hasEffectiveTag("cpu"));
    final shouldInsertDivider = showDivider && hasNpu && hasCpu && firstNonNpuIndex != -1;
    final items = <Widget>[];

    for (int index = 0; index < displayModels.length; index++) {
      if (shouldInsertDivider && index == firstNonNpuIndex) {
        items.add(const _NpuRecommendationDivider());
      }

      final fileInfo = displayModels[index];
      items.add(
        ModelItem(
          fileInfo,
          showTags,
          loadButtonTextShowLoad: loadButtonTextShowLoad,
        ),
      );
    }

    return items;
  }
}

class _NpuRecommendationDivider extends ConsumerWidget {
  const _NpuRecommendationDivider();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final qb = ref.watch(P.app.qb);
    final lineColor = qb.withValues(alpha: .35);
    final textStyle = theme.textTheme.labelSmall?.copyWith(
      color: qb.withValues(alpha: .55),
      fontSize: 11,
      fontWeight: .w500,
      height: 1,
    );

    return Padding(
      padding: const .only(top: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(height: 0.5, color: lineColor),
          ),
          Padding(
            padding: const .symmetric(horizontal: 8),
            child: Text(
              s.npu_recommendation_divider,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle,
            ),
          ),
          Expanded(
            child: Container(height: 0.5, color: lineColor),
          ),
        ],
      ),
    );
  }
}

class _NpuNotSupportedHint extends ConsumerStatefulWidget {
  const _NpuNotSupportedHint();

  @override
  ConsumerState<_NpuNotSupportedHint> createState() => _NpuNotSupportedHintState();
}

class _NpuNotSupportedHintState extends ConsumerState<_NpuNotSupportedHint> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final qb = ref.watch(P.app.qb);
    final primary = Theme.of(context).colorScheme.primary;
    final supportedNpus = P.remote.getSupportedNpuChips;
    final currentSocName = ref.watch(P.rwkvBackend.socName);
    final frontendSocName = ref.watch(P.rwkvBackend.frontendSocName);

    if (supportedNpus.isEmpty) return const SizedBox.shrink();

    final hasValidSoc = currentSocName.isNotEmpty && currentSocName != "Unknown";

    return GestureDetector(
      onTap: () {
        setState(() {
          _expanded = !_expanded;
        });
      },
      child: Container(
        margin: const .only(top: 8, bottom: 8),
        padding: const .all(8),
        decoration: BoxDecoration(
          color: qb.withValues(alpha: .1),
          borderRadius: .circular(8),
          border: .all(color: qb.withValues(alpha: .2), width: 1),
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, size: 18, color: qb.withValues(alpha: .8)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    hasValidSoc ? s.npu_not_supported_title(currentSocName) : s.npu_not_supported_title(frontendSocName ?? "Unknown"),
                    style: TextStyle(color: qb.withValues(alpha: .9), fontSize: 14, fontWeight: .w600),
                  ),
                ),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 8),
              if (hasValidSoc) ...[
                Row(
                  children: [
                    Text(
                      S.current.your_device,
                      style: TextStyle(color: qb.withValues(alpha: .7), fontSize: 12),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const .symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: qb.withValues(alpha: .2),
                        borderRadius: .circular(6),
                        border: .all(
                          color: qb.withValues(alpha: .4),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Icon(
                            Icons.phone_android,
                            size: 14,
                            color: qb.withValues(alpha: .8),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            currentSocName,
                            style: TextStyle(
                              color: qb.withValues(alpha: .9),
                              fontSize: 11,
                              fontWeight: .w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              Text(
                S.current.we_support_npu_socs,
                style: TextStyle(color: qb.withValues(alpha: .7), fontSize: 12),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: supportedNpus.map((chip) {
                  return Container(
                    padding: const .symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: .2),
                      borderRadius: .circular(4),
                      border: .all(
                        color: primary.withValues(alpha: .9),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      children: [
                        Padding(
                          padding: const .only(right: 4),
                          child: Icon(
                            Icons.memory,
                            size: 14,
                            color: primary,
                          ),
                        ),
                        Text(
                          chip,
                          style: TextStyle(
                            color: primary,
                            fontSize: 11,
                            fontWeight: .w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              Text(
                s.adapting_more_inference_chips,
                style: TextStyle(color: qb.withValues(alpha: .7), fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _downloadSourceOption(FileDownloadSource source, FileDownloadSource regionalDefault, S s) {
  if (source == regionalDefault) return '${source.displayName} · ${s.model_picker_region_default}';
  return source.displayName;
}

class _DownloadSourceMenu extends ConsumerWidget {
  final bool canOpenFolder;

  const _DownloadSourceMenu({required this.canOpenFolder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final currentSource = ref.watch(P.remote.downloadSource);
    final sources = ref.watch(P.remote.downloadSources);
    final currentLabel = '${s.download_source} · ${currentSource.displayName}';
    final showCurrent = MediaQuery.sizeOf(context).width >= 640;

    return PopupMenuButton<FileDownloadSource>(
      tooltip: currentLabel,
      position: .under,
      borderRadius: .circular(8),
      onSelected: P.remote.chooseDownloadSource,
      itemBuilder: (context) => [
        for (final source in sources)
          CheckedPopupMenuItem(
            value: source,
            checked: source == currentSource,
            child: Text(_downloadSourceOption(source, sources.first, s)),
          ),
        if (canOpenFolder) ...[
          const PopupMenuDivider(),
          PopupMenuItem(
            onTap: P.remote.openModelDirectory,
            child: Text(s.open_folder),
          ),
        ],
      ],
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: showCurrent ? 232 : 128),
        child: Padding(
          padding: const .symmetric(horizontal: 8, vertical: 12),
          child: Row(
            mainAxisSize: .min,
            children: [
              Flexible(
                child: Text(
                  showCurrent ? currentLabel : s.download_source,
                  style: theme.textTheme.labelLarge,
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
              ),
              const Icon(Icons.arrow_drop_down, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModelsInConfigDownloadSource extends ConsumerWidget {
  const _ModelsInConfigDownloadSource();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final currentSource = ref.watch(P.remote.downloadSource);
    final appTheme = ref.watch(P.app.theme);
    final primary = appTheme.primary;
    final qb = ref.watch(P.app.qb);
    final qw = ref.watch(P.app.qw);
    final sources = ref.watch(P.remote.downloadSources);
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        const SizedBox(height: 4),
        Text(
          s.download_server_,
          style: TextStyle(color: qb.withValues(alpha: .7), fontSize: 12, fontWeight: .w600),
        ),
        const SizedBox(height: 4),
        Wrap(
          runSpacing: 4,
          spacing: 4,
          children: [
            for (final e in sources)
              GestureDetector(
                onTap: () => P.remote.chooseDownloadSource(e),
                child: Container(
                  decoration: BoxDecoration(
                    color: e == currentSource ? primary : Colors.transparent,
                    borderRadius: .circular(4),
                    border: .all(
                      color: primary,
                    ),
                  ),
                  constraints: const BoxConstraints(minHeight: 30),
                  padding: const .symmetric(horizontal: 6, vertical: 2),
                  child: IntrinsicWidth(
                    child: Center(
                      child: Text(
                        _downloadSourceOption(e, sources.first, s),
                        style: TextStyle(color: e == currentSource ? qw : qb.withValues(alpha: .7), fontSize: 14),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

String _truncatePath(String pathStr, [int maxLen = 56]) {
  if (pathStr.length <= maxLen) return pathStr;
  const head = 26;
  final tail = maxLen - head - 3;
  return '${pathStr.substring(0, head)}...${pathStr.substring(pathStr.length - tail)}';
}

List<(String tag, bool forceUppercase)> _localModelTags({
  required FileInfo fileInfo,
  required bool isCurrent,
  required List<int> supportedBatchSizes,
}) {
  final tags = <(String tag, bool forceUppercase)>[];
  for (final tag in fileInfo.localModelStaticTags) {
    tags.add((tag, tag == fileInfo.quantization?.toUpperCase()));
  }
  final runtimeBatchTag = _runtimeBatchTag(
    fileInfo: fileInfo,
    isCurrent: isCurrent,
    supportedBatchSizes: supportedBatchSizes,
  );
  if (runtimeBatchTag != null) tags.add((runtimeBatchTag, false));
  return tags;
}

String? _runtimeBatchTag({
  required FileInfo fileInfo,
  required bool isCurrent,
  required List<int> supportedBatchSizes,
}) {
  if (!fileInfo.fromLocalGgufFile) return null;
  if (!isCurrent) return null;
  if (supportedBatchSizes.isEmpty) return "Batch ?";
  int maxBatchSize = 1;
  for (final size in supportedBatchSizes) {
    if (size > maxBatchSize) maxBatchSize = size;
  }
  return "Batch x$maxBatchSize";
}

class _ImportedLocalModels extends ConsumerWidget {
  const _ImportedLocalModels();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final files = ref.watch(P.remote.localGgufWeights);
    if (files.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const .symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Text(S.of(context).local_models_unverified, style: theme.textTheme.titleSmall),
          for (final file in files)
            Padding(
              padding: const .symmetric(vertical: 8),
              child: _LocalPthFileItem(file, onStartToChat: () => P.pth.onStartLocalModelFileForChat(file)),
            ),
        ],
      ),
    );
  }
}

class _LocalPthFileItem extends ConsumerWidget {
  final FileInfo fileInfo;
  final VoidCallback? onStartToChat;

  const _LocalPthFileItem(this.fileInfo, {this.onStartToChat});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    ref.watch(P.app.theme);
    final appTheme = ref.watch(P.app.theme);
    final currentModel = ref.watch(P.rwkvModel.latest);
    final isCurrent = currentModel == fileInfo;
    final loadingStatus = ref.watch(P.rwkvModel.loadingStatus.select((value) => value[fileInfo]));
    final modelLoadingProgress = ref.watch(P.rwkvModel.loadingProgress.select((value) => value[fileInfo]));

    final loading =
        loadingStatus == LoadingStatus.loading ||
        loadingStatus == LoadingStatus.loadModelWithExtra ||
        loadingStatus == LoadingStatus.setQnnLibraryPath;
    final showLoadingProgress = loading;

    final qb = ref.watch(P.app.qb);
    final qw = ref.watch(P.app.qw);
    final primary = appTheme.primary;
    final supportedBatchSizes = ref.watch(P.rwkvParams.supportedBatchSizes);
    final modelTags = _localModelTags(
      fileInfo: fileInfo,
      isCurrent: isCurrent,
      supportedBatchSizes: supportedBatchSizes,
    );

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            mainAxisAlignment: .center,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 0,
                children: [
                  ModelName(fileInfo.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: .w600)),
                  Text(
                    formatBytes(fileInfo.fileSize),
                    style: TextStyle(color: qb.withValues(alpha: .7), fontWeight: .w500),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              if (modelTags.isNotEmpty)
                Wrap(
                  spacing: 4,
                  runSpacing: 8,
                  children: modelTags.map((tag) => ModelTag(tag: tag.$1, forceUppercase: tag.$2)).toList(),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (onStartToChat != null && !isCurrent)
          GestureDetector(
            onTap: loading ? null : () => onStartToChat!(),
            child: Container(
              decoration: BoxDecoration(
                color: loading ? appTheme.qb8 : primary,
                borderRadius: .circular(4),
              ),
              padding: const .all(8),
              child: showLoadingProgress
                  ? LoadingProgressButtonContent(
                      progress: modelLoadingProgress,
                      textStyle: TextStyle(color: qw),
                      indicatorColor: qw,
                    )
                  : Text(s.start_to_chat, style: TextStyle(color: qw)),
            ),
          ),
        if (isCurrent)
          GestureDetector(
            onTap: null,
            child: Container(
              decoration: BoxDecoration(color: const Color(0xFF808080).withValues(alpha: .5), borderRadius: BorderRadius.circular(4)),
              padding: const .all(8),
              child: Text(s.chatting, style: TextStyle(color: qw)),
            ),
          ),
        const SizedBox(width: 2),
      ],
    );
  }
}

class _ModelsInConfigHeader extends ConsumerWidget {
  const _ModelsInConfigHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final effectiveDir = ref.watch(P.remote.effectiveModelsDir);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(S.current.prebuilt_models_intro),
              Text((effectiveDir).trim()),
            ],
          ),
        ),
        Tooltip(
          message: S.current.open_folder,
          child: IconButton(
            onPressed: P.remote.openModelDirectory,
            icon: const Icon(Icons.folder_open),
          ),
        ),
      ],
    );
  }
}

class _LocalPthFolderHeader extends ConsumerWidget {
  const _LocalPthFolderHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folders = ref.watch(P.pth.folders);
    final classic = ref.watch(P.preference.appStyle).isClassic;
    return Row(
      children: [
        Expanded(child: Text(S.current.below_are_your_local_folders)),
        if (classic && folders.isNotEmpty) Text(S.current.click_plus_to_add_more_folders),
        if (folders.isNotEmpty)
          IconButton(onPressed: P.pth.onAddFolderClicked, icon: const Icon(Icons.add), tooltip: S.current.add_local_folder),
      ],
    );
  }
}

class _LocalPthDropZone extends ConsumerStatefulWidget {
  const _LocalPthDropZone();

  @override
  ConsumerState<_LocalPthDropZone> createState() => _LocalPthDropZoneState();
}

class _LocalPthDropZoneState extends ConsumerState<_LocalPthDropZone> {
  bool _dragging = false;

  void _setDragging(bool dragging) {
    if (_dragging == dragging) return;
    setState(() {
      _dragging = dragging;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final folders = ref.watch(P.pth.folders);
    final qb = ref.watch(P.app.qb);
    final primary = theme.colorScheme.primary;
    final folderWidgets = joinWidgets(folders.map((e) => _LocalPthFolder(e)).toList(), (index) => const SizedBox(height: 8));

    return desktop_drop.DropTarget(
      onDragEntered: (_) => _setDragging(true),
      onDragUpdated: (_) => _setDragging(true),
      onDragExited: (_) => _setDragging(false),
      onDragDone: (detail) async {
        _setDragging(false);
        await P.pth.onLocalModelDropDone(detail.files);
      },
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: .stretch,
            children: [
              const _LocalPthFolderHeader(),
              const SizedBox(height: 4),
              Container(
                padding: const .symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: _dragging ? .14 : .08),
                  borderRadius: .circular(8),
                  border: .all(
                    color: primary.withValues(alpha: _dragging ? .75 : .35),
                    width: _dragging ? 1 : 0.5,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.file_upload_outlined, size: 18, color: primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        S.current.drag_local_model_file_to_add_folder,
                        style: TextStyle(color: qb.withValues(alpha: .82), fontSize: 12, fontWeight: .w500),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              if (folders.isEmpty) const _LocalPthEmpty(),
              if (folders.isNotEmpty) ...folderWidgets,
            ],
          ),
          if (_dragging)
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: .08),
                    borderRadius: .circular(10),
                    border: .all(color: primary.withValues(alpha: .9), width: 2),
                  ),
                  child: Center(
                    child: Container(
                      padding: const .symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface.withValues(alpha: .92),
                        borderRadius: .circular(8),
                        border: .all(color: primary.withValues(alpha: .6), width: 0.5),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Icon(Icons.file_upload_outlined, size: 20, color: primary),
                          const SizedBox(width: 8),
                          Text(
                            S.current.drag_local_model_file_to_add_folder,
                            style: TextStyle(color: qb.withValues(alpha: .9), fontSize: 13, fontWeight: .w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LocalPthEmpty extends ConsumerWidget {
  const _LocalPthEmpty();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final qb = ref.watch(P.app.qb);

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: .circular(8),
        border: .all(color: qb.withValues(alpha: .5), width: 1),
      ),
      padding: const .all(12),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  S.current.no_local_folders,
                  textAlign: .center,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          IconButton(onPressed: () => P.pth.onAddFolderClicked(), icon: const Icon(Icons.add), tooltip: S.current.add_local_folder),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  S.current.click_plus_add_local_folder,
                  textAlign: .center,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocalPthFolder extends ConsumerWidget {
  final Folder folder;

  const _LocalPthFolder(this.folder);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final qb = ref.watch(P.app.qb);
    final appTheme = ref.watch(P.app.theme);
    final excludedConfigFileNames = ref.watch(P.remote.localChatExcludedConfigFileNames);
    final importedPaths = ref.watch(P.remote.localGgufWeights).map((file) => path.normalize(path.absolute(file.raw))).toSet();
    final folderName = path.basename(folder.path);
    final state = folder.state;
    final folderPath = folder.path;
    final folderPathDisplay = _truncatePath(folderPath);
    final files = folder.files
        .where(
          (file) => shouldShowLocalChatModelFile(
            fileInfo: file,
            excludedConfigFileNames: excludedConfigFileNames,
            importedPaths: importedPaths,
          ),
        )
        .toList();
    return Container(
      decoration: BoxDecoration(
        color: appTheme.settingItem,
        borderRadius: .circular(8),
      ),
      padding: const .all(8),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      S.current.local_folder_name(folderName),
                      style: TextStyle(color: qb.withValues(alpha: .8), fontWeight: .w500),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      S.current.path_label(folderPathDisplay),
                      style: theme.textTheme.bodySmall?.copyWith(color: qb.withValues(alpha: .8), fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => P.pth.onRefreshFolderClicked(folder),
                icon: const Icon(Icons.refresh),
                tooltip: S.current.refresh,
              ),
              IconButton(
                onPressed: () => P.pth.onOpenFolderClicked(folder),
                icon: const Icon(Icons.folder_open),
                tooltip: S.current.open_folder,
              ),
              IconButton(
                onPressed: () => P.pth.onRemoveFolderClicked(folder),
                icon: const Icon(Icons.close),
                tooltip: S.current.forget_this_location,
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (state == FolderState.loading) ...[
            Row(
              children: [
                Text(S.current.scanning_folder_for_pth, style: const TextStyle(color: Colors.green)),
                const SizedBox(width: 8),
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          if (files.isEmpty && state == FolderState.loaded) ...[
            Text(S.current.current_folder_has_no_local_models),
            const SizedBox(height: 8),
          ],
          if (state == FolderState.notfound) ...[
            Text(S.current.folder_not_found_on_device),
            const SizedBox(height: 8),
          ],
          if (state == FolderState.restricted) ...[
            Text(S.current.folder_not_accessible_check_permission),
            const SizedBox(height: 8),
          ],
          if (files.isNotEmpty)
            ...joinWidgets(
              files
                  .map(
                    (e) => Container(
                      decoration: BoxDecoration(
                        color: appTheme.settingItem,
                        borderRadius: .circular(8),
                        border: .all(color: qb.withValues(alpha: .1), width: .5),
                      ),
                      padding: const .all(4),
                      child: _LocalPthFileItem(e, onStartToChat: () => P.pth.onStartLocalModelFileForChat(e)),
                    ),
                  )
                  .toList(),
              (index) => const SizedBox(height: 8),
            ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}
