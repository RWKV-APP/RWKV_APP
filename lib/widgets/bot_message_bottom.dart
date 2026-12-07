// Dart imports:
import 'dart:math' as math;

// Flutter imports:
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

// Project imports:
import 'package:zone/config.dart';
import 'package:zone/func/collection_utils.dart';
import 'package:zone/func/extensions/num.dart';
import 'package:zone/func/get_batch_info.dart';
import 'package:zone/func/journal/reward_target.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/demo_type.dart';
import 'package:zone/model/message.dart' as model;
import 'package:zone/model/sampler_and_penalty_param.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/chat/branch_switcher.dart';
import 'package:zone/widgets/measure_size.dart';

String? _lastBotMessagePrefillDebugLine;

void _logBotMessagePrefillRender({
  required int messageId,
  required bool changing,
  required double livePrefillSpeed,
  required double effectiveLivePrefillSpeed,
  required double? storedPrefillSpeed,
  required String inlinePrefillText,
  required String detailsPrefillText,
  required bool showChangingPrefillProgress,
}) {
  if (!kDebugMode) return;
  if (!changing && livePrefillSpeed <= 0 && storedPrefillSpeed == null) return;

  final line =
      "[BotMessagePrefillRender] messageId=$messageId changing=$changing livePrefillSpeed=$livePrefillSpeed effectiveLivePrefillSpeed=$effectiveLivePrefillSpeed storedPrefillSpeed=$storedPrefillSpeed inline=$inlinePrefillText details=$detailsPrefillText showProgress=$showChangingPrefillProgress";
  if (_lastBotMessagePrefillDebugLine == line) return;
  _lastBotMessagePrefillDebugLine = line;
  P.albatrossRuntime.debugMetricRenderLog(line);
}

class BotMessageBottom extends ConsumerWidget {
  final model.Message msg;
  final int index;
  final DemoType? preferredDemoType;
  final String? finalContent;
  final VoidCallback? onRegeneratePressed;
  final VoidCallback? onResumePressed;
  final bool disableDefaultActions;
  final String? bottomDetailsScope;

  const BotMessageBottom(
    this.msg,
    this.index, {
    super.key,
    this.preferredDemoType,
    this.finalContent,
    this.onRegeneratePressed,
    this.onResumePressed,
    this.disableDefaultActions = false,
    this.bottomDetailsScope,
  });

  void _onResumePressed() {
    if (onResumePressed != null) {
      onResumePressed?.call();
      return;
    }
    if (disableDefaultActions) return;
    P.chat.resumeMessageById(id: msg.id);
  }

  void _onDeleteBranchPressed() async {
    if (disableDefaultActions) return;
    await P.chat.onDeleteBranchPressed(msg: msg);
  }

  void _onCopyPressed() {
    if (disableDefaultActions) return;
    Alert.success(S.current.chat_copied_to_clipboard);
    final isBatch = getIsBatch(msg.content);
    String message = msg.content;
    if (isBatch) {
      message = message.replaceAll(Config.batchMarker, "\n\n");
      message = message.substring(0, message.length - 3);
    }
    Clipboard.setData(ClipboardData(text: message));
  }

  String _formatSpeed({required double? speed}) {
    if (speed == null || speed <= 0) return "--";
    return speed.toStringAsFixed(1);
  }

  String _formatCompactSpeed({required double? speed}) {
    if (speed == null || speed <= 0) return "--";
    return speed.toStringAsFixed(1);
  }

  double _estimateInlineTokenWidth({
    required String text,
  }) {
    final length = text.runes.length;
    final estimated = 18 + length * 6.6;
    if (estimated < 64) return 64;
    if (estimated > 124) return 124;
    return estimated;
  }

