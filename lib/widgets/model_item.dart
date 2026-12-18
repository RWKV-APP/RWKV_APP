// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rwkv_downloader/downloader.dart';
import 'package:sprintf/sprintf.dart';

// Project imports:
import 'package:zone/func/apple_decode.dart';
import 'package:zone/func/debug_trace.dart';
import 'package:zone/func/format_bytes.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/file_info.dart';
import 'package:zone/router/method.dart';
import 'package:zone/router/router.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/loading_progress_button_content.dart';
import 'package:zone/widgets/model_name.dart';
import 'package:zone/widgets/model_tag.dart';

class ModelItem extends ConsumerWidget {
  final FileInfo fileInfo;
  final String? dimInfo;
  final String? pickerSummary;

  final VoidCallback? onLoadModelTap;
  final bool isCurrentModel;
  final bool loadButtonTextShowLoad;
  final bool showDelete;
  final bool showLoadModel;
  final bool showTags;

  const ModelItem(
    this.fileInfo,
    this.showTags, {
    super.key,
    this.onLoadModelTap,
    this.showLoadModel = true,
    this.showDelete = true,
    this.isCurrentModel = false,
    this.loadButtonTextShowLoad = false,
    this.dimInfo,
    this.pickerSummary,
  });

  void _onStartTap() async {
    qq;
    if (onLoadModelTap != null) {
      onLoadModelTap!();
      return;
    }

    switch (P.app.demoType.q) {
      case .sudoku:
        await _onStartTapInSudoku();
      case .chat:
      case .fifthteenPuzzle:
      case .othello:
      case .tts:
      case .see:
        await _onStartTapInChat();
    }
  }

  Future<void> _onStartTapInSudoku() async {
    qq;
    final localFile = P.remote.locals(fileInfo).q;
    final modelPath = localFile.targetPath;
    final backend = fileInfo.backend;

    if (P.remote.modelSelectorShown.q) {
      await pop();
    }

    try {
      P.rwkvGeneration.clearStates();
      await P.rwkvModel.loadSudoku(modelPath: modelPath, backend: backend!);
    } catch (e) {
      Alert.error(e.toString());
    }

    if (!loadButtonTextShowLoad) {
      Alert.success(S.current.you_can_now_start_to_chat_with_rwkv);
    }
  }

