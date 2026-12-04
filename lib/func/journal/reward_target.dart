// Project imports:
import 'package:zone/config.dart';
import 'package:zone/model/message.dart';
import 'package:zone/model/message_type.dart';

/// Why a praise message could not be attached to a Logi response.
enum RewardTargetMiss {
  /// No Logi response precedes the message being sent.
  noLogiResponse,

  /// The latest Logi response is still generating.
  stillGenerating,

  /// The latest Logi response is empty.
  emptyResponse,

  /// The latest Logi response is an unresolved multi-slot batch.
  unresolvedBatch,

  /// The latest Logi response is not plain text (image, audio...).
  notText,
}

final class RewardTarget {
  final Message? message;
  final RewardTargetMiss? miss;

  const RewardTarget.hit(Message this.message) : miss = null;

  const RewardTarget.missed(RewardTargetMiss this.miss) : message = null;

  bool get found => message != null;
}

/// Whether [msg] is a Logi response that may carry a reward.
RewardTargetMiss? rewardableMiss(Message msg) {
  if (msg.isMine) return RewardTargetMiss.noLogiResponse;
  if (msg.type != MessageType.text) return RewardTargetMiss.notText;
  if (msg.changing) return RewardTargetMiss.stillGenerating;
  if (msg.content.trim().isEmpty) return RewardTargetMiss.emptyResponse;
  if (msg.content.contains(Config.batchMarker)) return RewardTargetMiss.unresolvedBatch;
  return null;
}

/// Finds the Logi response a praise message refers to.
///
/// [activeMessages] is the conversation's active branch in display order, as
/// it is right before the new message is added. When the user is editing an
/// earlier message ([editingIndex]), the new message replaces that one, so
/// only the messages before it count.
///
/// The target is the most recent Logi message before the new message, even
/// when the user's own messages sit in between (e.g. a reply that was stopped
/// and never produced text). If that most recent Logi message cannot carry a
/// reward, nothing older is picked instead: the praise is about the latest
/// thing Logi said.
RewardTarget resolveRewardTarget({
  required List<Message> activeMessages,
  int? editingIndex,
}) {
  int end = activeMessages.length;
  if (editingIndex != null && editingIndex >= 0 && editingIndex < end) end = editingIndex;
  for (int i = end - 1; i >= 0; i--) {
    final Message msg = activeMessages[i];
    if (msg.isMine) continue;
    final RewardTargetMiss? miss = rewardableMiss(msg);
    if (miss != null) return RewardTarget.missed(miss);
    return RewardTarget.hit(msg);
  }
  return const RewardTarget.missed(RewardTargetMiss.noLogiResponse);
}
