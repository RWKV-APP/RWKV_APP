// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/config.dart';
import 'package:zone/func/journal/reward_target.dart';
import 'package:zone/model/message.dart';

Message user(int id, String text) => Message(id: id, content: text, isMine: true, paused: false);

Message logi(int id, String text, {bool changing = false}) => Message(id: id, content: text, isMine: false, paused: false, changing: changing);

void main() {
  group("resolveRewardTarget", () {
    test("rewards the Logi response right before the praise", () {
      final List<Message> conv = [user(1, "Count to three"), logi(2, "One, two, three!")];
      final RewardTarget t = resolveRewardTarget(activeMessages: conv);
      expect(t.found, isTrue);
      expect(t.message!.id, 2);
    });

    test("picks the latest Logi response, not an older one", () {
      final List<Message> conv = [user(1, "a"), logi(2, "first"), user(3, "b"), logi(4, "second")];
      expect(resolveRewardTarget(activeMessages: conv).message!.id, 4);
    });

    test("when the last message is the user's own, goes back to the latest Logi response", () {
      final List<Message> conv = [user(1, "a"), logi(2, "answer"), user(3, "hmm, wait")];
      expect(resolveRewardTarget(activeMessages: conv).message!.id, 2);
    });

    test("no Logi response yet: no target", () {
      final RewardTarget t = resolveRewardTarget(activeMessages: [user(1, "hello")]);
      expect(t.found, isFalse);
      expect(t.miss, RewardTargetMiss.noLogiResponse);
      expect(resolveRewardTarget(activeMessages: const []).miss, RewardTargetMiss.noLogiResponse);
    });

    test("does not fall back to an older reply when the latest one cannot be rewarded", () {
      final List<Message> generating = [user(1, "a"), logi(2, "old"), user(3, "b"), logi(4, "", changing: true)];
      expect(resolveRewardTarget(activeMessages: generating).miss, RewardTargetMiss.stillGenerating);
      final List<Message> empty = [user(1, "a"), logi(2, "old"), user(3, "b"), logi(4, "   ")];
      expect(resolveRewardTarget(activeMessages: empty).miss, RewardTargetMiss.emptyResponse);
      final List<Message> batch = [user(1, "a"), logi(2, "x${Config.batchMarker}y")];
      expect(resolveRewardTarget(activeMessages: batch).miss, RewardTargetMiss.unresolvedBatch);
    });

    test("editing an earlier user message rewards the Logi reply before that message", () {
      final List<Message> conv = [user(1, "a"), logi(2, "first"), user(3, "b"), logi(4, "second")];
      // Editing index 2 (user message 3) replaces it, so the praise follows message 2.
      expect(resolveRewardTarget(activeMessages: conv, editingIndex: 2).message!.id, 2);
    });

    test("each conversation resolves within its own messages", () {
      final List<Message> convA = [user(10, "a"), logi(11, "A reply")];
      final List<Message> convB = [user(20, "b"), logi(21, "B reply"), user(22, "more")];
      expect(resolveRewardTarget(activeMessages: convA).message!.id, 11);
      expect(resolveRewardTarget(activeMessages: convB).message!.id, 21);
    });
  });
}