  Future<void> _onStartTapInChat() async {
    qq;
    if (P.rwkvGeneration.generating.q) {
      Alert.warning(S.current.please_wait_for_the_model_to_generate);
      return;
    }

    if (P.rwkvModel.loading.q) {
      Alert.info(S.current.please_wait_for_the_model_to_load);
      return;
    }

    final modelSize = fileInfo.modelSize;
    final pageKey = P.app.pageKey.q;
    if (modelSize != null && modelSize < 1.5 && pageKey == .chat && !fileInfo.tags.contains("DeepEmbedding")) {
      final result = await showOkCancelAlertDialog(
        context: getContext()!,
        title: S.current.size_recommendation,
        okLabel: S.current.continue_using_smaller_model,
        cancelLabel: S.current.reselect_model,
      );
      if (result != OkCancelResult.ok) {
        return;
      }
    }

    final backend = fileInfo.backend;

    if (backend == null) {
      Alert.error("Backend is null");
      return;
    }

    if (P.remote.modelSelectorShown.q) {
      await pop();
    }

    await P.rwkvAutoLoad.loadSelectedChatModel(
      fileInfo: fileInfo,
      showSuccess: !loadButtonTextShowLoad,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final localFile = ref.watch(P.remote.locals(fileInfo));
    final hasFile = localFile.hasFile;
    final currentModel = ref.watch(P.rwkvModel.latest);
    final isCurrentModel = this.isCurrentModel || currentModel == fileInfo;
    final loadingStatus = ref.watch(P.rwkvModel.loadingStatus.select((value) => value[fileInfo]));
    final modelLoadingProgress = ref.watch(P.rwkvModel.loadingProgress.select((value) => value[fileInfo]));

    final loading = loadingStatus == .loading || loadingStatus == .loadModelWithExtra || loadingStatus == .setQnnLibraryPath;

    final demoType = ref.watch(P.app.demoType);
    final appTheme = ref.watch(P.app.theme);
    final style = ref.watch(P.preference.appStyle);
    final startButtonRadius = style.isClassic ? appTheme.startButtonRadius : style.radius;
    final corners = BorderRadius.circular(style.isClassic ? 8 : style.radius);

    String startTitle;

    final isTranslate = fileInfo.tags.contains("translate");

    final osVersionNumbers = ref.watch(P.app.osVersionNumbers);
    final isIOS17OrEarlier = osVersionNumbers.isNotEmpty && osVersionNumbers.first <= 17 && Platform.isIOS;
    final isCoreML = fileInfo.tags.contains("coreml");

    switch (demoType) {
      case .fifthteenPuzzle:
      case .othello:
      case .sudoku:
        startTitle = s.start_a_new_game;
      case .chat:
      case .tts:
      case .see:
        startTitle = isTranslate ? s.use_it_now : s.start_to_chat;
    }

    if (loadButtonTextShowLoad) startTitle = S.current.load_;

    final unzipping = ref.watch(P.rwkvModel.unzippingStatus(fileInfo));
    if (unzipping) startTitle = s.unzipping;
    final showLoadingProgress = loading && !unzipping;

    final qw = ref.watch(P.app.qw);
    final primary = appTheme.primary;

    return ClipRRect(
      borderRadius: corners,
      child: Stack(
        children: [
          Container(
            decoration: style.isClassic
                ? BoxDecoration(
                    color: appTheme.settingItem,
                    borderRadius: corners,
                    border: .all(color: qw.withValues(alpha: .1), width: .5),
                  )
                : style.box(appTheme, corners).copyWith(boxShadow: const []),
            margin: const .only(top: 8),
            padding: const .all(8),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _FileKeyItem(fileInfo, showTags: showTags, summary: pickerSummary),
                    ),
                    const SizedBox(width: 8),
                    DownloadActions(file: fileInfo, state: localFile.state),
                    if (hasFile) ...[
                      if (!isCurrentModel && showLoadModel)
                        GestureDetector(
                          onTap: _onStartTap,
                          child: AnimatedContainer(
                            // opacity: loading || unzipping ? 0.6 : 1,
                            duration: const Duration(milliseconds: 200),
                            child: Container(
                              decoration: BoxDecoration(
                                color: loading || unzipping ? appTheme.qb8 : primary,
                                borderRadius: .circular(startButtonRadius),
                              ),
                              padding: const .all(8),
                              child: showLoadingProgress
                                  ? LoadingProgressButtonContent(
                                      progress: modelLoadingProgress,
                                      textStyle: TextStyle(color: qw),
                                      indicatorColor: qw,
                                    )
                                  : Text(
                                      startTitle,
                                      style: TextStyle(color: qw),
                                    ),
                            ),
                          ),
                        ),
                      if (isCurrentModel)
                        GestureDetector(
                          onTap: null,
                          child: Container(
                            decoration: BoxDecoration(
                              color: appTheme.qb8,
                              borderRadius: .circular(startButtonRadius),
                            ),
                            padding: const .all(8),
                            child: Text(loadButtonTextShowLoad ? S.current.loaded : s.chatting, style: TextStyle(color: qw)),
                          ),
                        ),
                      if (!isCurrentModel && showDelete) const SizedBox(width: 8),
                      if (!isCurrentModel && showDelete) _Delete(fileInfo),
                    ],
                  ],
                ),
                if (hasFile &&
                    showLoadModel &&
                    !loadButtonTextShowLoad &&
                    !isIOS17OrEarlier &&
                    ref.watch(P.app.pageKey) == .chat &&
                    AppleDecode.supports(fileInfo))
                  Padding(
                    padding: const .only(top: 8),
                    child: _AppleDecodeOptions(file: fileInfo, isCurrent: isCurrentModel, style: theme.textTheme.labelSmall),
                  ),
              ],
            ),
          ),
          if (isIOS17OrEarlier && isCoreML)
            Positioned.fill(
              child: Container(
                margin: const .only(top: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: .58),
                  borderRadius: .circular(8),
                  border: .all(color: Colors.yellow.withValues(alpha: 1), width: 1),
                ),
                alignment: .center,
                padding: const .symmetric(horizontal: 16),
                child: Text(
                  S.current.model_item_ios18_weight_hint,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.yellow, fontSize: 13, fontWeight: .w600, height: 1.3),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class DownloadActions extends ConsumerWidget {
  final TaskState state;
  final FileInfo file;

  const DownloadActions({super.key, required this.file, required this.state});

  void onCancelTap() async {
    final result = await showOkCancelAlertDialog(
      context: getContext()!,
      title: S.current.cancel_download + "?",
      okLabel: S.current.cancel,
      isDestructiveAction: true,
      cancelLabel: S.current.continue_download,
    );
    if (result == OkCancelResult.ok) {
      await P.remote.cancelDownload(fileInfo: file);
    }
  }

  void onDownloadTap(BuildContext context) async {
    await P.preference.tryShowBatteryOptimizationDialog(context);
    await P.remote.getFile(fileInfo: file);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showDownload = state == TaskState.idle;
    final showResume = state == TaskState.stopped;
    final showPause = state == TaskState.running;
    final showCancel = showPause || showResume;
    final localFile = ref.watch(P.remote.locals(file));
    final hasFile = localFile.hasFile;
    return Row(
      mainAxisSize: .min,
      children: [
        if (showDownload && !hasFile)
          IconButton(
            onPressed: () => onDownloadTap(context),
            icon: const Icon(Icons.download_rounded),
            visualDensity: .compact,
          ),
        if (showCancel)
          IconButton(
            visualDensity: .compact,
            onPressed: onCancelTap,
            icon: const Icon(Icons.stop_rounded),
          ),
        if (showPause)
          IconButton(
            onPressed: () {
              P.remote.pauseDownload(fileInfo: file);
            },
            visualDensity: .compact,
            icon: const Icon(Icons.pause),
          ),
        if (showResume)
          IconButton(
            onPressed: () => onDownloadTap(context),
            visualDensity: .compact,
            icon: const Icon(Icons.play_arrow_rounded),
          ),
      ],
    );
  }
}

class _Delete extends ConsumerWidget {
  final FileInfo fileInfo;

  const _Delete(this.fileInfo);

  void _onTap() async {
    qq;
    final result = await showOkCancelAlertDialog(
      context: getContext()!,
      title: S.current.are_you_sure_you_want_to_delete_this_model,
      okLabel: S.current.delete,
      isDestructiveAction: true,
      cancelLabel: S.current.cancel,
    );
    if (result == OkCancelResult.ok) {
      await P.remote.deleteFile(fileInfo: fileInfo);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: _onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: .circular(8),
          border: .all(
            color: Colors.transparent,
          ),
        ),
        padding: const .all(5),
        child: Icon(
          Icons.delete_forever_outlined,
          color: Theme.of(context).colorScheme.error,
        ),
      ),
    );
  }
}

