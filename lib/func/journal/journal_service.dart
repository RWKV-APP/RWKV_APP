// Project imports:
import 'package:zone/db/journal_db.dart';
import 'package:zone/func/journal/journal_ids.dart';
import 'package:zone/func/journal/reward_target.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/model/message.dart';

/// Builds a snapshot for a target Logi message. Supplied by the app store
/// (which knows the current conversation, model and prompt) or by tests.
typedef JournalSnapshotFactory = Future<JournalSnapshot> Function(Message target);

/// Result of a praise send while the star toggle was on.
final class PraiseRewardOutcome {
  final RewardAnnotation? annotation;
  final RewardTargetMiss? miss;
  final bool created;

  const PraiseRewardOutcome({this.annotation, this.miss, this.created = false});
}

/// Journal and reward logic on top of [JournalDatabase]. No Flutter, no
/// global state, so it runs in plain unit tests.
final class JournalService {
  final JournalDatabase db;
  final int Function() _clock;

  JournalService(this.db, {int Function()? clock}) : _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch);

  int now() => _clock();

  // ---------------------------------------------------------------------------
  // Rewards
  // ---------------------------------------------------------------------------

  /// Attaches a reward from a praise message to the Logi response it follows.
  ///
  /// Call after the praise message has been stored, with the active branch as
  /// it was before the praise was added. The praise message ID becomes the
  /// reward's source, so sending it twice (or retrying) cannot add a second
  /// reward for the same pair.
  Future<PraiseRewardOutcome> rewardFromPraise({
    required int conversationId,
    required List<Message> activeMessagesBeforeSend,
    required int praiseMessageId,
    int? editingIndex,
    double value = kDefaultRewardValue,
    required JournalSnapshotFactory snapshotFor,
  }) async {
    final RewardTarget target = resolveRewardTarget(activeMessages: activeMessagesBeforeSend, editingIndex: editingIndex);
    final Message? msg = target.message;
    if (msg == null) return PraiseRewardOutcome(miss: target.miss);
    final int t = now();
    final ({RewardAnnotation annotation, bool created}) stored = await db.insertRewardIfAbsent(
      RewardAnnotation(
        id: uuidV4(),
        conversationId: conversationId,
        targetMessageId: msg.id,
        sourceKind: RewardSourceKind.praise,
        sourceMessageId: praiseMessageId,
        value: value,
        reason: null,
        createdAtMs: t,
        updatedAtMs: t,
      ),
    );
    await _ensureRewardExample(conversationId: conversationId, target: msg, snapshotFor: snapshotFor);
    return PraiseRewardOutcome(annotation: stored.annotation, created: stored.created);
  }

  /// Star on a message. An empty star adds a direct reward; a filled star
  /// (any reward, from praise or direct) removes the reply's rewards, so the
  /// star is a plain on/off switch and never stacks. Returns whether the
  /// reply is rewarded afterwards.
  Future<bool> toggleDirectReward({
    required int conversationId,
    required Message target,
    required JournalSnapshotFactory snapshotFor,
    double value = kDefaultRewardValue,
  }) async {
    final List<RewardAnnotation> existing = await db.rewardsForTarget(target.id);
    if (existing.isNotEmpty) {
      for (final RewardAnnotation a in existing) {
        await removeReward(a.id);
      }
      return false;
    }
    if (rewardableMiss(target) != null) return false;
    final int t = now();
    await db.insertRewardIfAbsent(
      RewardAnnotation(
        id: uuidV4(),
        conversationId: conversationId,
        targetMessageId: target.id,
        sourceKind: RewardSourceKind.direct,
        sourceMessageId: null,
        value: value,
        reason: null,
        createdAtMs: t,
        updatedAtMs: t,
      ),
    );
    await _ensureRewardExample(conversationId: conversationId, target: target, snapshotFor: snapshotFor);
    return true;
  }

  Future<void> editReward(String id, {required double value, String? reason}) async {
    final String? cleaned = (reason == null || reason.trim().isEmpty) ? null : reason.trim();
    await db.updateReward(id, value: value, reason: cleaned, nowMs: now());
  }

  /// Removes one annotation. When the response has no rewards left, the
  /// reward example that the reward created is removed too, unless it was
  /// edited in the journal, in which case it is kept but excluded.
  Future<void> removeReward(String id) async {
    final RewardAnnotation? a = await db.reward(id);
    if (a == null) return;
    await db.deleteReward(id);
    final List<RewardAnnotation> left = await db.rewardsForTarget(a.targetMessageId);
    if (left.isNotEmpty) return;
    final JournalExample? ex = await db.exampleFor(a.targetMessageId, JournalExampleType.reward);
    if (ex == null) return;
    if (ex.autoCreated && !ex.edited) {
      await db.deleteExample(ex.id);
      return;
    }
    await db.updateExample(ex.copyWith(included: false, updatedAtMs: now()));
  }

  Future<List<RewardAnnotation>> rewardsFor(int targetMessageId) => db.rewardsForTarget(targetMessageId);

  /// The value a trainer sees: the example's own value if set in the journal,
  /// otherwise the largest annotation value. Several praises never add up.
  static double? effectiveRewardValue(JournalExample example, List<RewardAnnotation> annotations) {
    if (example.rewardValue != null) return example.rewardValue;
    if (annotations.isEmpty) return null;
    double best = annotations.first.value;
    for (final RewardAnnotation a in annotations) {
      if (a.value > best) best = a.value;
    }
    return best;
  }

  Future<void> _ensureRewardExample({
    required int conversationId,
    required Message target,
    required JournalSnapshotFactory snapshotFor,
  }) async {
    final JournalExample? existing = await db.exampleFor(target.id, JournalExampleType.reward);
    if (existing != null) return;
    final JournalSnapshot snapshot = await snapshotFor(target);
    final int t = now();
    await db.insertExampleIfAbsent(
      JournalExample(
        id: uuidV4(),
        type: JournalExampleType.reward,
        targetMessageId: target.id,
        conversationId: conversationId,
        included: true,
        autoCreated: true,
        edited: false,
        snapshot: snapshot,
        correctedResponse: null,
        rewardValue: null,
        rewardReason: null,
        chosen: null,
        rejected: null,
        note: null,
        createdAtMs: t,
        updatedAtMs: t,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Examples
  // ---------------------------------------------------------------------------

  /// "Save to Journal": a snapshot of the exchange as an SFT example. Saving
  /// the same response again returns the existing example.
  Future<({JournalExample example, bool created})> saveExchange({
    required int conversationId,
    required Message target,
    required JournalSnapshotFactory snapshotFor,
  }) async {
    final JournalExample? existing = await db.exampleFor(target.id, JournalExampleType.sft);
    if (existing != null) return (example: existing, created: false);
    final JournalSnapshot snapshot = await snapshotFor(target);
    final int t = now();
    return db.insertExampleIfAbsent(
      JournalExample(
        id: uuidV4(),
        type: JournalExampleType.sft,
        targetMessageId: target.id,
        conversationId: conversationId,
        included: true,
        autoCreated: false,
        edited: false,
        snapshot: snapshot,
        correctedResponse: null,
        rewardValue: null,
        rewardReason: null,
        chosen: null,
        rejected: null,
        note: null,
        createdAtMs: t,
        updatedAtMs: t,
      ),
    );
  }

  /// Creates (or returns) a preference example for the same response, using
  /// the source example's snapshot. Chosen defaults to the correction, rejected
  /// to Logi's original response.
  Future<({JournalExample example, bool created})> preferenceFrom(String exampleId) async {
    final JournalExample? source = await db.example(exampleId);
    if (source == null) throw StateError("example $exampleId not found");
    final JournalExample? existing = await db.exampleFor(source.targetMessageId, JournalExampleType.preference);
    if (existing != null) return (example: existing, created: false);
    final int t = now();
    final String? corrected = source.correctedResponse;
    return db.insertExampleIfAbsent(
      JournalExample(
        id: uuidV4(),
        type: JournalExampleType.preference,
        targetMessageId: source.targetMessageId,
        conversationId: source.conversationId,
        included: true,
        autoCreated: false,
        edited: false,
        snapshot: source.snapshot,
        correctedResponse: null,
        rewardValue: null,
        rewardReason: null,
        chosen: (corrected != null && corrected.trim().isNotEmpty) ? corrected : null,
        rejected: source.snapshot.originalResponse,
        note: null,
        createdAtMs: t,
        updatedAtMs: t,
      ),
    );
  }

  Future<void> setIncluded(String exampleId, bool included) async {
    final JournalExample? e = await db.example(exampleId);
    if (e == null) return;
    await db.updateExample(e.copyWith(included: included, updatedAtMs: now()));
  }

  /// Saves journal edits. Empty strings clear a field. The original chat is
  /// never touched; only this journal copy changes.
  Future<JournalExample?> editExample(
    String exampleId, {
    String? correctedResponse,
    double? rewardValue,
    bool clearRewardValue = false,
    String? rewardReason,
    String? chosen,
    String? rejected,
    String? note,
  }) async {
    final JournalExample? e = await db.example(exampleId);
    if (e == null) return null;
    bool blank(String? s) => s != null && s.trim().isEmpty;
    final JournalExample next = e.copyWith(
      edited: true,
      correctedResponse: blank(correctedResponse) ? null : correctedResponse,
      clearCorrectedResponse: blank(correctedResponse),
      rewardValue: rewardValue,
      clearRewardValue: clearRewardValue,
      rewardReason: blank(rewardReason) ? null : rewardReason,
      clearRewardReason: blank(rewardReason),
      chosen: blank(chosen) ? null : chosen,
      clearChosen: blank(chosen),
      rejected: blank(rejected) ? null : rejected,
      clearRejected: blank(rejected),
      note: blank(note) ? null : note,
      clearNote: blank(note),
      updatedAtMs: now(),
    );
    await db.updateExample(next);
    return next;
  }

  Future<void> deleteExample(String exampleId) => db.deleteExample(exampleId);

  Future<List<JournalExample>> allExamples() => db.allExamples();
}