  String? _localizedDecodeParamSummary({
    required List<SamplerAndPenaltyParam> parsedDecodeParams,
  }) {
    if (parsedDecodeParams.isEmpty) return null;
    final displayName = parsedDecodeParams.first.displayName;
    if (parsedDecodeParams.length == 1) return displayName;
    return "$displayName x${parsedDecodeParams.length}";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (msg.isMine) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final appTheme = ref.watch(P.app.theme);
    final s = S.of(context);

    final demoType = preferredDemoType ?? ref.watch(P.app.demoType);
    final isTTSDemo = demoType == .tts;

    final receiveId = ref.watch(P.chat.receiveId);
    final selectMessageMode = ref.watch(P.chat.isSharing);

    final isMobile = ref.watch(P.app.isMobile);

    final paused = msg.paused;

    final changing = msg.changing;

    final primaryColor = theme.colorScheme.primary;
    final footerColor = primaryColor.withValues(alpha: .9);

    final worldType = ref.watch(P.rwkvContext.currentWorldType);

    bool showCopyButton = true;
    bool showResumeButton = true;
    final bool showMoreButton = true;

    switch (worldType) {
      case null:
        break;
      default:
        showCopyButton = false;
    }

    switch (demoType) {
      case .tts:
        showCopyButton = false;
        showResumeButton = false;
        break;
      default:
        break;
    }

    if (msg.isSensitive || selectMessageMode) {
      showResumeButton = false;
      showCopyButton = false;
    }

    final isBatch = getIsBatch(finalContent ?? msg.content);

    if (changing) {
      showCopyButton = false;
    }

    // Star (reward) and Pᵢ (token probabilities) sit in the same row as copy.
    final footerActionsAllowed = !disableDefaultActions && demoType == .chat && !isBatch && !changing && !selectMessageMode;
    final journalReady = ref.watch(P.journal.ready);
    final showStar = footerActionsAllowed && journalReady && rewardableMiss(msg) == null;
    final hasReward = ref.watch(P.journal.rewards.select((value) => value[msg.id]?.isNotEmpty ?? false));
    final rewarded = showStar && hasReward;
    final hasProbe = ref.watch(P.session.probeMessages.select((Set<int> ids) => ids.contains(msg.id)));
    final showProbe = footerActionsAllowed && hasProbe;

    final detailsScope = bottomDetailsScope ?? (disableDefaultActions ? "preview_bot_message_bottom" : "chat_bot_message_bottom");
    final detailsStateKey = "$detailsScope::${msg.id}";
    final detailsExpanded = ref.watch(
      P.msg.bottomDetailsExpanded.select((value) => value[detailsStateKey] ?? false),
    );

    final verticalPaddingAdditions = isMobile ? 8.0 : 0.0;
    final branchSwitcherAvailable = P.msg.siblingCount(msg) > 1;
    final showBranchSwitcher = branchSwitcherAvailable;
    final showDeleteBranchAction = branchSwitcherAvailable && !disableDefaultActions && !changing && !selectMessageMode;
    final Widget branchSwitcher = IgnorePointer(
      ignoring: disableDefaultActions,
      child: BranchSwitcher(msg, index),
    );
    const actionAnimDuration = Duration(milliseconds: 200);
    const Curve actionAnimCurve = Curves.easeOutCubic;
    final resumeMatched = disableDefaultActions ? true : receiveId == msg.id;
    final showResumeAction = showResumeButton && paused && resumeMatched;
    ref.watch(P.msg.msgNode);

    final adapterMessageTokenCount = ref.watch(
      P.msg.bottomMessageTokensCount.select((value) => value[msg.id]),
    );
    final adapterConversationTokenCount = ref.watch(
      P.msg.bottomConversationTokensCount.select((value) => value[msg.id]),
    );
    final persistedMessageTokenCount = msg.messageTokensCount;
    final persistedConversationTokenCount = msg.conversationTokensCount;

    final resolvedMessageTokenCount = msg.changing
        ? (adapterMessageTokenCount ?? persistedMessageTokenCount)
        : (persistedMessageTokenCount ?? adapterMessageTokenCount);

    final resolvedConversationTokenCount = msg.changing
        ? (adapterConversationTokenCount ?? persistedConversationTokenCount)
        : (persistedConversationTokenCount ?? adapterConversationTokenCount);

    final messageTokenCountText = resolvedMessageTokenCount?.toString() ?? (msg.changing ? s.generating : "--");
    final contextTokenCountText = resolvedConversationTokenCount?.toString() ?? (msg.changing ? s.generating : "--");

    final int effectiveBatchCount = ref.watch(P.chat.effectiveBatchEnabled) ? ref.watch(P.chat.effectiveBatchCount) : 1;
    final int tokenThreshold = Config.newConversationTokenReminderThreshold * effectiveBatchCount;
    final showConversationTokenLimitHint =
        !msg.changing && resolvedConversationTokenCount != null && resolvedConversationTokenCount >= tokenThreshold;
    final isInlineTokenGenerating = messageTokenCountText == s.generating || contextTokenCountText == s.generating;

    final inlineConversationTokenCoreText = isInlineTokenGenerating ? s.generating : "$messageTokenCountText/$contextTokenCountText tok";

    final inlineConversationTokenText = showConversationTokenLimitHint
        ? "$inlineConversationTokenCoreText · ${s.conversation_token_limit_hint_short}"
        : inlineConversationTokenCoreText;

    final livePrefillSpeed = changing ? ref.watch(P.rwkvGeneration.prefillSpeed) : .0;
    final liveDecodeSpeed = changing ? ref.watch(P.rwkvGeneration.decodeSpeed) : .0;
    final effectiveLivePrefillSpeed = livePrefillSpeed > 0 ? livePrefillSpeed : (msg.prefillSpeed ?? .0);
    final effectiveLiveDecodeSpeed = liveDecodeSpeed > 0 ? liveDecodeSpeed : (msg.decodeSpeed ?? .0);
    final changingInlinePrefillSpeedText = _formatCompactSpeed(speed: effectiveLivePrefillSpeed);
    final changingInlineDecodeSpeedText = _formatCompactSpeed(speed: effectiveLiveDecodeSpeed);
    final settledPrefillSpeedText = _formatSpeed(speed: msg.prefillSpeed);
    final settledDecodeSpeedText = _formatSpeed(speed: msg.decodeSpeed);
    final detailsPrefillSpeedText = msg.changing ? changingInlinePrefillSpeedText : settledPrefillSpeedText;
    final detailsDecodeSpeedText = msg.changing ? changingInlineDecodeSpeedText : settledDecodeSpeedText;
    final detailsPrefillSpeedDisplay = detailsPrefillSpeedText == "--" ? "--" : "$detailsPrefillSpeedText t/s";
    final detailsDecodeSpeedDisplay = detailsDecodeSpeedText == "--" ? "--" : "$detailsDecodeSpeedText t/s";

    final parsedDecodeParams = msg.parsedDecodeParams;
    String? decodeParamSummary = _localizedDecodeParamSummary(parsedDecodeParams: parsedDecodeParams);
    if (decodeParamSummary == null && (msg.changing || msg.paused || receiveId == msg.id)) {
      final currentDecodeParamType = ref.watch(P.rwkvParams.decodeParamType);
      final currentDecodeParamDisplayName = SamplerAndPenaltyParam.fromDecodeParamType(currentDecodeParamType).displayName;
      decodeParamSummary = currentDecodeParamDisplayName;
    }
    final needsLiveModelName = isTTSDemo && msg.modelName?.isNotEmpty != true;
    final latestModel = needsLiveModelName ? ref.watch(P.rwkvModel.latest) : null;
    final currentGroupInfo = needsLiveModelName ? ref.watch(P.rwkvContext.currentGroupInfo) : null;
    final liveModelName = isTTSDemo ? (latestModel?.name ?? currentGroupInfo?.displayName) : null;
    final modelNameText = msg.modelName?.isNotEmpty == true ? msg.modelName! : (liveModelName ?? "--");
    final showChangingPrefillProgress = changing && !isTTSDemo;
    _logBotMessagePrefillRender(
      messageId: msg.id,
      changing: changing,
      livePrefillSpeed: livePrefillSpeed,
      effectiveLivePrefillSpeed: effectiveLivePrefillSpeed,
      storedPrefillSpeed: msg.prefillSpeed,
      inlinePrefillText: changingInlinePrefillSpeedText,
      detailsPrefillText: detailsPrefillSpeedDisplay,
      showChangingPrefillProgress: showChangingPrefillProgress,
    );

    final classic = ref.watch(P.preference.appStyle).isClassic;
    final tokenTextScale = classic ? 1.0 : MediaQuery.textScalerOf(context).scale(10) / 10;
    final inlineConversationTokenEstimatedWidth = isTTSDemo
        ? .0
        : _estimateInlineTokenWidth(text: inlineConversationTokenText) * tokenTextScale;
    final showCopyInMain = showCopyButton;
    final shouldUseWrapRatherThanRow = ref.watch(P.ui.shouldUseWrapRatherThanRow);
    final messageListLayoutKeys = ref.watch(P.ui.messageListLayoutKeys);
    final layoutItemVisibility = {
      "copy": showCopyInMain,
      "star": showStar,
      "probe": showProbe,
      "changing": changing,
      "branch_switcher": showBranchSwitcher,
      "t": true,
      "more": showMoreButton,
      "resume": showResumeAction,
    };
    bool hasStaleHiddenLayoutKey = false;
    for (final MapEntry<String, bool> entry in layoutItemVisibility.entries) {
      if (entry.value) {
        continue;
      }
      final hiddenItemWidth = messageListLayoutKeys[entry.key] ?? .0;
      if (hiddenItemWidth <= .0) {
        continue;
      }
      hasStaleHiddenLayoutKey = true;
      break;
    }
    if (hasStaleHiddenLayoutKey) {
      Future.microtask(() {
        final updatedLayoutKeys = {
          ...P.ui.messageListLayoutKeys.q,
        };
        bool changed = false;
        for (final MapEntry<String, bool> entry in layoutItemVisibility.entries) {
          if (entry.value) {
            continue;
          }
          final hiddenItemWidth = updatedLayoutKeys[entry.key] ?? .0;
          if (hiddenItemWidth <= .0) {
            continue;
          }
          updatedLayoutKeys[entry.key] = .0;
          changed = true;
        }
        if (!changed) {
          return;
        }
        P.ui.messageListLayoutKeys.q = updatedLayoutKeys;
      });
    }

    final children = mapFixed(
      [
        if (showCopyInMain)
          KeyedSubtree(
            key: const ValueKey<String>("copy"),
            child: Tooltip(
              message: s.copy_text,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _onCopyPressed,
                child: Padding(
                  padding: .only(left: 0, top: 4 + verticalPaddingAdditions, right: 7, bottom: 4 + verticalPaddingAdditions),
                  child: Icon(
                    Symbols.content_copy,
                    color: footerColor,
                    size: 20,
                    weight: 400,
                  ),
                ),
              ),
            ),
          ),
        if (showStar)
          KeyedSubtree(
            key: const ValueKey<String>("star"),
            child: Tooltip(
              message: rewarded ? s.journal_remove_reward : s.journal_reward,
              child: Semantics(
                button: true,
                toggled: rewarded,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => P.journal.onMessageStarTapped(msg),
                  child: Padding(
                    padding: .only(left: 7, top: 4 + verticalPaddingAdditions, right: 7, bottom: 4 + verticalPaddingAdditions),
                    child: Icon(
                      Symbols.star,
                      color: footerColor,
                      size: 21,
                      weight: 400,
                      fill: rewarded ? 1.0 : 0.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (showProbe)
          KeyedSubtree(
            key: const ValueKey<String>("probe"),
            child: Tooltip(
              message: "Token probabilities",
              child: Semantics(
                button: true,
                label: "Token probabilities",
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => P.session.showTokenProbeSheet(context, msg),
                  child: Padding(
                    padding: .only(left: 7, top: 2 + verticalPaddingAdditions, right: 7, bottom: 2 + verticalPaddingAdditions),
                    child: ExcludeSemantics(child: _ProbeGlyph(color: footerColor)),
                  ),
                ),
              ),
            ),
          ),
        if (changing)
          KeyedSubtree(
            key: const ValueKey<String>("changing"),
            child: Tooltip(
              message: s.generating,
              child: Padding(
                padding: .only(left: 4, top: 4 + verticalPaddingAdditions, right: 4, bottom: 4 + verticalPaddingAdditions),
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    RepaintBoundary(
                      child: TweenAnimationBuilder(
                        tween: Tween(begin: .0, end: 1.0),
                        duration: const Duration(milliseconds: 1000000000),
                        builder: (context, value, child) => Transform.rotate(
                          angle: value * 2 * math.pi * 1000000,
                          child: child,
                        ),
                        child: Icon(
                          Symbols.hourglass_top,
                          color: primaryColor,
                          size: 20,
                        ),
                      ),
                    ),
                    if (!detailsExpanded) ...[
                      const SizedBox(width: 8),
                      Column(
                        mainAxisSize: .min,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "${s.prefill} $changingInlinePrefillSpeedText t/s",
                            style: TextStyle(color: primaryColor.withValues(alpha: .92), fontSize: 10, fontWeight: .w600),
                          ),
                          Text(
                            "${s.decode} $changingInlineDecodeSpeedText t/s",
                            style: TextStyle(color: primaryColor.withValues(alpha: .92), fontSize: 10, fontWeight: .w600),
                          ),
                        ],
                      ),
                    ],
                    if (showChangingPrefillProgress)
                      _ChangingPrefillProgressInline(
                        changing: changing,
                        detailsExpanded: detailsExpanded,
                        color: primaryColor,
                      ),
                  ],
                ),
              ),
            ),
          ),
        if (showBranchSwitcher)
          KeyedSubtree(
            key: const ValueKey<String>("branch_switcher"),
            child: branchSwitcher,
          ),
        KeyedSubtree(
          key: const ValueKey<String>("t"),
          child: Padding(
            padding: const .only(left: 7, right: 4),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: inlineConversationTokenEstimatedWidth,
              ),
              child: Text(
                inlineConversationTokenText,
                maxLines: 1,
                overflow: .ellipsis,
                softWrap: false,
                style: TextStyle(
                  color: footerColor,
                  fontSize: 13,
                  fontWeight: .w500,
                ),
                textAlign: .left,
              ),
            ),
          ),
        ),
        if (!shouldUseWrapRatherThanRow) const Spacer(),
        if (showMoreButton)
          KeyedSubtree(
            key: const ValueKey<String>("more"),
            child: Tooltip(
              message: detailsExpanded ? "${s.more} ↑" : "${s.more} ↓",
              child: GestureDetector(
                onTap: () => P.msg.toggleBottomDetailsExpanded(scope: detailsScope, messageId: msg.id),
                child: AnimatedContainer(
                  duration: actionAnimDuration,
                  curve: actionAnimCurve,
                  padding: .only(
                    left: 2,
                    top: 4 + verticalPaddingAdditions,
                    right: 2,
                    bottom: 4 + verticalPaddingAdditions,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: .circular(6),
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Icon(
                        Symbols.more_horiz,
                        color: detailsExpanded ? primaryColor : primaryColor.withValues(alpha: .82),
                        size: 20,
                      ),
                      AnimatedRotation(
                        turns: detailsExpanded ? .5 : .0,
                        duration: actionAnimDuration,
                        curve: actionAnimCurve,
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: detailsExpanded ? primaryColor : primaryColor.withValues(alpha: .72),
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        if (showResumeAction)
          Padding(
            padding: .only(right: isBatch ? 8 : 0),
            child: KeyedSubtree(
              key: const ValueKey<String>("resume"),
              child: Tooltip(
                message: s.chat_resume,
                child: GestureDetector(
                  onTap: _onResumePressed,
                  child: Container(
                    padding: .zero,
                    child: Container(
                      padding: const .symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: .all(color: primaryColor.withValues(alpha: .67)),
                        borderRadius: .circular(4),
                      ),
                      child: Text(
                        s.chat_resume,
                        style: TextStyle(color: primaryColor, fontWeight: .w600, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        // TODO: Horizontal layout logic
      ],
      (w) {
        if (w is Spacer) return w;
        return MeasureSize(
          onChange: (size) async {
            final width = size.width.roundToDouble();
            await 0.msLater;
            final widgetKey = w.key;
            final layoutKey = widgetKey is ValueKey<String> ? widgetKey.value : "t";
            final updatedLayoutKeys = {
              ...P.ui.messageListLayoutKeys.q,
            };
            for (final entry in layoutItemVisibility.entries) {
              if (entry.value) {
                continue;
              }
              updatedLayoutKeys[entry.key] = .0;
            }
            updatedLayoutKeys[layoutKey] = width;
            P.ui.messageListLayoutKeys.q = updatedLayoutKeys;
          },
          // child: w.debug,
          child: w,
        );
      },
    );

    return Padding(
      padding: .only(
        top: isMobile ? .0 : 8.0,
        left: (isBatch) ? appTheme.msgListMarginLeft : 0,
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          SizedBox(
            width: double.infinity,
            child: MeasureSize(
              onChange: (size) {
                P.ui.maxWidthAllowedForLayout.q = size.width;
              },
              child: shouldUseWrapRatherThanRow
                  ? Wrap(
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 8,
                      children: children,
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: children,
                    ),
            ),
          ),
          _AnimatedBottomDetailsSection(
            visible: detailsExpanded,
            duration: actionAnimDuration,
            curve: actionAnimCurve,
            child: Padding(
              padding: const .only(top: 4),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _BottomDetailsMetaChip(
                        label: "",
                        value: modelNameText,
                        color: primaryColor,
                      ),
                      _BottomDetailsMetaChip(
                        label: s.prefill,
                        value: detailsPrefillSpeedDisplay,
                        color: primaryColor,
                      ),
                      _BottomDetailsMetaChip(
                        label: s.decode,
                        value: detailsDecodeSpeedDisplay,
                        color: primaryColor,
                      ),
                    ],
                  ),
                  if (showDeleteBranchAction)
                    Padding(
                      padding: const .only(top: 8),
                      child: Tooltip(
                        message: s.delete,
                        child: GestureDetector(
                          onTap: _onDeleteBranchPressed,
                          child: Container(
                            padding: const .symmetric(horizontal: 8, vertical: 5),
                            decoration: BoxDecoration(
                              color: primaryColor.withValues(alpha: .05),
                              borderRadius: .circular(8),
                              border: Border.all(color: primaryColor.withValues(alpha: .14)),
                            ),
                            child: Row(
                              mainAxisSize: .min,
                              children: [
                                Icon(
                                  Icons.delete_outline,
                                  color: primaryColor.withValues(alpha: .9),
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  s.delete,
                                  style: TextStyle(color: primaryColor.withValues(alpha: .92), fontSize: 11, fontWeight: .w600),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChangingPrefillProgressInline extends ConsumerWidget {
  final bool changing;
  final bool detailsExpanded;
  final Color color;

  const _ChangingPrefillProgressInline({
    required this.changing,
    required this.detailsExpanded,
    required this.color,
  });

  int _percentValue({required double progress}) {
    final clampedProgress = progress.clamp(0, 1).toDouble();
    return (clampedProgress * 100).round();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    if (!changing) return const SizedBox.shrink();

    final progress = ref.watch(P.rwkvGeneration.prefillProgress).clamp(0, 1).toDouble();
    final percent = _percentValue(progress: progress);
    if (percent >= 100) return const SizedBox.shrink();

    final percentText = "$percent%";

    return Row(
      mainAxisSize: .min,
      children: [
        SizedBox(width: detailsExpanded ? 6 : 8),
        Text(
          percentText,
          style: theme.textTheme.labelSmall?.copyWith(
            color: color.withValues(alpha: .92),
            fontWeight: .w700,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _BottomDetailsMetaChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Widget? leading;

  const _BottomDetailsMetaChip({
    required this.label,
    required this.value,
    required this.color,
    // ignore: unused_element_parameter
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final tooltipText = label.isEmpty ? value : "$label $value";

    return Tooltip(
      message: tooltipText,
      child: Container(
        padding: const .symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .05),
          borderRadius: .circular(8),
          border: Border.all(color: color.withValues(alpha: .14)),
        ),
        child: Row(
          mainAxisSize: .min,
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 4),
            ],
            Text.rich(
              TextSpan(
                children: [
                  if (label.isNotEmpty)
                    TextSpan(
                      text: "$label ",
                      style: TextStyle(color: color.withValues(alpha: .62), fontSize: 10, fontWeight: .w500),
                    ),
                  TextSpan(
                    text: value,
                    style: TextStyle(color: color.withValues(alpha: .92), fontSize: 11, fontWeight: .w600),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: .ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedBottomDetailsSection extends StatelessWidget {
  final bool visible;
  final Widget child;
  final Duration duration;
  final Curve curve;

  const _AnimatedBottomDetailsSection({
    required this.visible,
    required this.child,
    required this.duration,
    required this.curve,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: .0, end: visible ? 1.0 : .0),
      duration: duration,
      curve: curve,
      child: child,
      builder: (BuildContext context, double value, Widget? child) {
        final hidden = value <= .001;
        return IgnorePointer(
          ignoring: !visible,
          child: ExcludeSemantics(
            excluding: hidden,
            child: ClipRect(
              child: Align(
                alignment: .topLeft,
                heightFactor: value,
                child: Opacity(
                  opacity: value,
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// "Pᵢ": a P with a subscript i, drawn rather than relying on the font having
/// a subscript glyph.
class _ProbeGlyph extends StatelessWidget {
  final Color color;

  const _ProbeGlyph({required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      crossAxisAlignment: .end,
      children: [
        Text(
          "P",
          style: TextStyle(color: color, fontSize: 17, fontWeight: .w600, height: 1.1),
        ),
        Transform.translate(
          offset: const Offset(1, 3),
          child: Text(
            "i",
            style: TextStyle(color: color, fontSize: 10, fontWeight: .w600, height: 1),
          ),
        ),
      ],
    );
  }
}