class _FileKeyItem extends ConsumerWidget {
  final FileInfo fileInfo;
  final bool showTags;
  final String? summary;

  const _FileKeyItem(this.fileInfo, {this.showTags = true, this.summary});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final localFile = ref.watch(P.remote.locals(fileInfo));
    final fileSize = fileInfo.fileSize;
    final progress = localFile.progress / 100;
    final downloading = localFile.downloading;
    double networkSpeed = localFile.networkSpeed.clamp(0, 99999999).toDouble();
    Duration timeRemaining = localFile.timeRemaining;
    if (timeRemaining.isNegative) timeRemaining = Duration.zero;
    final qb = ref.watch(P.app.qb);

    final remainText = timeRemaining.inMinutes == 0
        ? '${timeRemaining.inSeconds}s'
        : '${timeRemaining.inMinutes}m${timeRemaining.inSeconds % 60}s';

    final monospaceFF = ref.watch(P.font.finalMonospaceFontFamily);

    final appTheme = ref.watch(P.app.theme);

    return Column(
      crossAxisAlignment: .start,
      mainAxisAlignment: .center,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 0,
          children: [
            ModelName(
              fileInfo.name,
              style: const TextStyle(fontWeight: .w600),
            ),
            Text(
              formatBytes(fileSize),
              style: TextStyle(color: qb.withValues(alpha: .7), fontWeight: .w500),
            ),
          ],
        ),
        if (summary case final summary? when summary.isNotEmpty)
          Padding(
            padding: const .only(top: 4),
            child: Text(summary, style: TextStyle(color: qb.withValues(alpha: .75), fontSize: 12)),
          ),
        if (showTags) const SizedBox(height: 4),
        if (showTags) _Tags(fileInfo: fileInfo),
        if (downloading) const SizedBox(height: 8),
        if (downloading)
          Padding(
            padding: const .only(right: 40),
            child: LinearProgressIndicator(
              value: (progress.isNaN || progress <= 0 || progress.isInfinite) ? null : progress,
              borderRadius: .circular(8),
              backgroundColor: appTheme.qb11,
              color: appTheme.qb5,
            ),
          ),
        if (downloading) const SizedBox(height: 4),
        if (downloading)
          Wrap(
            children: [
              Text(
                sprintf(s.str_downloading_info, [
                  (progress.isNaN || progress <= 0 || progress.isInfinite) ? 0.0 : progress * 100.0,
                  networkSpeed,
                  remainText,
                ]),
                style: TextStyle(
                  fontFamily: monospaceFF,
                  fontFamilyFallback: const ['Roboto Mono', 'Roboto', 'CourierNew', 'Menlo', 'PingFang SC'],
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _Tags extends ConsumerWidget {
  const _Tags({required this.fileInfo});

  final FileInfo fileInfo;

  static const _blockedTags = ["encoder", "reason"];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final quantization = fileInfo.quantization?.toUpperCase();
    final tags = fileInfo.effectiveTags.where((e) => !_blockedTags.contains(e.toLowerCase()));
    final date = fileInfo.dateDisplayString;
    List<String> hiddenTags = [];

    if ((Platform.isIOS || Platform.isMacOS) && theme.platform != TargetPlatform.android) hiddenTags = ["gpu"];

    return Wrap(
      spacing: 4,
      runSpacing: 8,
      children: <ModelTag>[
        if (fileInfo.backend == .webRwkv) const ModelTag(tag: "GPU"),
        ...tags.where((tag) => !hiddenTags.contains(tag)).map((tag) => ModelTag(tag: tag)),
        if (kDebugMode && fileInfo.isDebug) const ModelTag(tag: "DEBUG", forceBgColor: Colors.red, forceTextColor: Colors.white),
        if (quantization != null && quantization.isNotEmpty) ModelTag(tag: quantization, forceUppercase: true),
        if (date != null) ModelTag(tag: date),
      ],
    );
  }
}

class _AppleDecodeOptions extends ConsumerWidget {
  const _AppleDecodeOptions({required this.file, required this.isCurrent, required this.style});

  final FileInfo file;
  final bool isCurrent;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final busy = ref.watch(P.rwkvModel.appleModeBusy);
    final progress = ref.watch(P.rwkvModel.draftProgress);
    final multiple = ref.watch(P.chat.effectiveBatchEnabled);
    final mode = isCurrent ? ref.watch(P.rwkvModel.currentAppleMode) : ref.watch(P.rwkvModel.appleMode);
    final accent = theme.colorScheme.primary;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            for (final value in AppleDecode.values.where((v) => v != .speculative || AppleDecode.draftRoot != null))
              ChoiceChip(
                showCheckmark: false,
                labelPadding: const .symmetric(horizontal: 3),
                materialTapTargetSize: .shrinkWrap,
                visualDensity: .compact,
                selected: (multiple && !isCurrent ? AppleDecode.mlx : mode) == value,
                onSelected: busy || (multiple && value != .mlx) ? null : (_) => P.rwkvModel.selectAppleMode(context, file, value),
                label: switch (value) {
                  .mlx => const Text('MLX'),
                  .metal => const Text('Metal'),
                  .speculative => Wrap(
                    crossAxisAlignment: .center,
                    spacing: 5,
                    children: [
                      Text(s.apple_speculative_decode),
                      DecoratedBox(
                        decoration: BoxDecoration(color: accent.withValues(alpha: .13), borderRadius: .circular(4)),
                        child: Padding(
                          padding: const .symmetric(horizontal: 4, vertical: 2),
                          child: Text(
                            s.apple_in_development,
                            style: style?.copyWith(color: accent, fontWeight: .w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                },
              ),
          ],
        ),
        if (progress != null && progress.file == file)
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(progress.fraction < 1 ? '${s.downloading} ${(progress.fraction * 100).floor()}%' : s.apple_draft_checking, style: style),
                    LinearProgressIndicator(value: progress.fraction < 1 ? progress.fraction : null),
                  ],
                ),
              ),
              TextButton(onPressed: P.rwkvModel.cancelDraftDownload, child: Text(s.cancel)),
            ],
          ),
        if (mode == .speculative || multiple || isCurrent)
          Padding(
            padding: const .only(top: 5),
            child: Text(
              multiple
                  ? s.apple_decode_single
                  : mode == .speculative
                  ? s.apple_decode_hint
                  : s.apple_decode_reload,
              style: style?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}
