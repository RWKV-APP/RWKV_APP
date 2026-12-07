part of 'p.dart';

/// Learning area, reward stars and the Training Journal.
///
/// Data collection only: nothing here changes model weights or what is sent
/// to the model. See docs/LEARNING_JOURNAL.md.
class _Journal {
  JournalDatabase? _db;
  JournalService? _service;
  String? _namespace;
  final ChatSpaceSlots _slots = ChatSpaceSlots();

  /// Bumped whenever the native state cache is cleared or a model is (re)loaded.
  int _stateEpoch = 0;

  /// The prompt string last sent to the runtime with SetPrompt.
  String? _lastRawPrompt;

  final Set<String> _hashing = <String>{};

  // ===========================================================================
  // StateProvider
  // ===========================================================================

  /// Which chat area the chat page is showing.
  late final space = qs(ChatSpace.chat);

  /// Composer star toggle. Metadata only; never part of the message.
  late final starArmed = qs(false);

  late final ready = qs(false);

  /// Reward annotations of the open conversation, by target message ID.
  late final rewards = qs<Map<int, List<RewardAnnotation>>>({});

  /// Target message IDs of the open conversation that have a "Save to Journal" example.
  late final savedTargets = qs<Set<int>>({});

  /// All journal examples, newest first (journal page).
  late final examples = qs<List<JournalExample>>([]);

  /// All reward annotations by target (journal page and export).
  late final allRewards = qs<Map<int, List<RewardAnnotation>>>({});

  /// The lesson parked when the user left Learning, if any.
  late final parkedLesson = qs<int?>(null);

  late final learningConversationIds = qs<Set<int>>({});
  late final learningConversations = qs<List<ConversationData>>([]);

  late final exporting = qs(false);
  late final exportIncludeExcluded = qs(false);

  // ===========================================================================
  // Provider
  // ===========================================================================

  late final inLearning = qp<bool>((ref) => ref.watch(space) == ChatSpace.learning);
}

/// Private methods
extension _$Journal on _Journal {
  Future<void> _init() async {
    final JournalDatabase db = JournalDatabase();
    _db = db;
    _service = JournalService(db);
    _namespace = await db.installNamespace();
    learningConversationIds.q = await db.conversationIdsIn(ChatSpace.learning);
    ready.q = true;
    P.conversation.currentCreatedAtUS.lv(_refreshMarks, fireImmediately: true);
    P.msg.msgNode.lv(_refreshMarks);
    unawaited(P.conversation.load());
  }

  Future<void> _close() async {
    final JournalDatabase? db = _db;
    if (db == null) return;
    _db = null;
    _service = null;
    ready.q = false;
    await db.close();
  }

  /// Removes Learning conversations from the ordinary conversation list.
  /// Also refreshes the Learning session list from the same rows.
  List<ConversationData> _filterChatConversations(List<ConversationData> all) {
    final Set<int> learning = learningConversationIds.q;
    learningConversations.q = [
      for (final ConversationData c in all)
        if (learning.contains(c.createdAtUS)) c,
    ];
    if (learning.isEmpty) return all;
    return [
      for (final ConversationData c in all)
        if (!learning.contains(c.createdAtUS)) c,
    ];
  }

  int get _conversationId => P.msg.msgNode.q.createAtInUS;

  Future<void> _refreshMarks() async {
    final JournalDatabase? db = _db;
    if (db == null) return;
    final int conversationId = _conversationId;
    final List<RewardAnnotation> list = await db.rewardsForConversation(conversationId);
    final Map<int, List<RewardAnnotation>> byTarget = {};
    for (final RewardAnnotation a in list) {
      byTarget[a.targetMessageId] = [...?byTarget[a.targetMessageId], a];
    }
    rewards.q = byTarget;
    savedTargets.q = await db.targetsWithExample(conversationId, JournalExampleType.sft);
  }

  void _noteSystemPrompt(String prompt) {
    _lastRawPrompt = prompt;
  }

  void _noteStatesCleared() {
    _stateEpoch++;
  }

  String _currentRawPrompt() {
    final String? last = _lastRawPrompt;
    if (last != null) return last;
    final String systemPrompt = P.preference.promptTemplate.formatedSystemPrompt().trim();
    if (systemPrompt.isEmpty) return "<EOD>";
    return "$systemPrompt\n\n";
  }

  String? _modelPath(FileInfo fileInfo) {
    try {
      if (fileInfo.fromLocalModelFile) return fileInfo.raw;
      return P.remote.locals(fileInfo).q.targetPath;
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, Object?>> _currentModelInfo() async {
    final FileInfo? fileInfo = P.rwkvModel.latest.q;
    if (P.albatrossRuntime.enabled.q) return {"name": "Albatross", "remote": true};
    if (fileInfo == null) return {};
    final String? path = _modelPath(fileInfo);
    final ({int size, int mtimeMs})? stamp = path == null ? null : await fileStamp(path);
    return {
      "name": fileInfo.name,
      "file_name": path == null ? fileInfo.fileName : basename(path),
      "path": path,
      "size": stamp?.size,
      "mtime_ms": stamp?.mtimeMs,
      "backend": fileInfo.backend?.name,
      "quantization": fileInfo.quantization,
      "catalog_sha256": fileInfo.sha256,
    };
  }

  Map<String, Object?> _currentSampling() {
    final args = P.rwkvParams.arguments;
    return {
      "preset": P.rwkvParams.decodeParamType.q.name,
      "temperature": args(Argument.temperature).q,
      "top_p": args(Argument.topP).q,
      "top_k": args(Argument.topK).q,
      "presence_penalty": args(Argument.presencePenalty).q,
      "frequency_penalty": args(Argument.frequencyPenalty).q,
      "penalty_decay": args(Argument.penaltyDecay).q,
      "max_length": args(Argument.maxLength).q,
      "thinking_mode": P.rwkvParams.thinkingMode.q.toString(),
    };
  }

  /// Called right before the chat asks the runtime for a response.
  void _recordGeneration({
    required int receiveId,
    required List<String> history,
    required int batchSize,
    bool multiRoute = false,
  }) {
    final int conversationId = _conversationId;
    final ChatSpace currentSpace = space.q;
    final List<Message> before = [
      for (final Message m in P.msg.list.q)
        if (m.id != receiveId && m.type == MessageType.text) m,
    ];
    final List<int?> ids = before.length == history.length ? [for (final Message m in before) m.id] : List<int?>.filled(history.length, null);
    final String rawPrompt = _currentRawPrompt();
    final Map<String, Object?> sampling = _currentSampling();
    final bool webSearch = P.chat.webSearchMode.q != WebSearchMode.off;
    final bool remote = P.albatrossRuntime.enabled.q;
    final int epoch = _stateEpoch;
    final String build = P.app.buildNumber.q;
    unawaited(() async {
      try {
        final JournalDatabase? db = _db;
        if (db == null) return;
        if (currentSpace == ChatSpace.learning) await _tagLearning(conversationId);
        final Map<String, Object?> model = await _currentModelInfo();
        final String path = (model["path"] as String?) ?? (model["file_name"] as String?) ?? "";
        await db.putGenerationRecord(
          GenerationRecord(
            messageId: receiveId,
            conversationId: conversationId,
            space: currentSpace,
            modelInput: history,
            modelInputMessageIds: ids,
            rawPrompt: rawPrompt,
            model: model,
            templateId: isLogiGguf(path) ? kLogiTemplateId : kDefaultTemplateId,
            tokenizerId: kTokenizerId,
            sampling: sampling,
            batchSize: batchSize,
            multiRoute: multiRoute,
            webSearch: webSearch,
            remoteRuntime: remote,
            stateEpoch: epoch,
            continuationCount: 0,
            createdAtMs: DateTime.now().millisecondsSinceEpoch,
            appBuild: build,
          ),
        );
      } catch (e) {
        qqe("journal: record generation failed: $e");
      }
    }());
  }

  /// Called when a paused response is resumed.
  void _noteContinuation(int messageId) {
    unawaited(() async {
      try {
        final JournalDatabase? db = _db;
        if (db == null) return;
        final GenerationRecord? record = await db.generationRecord(messageId);
        if (record == null) return;
        await db.putGenerationRecord(record.withContinuation());
      } catch (e) {
        qqe("journal: note continuation failed: $e");
      }
    }());
  }

  Future<void> _tagLearning(int conversationId) async {
    final JournalDatabase? db = _db;
    if (db == null) return;
    if (learningConversationIds.q.contains(conversationId)) return;
    learningConversationIds.q = {...learningConversationIds.q, conversationId};
    await db.tagConversation(conversationId, ChatSpace.learning, nowMs: DateTime.now().millisecondsSinceEpoch);
    unawaited(P.conversation.load());
  }

  List<Message> _ancestorsOf(Message target) {
    final MsgNode root = P.msg.msgNode.q;
    final MsgNode? node = root.findNodeByMsgId(target.id);
    final MsgNode? parent = node?.parent;
    if (parent == null) return const <Message>[];
    final List<int> ids = root.msgIdsFrom(parent).reversed.where((int id) => id != 0).toList();
    final Map<int, Message> pool = P.msg.pool.q;
    return [
      for (final int id in ids)
        if (pool[id] != null) pool[id]!,
    ];
  }

  String? _conversationTitle(int conversationId) {
    for (final ConversationData c in [...P.conversation.conversations.q, ...learningConversations.q]) {
      if (c.createdAtUS == conversationId) return c.title;
    }
    return null;
  }

  Future<JournalSnapshot> _snapshotFor(Message target) async {
    final JournalDatabase db = _db!;
    final int conversationId = _conversationId;
    final GenerationRecord? record = await db.generationRecord(target.id);
    final ChatSpace s = learningConversationIds.q.contains(conversationId) ? ChatSpace.learning : space.q;
    final JournalSnapshot snapshot = buildJournalSnapshot(
      space: s,
      conversationTitle: _conversationTitle(conversationId),
      target: target,
      ancestors: _ancestorsOf(target),
      record: record,
      newChatTemplate: P.preference.promptTemplate.newChatTemplate,
      currentRawPrompt: _currentRawPrompt(),
      currentModel: await _currentModelInfo(),
      currentSampling: _currentSampling(),
      siblingCount: P.msg.siblingCount(target),
      nowMs: DateTime.now().millisecondsSinceEpoch,
    );
    _ensureModelHash(snapshot.model);
    return snapshot;
  }

  /// Hashes the model file once in the background and caches it by path, size and mtime.
  void _ensureModelHash(Map<String, Object?> model) {
    final String? path = model["path"] as String?;
    final int? size = model["size"] as int?;
    final int? mtime = model["mtime_ms"] as int?;
    if (path == null || size == null || mtime == null) return;
    final String key = "$path|$size|$mtime";
    if (_hashing.contains(key)) return;
    _hashing.add(key);
    unawaited(() async {
      try {
        final JournalDatabase? db = _db;
        if (db == null) return;
        final String? cached = await db.modelHash(path: path, size: size, mtimeMs: mtime);
        if (cached != null) return;
        final String hash = await sha256OfFile(path);
        await _db?.putModelHash(path: path, size: size, mtimeMs: mtime, sha256: hash, nowMs: DateTime.now().millisecondsSinceEpoch);
      } catch (e) {
        qqe("journal: model hash failed: $e");
      } finally {
        _hashing.remove(key);
      }
    }());
  }

  /// Tags the open conversation as a Learning session before its first
  /// message is stored, so it never shows up in the ordinary list.
  void _noteSend() {
    if (space.q != ChatSpace.learning) return;
    unawaited(_tagLearning(_conversationId));
  }

  /// Captures what the star needs before the praise message is added.
  ({List<Message> before, int? editingIndex, int conversationId})? _capturePraise() {
    if (!starArmed.q) return null;
    if (P.msg.editingBotMessage.q) return null;
    return (before: [...P.msg.list.q], editingIndex: P.msg.editingOrRegeneratingIndex.q, conversationId: _conversationId);
  }

  /// After the praise message was stored: attach the reward to Logi's previous reply.
  Future<void> _applyPraise(({List<Message> before, int? editingIndex, int conversationId}) captured) async {
    final JournalService? service = _service;
    if (service == null) return;
    final Set<int> beforeIds = {for (final Message m in captured.before) m.id};
    Message? praise;
    for (final Message m in P.msg.list.q.reversed) {
      if (m.isMine && !beforeIds.contains(m.id)) {
        praise = m;
        break;
      }
    }
    if (praise == null) return;
    starArmed.q = false;
    try {
      final PraiseRewardOutcome outcome = await service.rewardFromPraise(
        conversationId: captured.conversationId,
        activeMessagesBeforeSend: captured.before,
        editingIndex: captured.editingIndex,
        praiseMessageId: praise.id,
        snapshotFor: _snapshotFor,
      );
      final RewardTargetMiss? miss = outcome.miss;
      if (miss == RewardTargetMiss.noLogiResponse) Alert.info(S.current.journal_no_reply_to_reward);
      if (miss != null && miss != RewardTargetMiss.noLogiResponse) Alert.info(S.current.journal_reply_not_rewardable);
      await _refreshMarks();
    } catch (e) {
      qqe("journal: praise reward failed: $e");
    }
  }

  Future<void> _loadConversation(ConversationData conversation) async {
    P.conversation.currentCreatedAtUS.q = conversation.createdAtUS;
    final MsgNode msgNode = P.conversation._buildMsgNodeFromConversation(conversation);
    await P.msg._loadMessages(msgNode.allMsgIdsFromRoot);
    P.msg.msgNode.q = msgNode;
    P.msg.ids.q = msgNode.latestMsgIdsWithoutRoot;
  }

  /// Switches the chat page between Chat and Learning, parking the open
  /// conversation of the area being left and restoring the other one.
  Future<void> _enterSpace(ChatSpace next, {bool restore = true}) async {
    if (space.q == next) {
      _slots.noteCurrent(P.msg.msgNode.q.isEmpty ? null : _conversationId);
      return;
    }
    if (P.rwkvGeneration.generating.q) await P.chat.onStopButtonPressed();
    final MsgNode current = P.msg.msgNode.q;
    final ChatSpaceSwitch sw = _slots.switchTo(next, currentConversationId: current.isEmpty ? null : current.createAtInUS);
    space.q = next;
    starArmed.q = false;
    parkedLesson.q = _slots.slotOf(ChatSpace.learning);
    if (!restore) return;
    final int? restoreId = sw.restoreConversationId;
    if (restoreId != null) {
      final ConversationData? conv = await P.app._db.findConvByCreateAtInUS(restoreId);
      if (conv != null) {
        await _loadConversation(conv);
        return;
      }
    }
    P.msg._clear();
    P.conversation.currentCreatedAtUS.q = P.msg.msgNode.q.createAtInUS;
  }

  /// Called by the conversation list: the tapped conversation decides the area.
  Future<void> _enterSpaceForConversation(int conversationId) async {
    final ChatSpace target = learningConversationIds.q.contains(conversationId) ? ChatSpace.learning : ChatSpace.chat;
    await _enterSpace(target, restore: false);
  }

  Map<int, List<RewardAnnotation>> _groupRewards(List<RewardAnnotation> list) {
    final Map<int, List<RewardAnnotation>> byTarget = {};
    for (final RewardAnnotation a in list) {
      byTarget[a.targetMessageId] = [...?byTarget[a.targetMessageId], a];
    }
    return byTarget;
  }
}

/// Public methods
extension $Journal on _Journal {
  bool get available => _service != null;

  // ---------------------------------------------------------------------------
  // Areas
  // ---------------------------------------------------------------------------

  /// Home "Chat" card. Coming back from Learning reopens the chat that was
  /// open before; otherwise a fresh conversation, as upstream.
  Future<void> openOrdinaryChat() async {
    if (space.q == ChatSpace.learning && _slots.slotOf(ChatSpace.chat) != null) {
      await _enterSpace(ChatSpace.chat);
      P.albatrossRuntime.disableExternalMode();
      push(.chat);
      return;
    }
    await _enterSpace(ChatSpace.chat, restore: false);
    P.albatrossRuntime.disableExternalMode();
    await P.chat.startNewChat();
    push(.chat);
  }

  Future<void> openLearningHub() async {
    await refreshLearning();
    push(.learning);
  }

  Future<void> refreshLearning() async {
    await P.conversation.load();
  }

  /// Starts a new Learning session. The native state cache is not cleared, so
  /// the ordinary Chat's cached context survives.
  Future<void> startLesson() async {
    await _enterSpace(ChatSpace.learning, restore: false);
    await P.chat.startNewChat();
    push(.chat);
  }

  /// Reopens the lesson that was open when the user left Learning.
  Future<void> continueLesson() async {
    await _enterSpace(ChatSpace.learning);
    push(.chat);
  }

  Future<void> openLesson(ConversationData conversation) async {
    await P.conversation.onTapInList(conversation);
  }

  Future<void> deleteLesson(BuildContext context, ConversationData conversation) async {
    final S s = S.of(context);
    final OkCancelResult result = await showOkCancelAlertDialog(
      context: context,
      title: s.journal_delete_lesson,
      message: s.journal_delete_lesson_message,
      okLabel: s.journal_delete,
      cancelLabel: s.journal_cancel,
      isDestructiveAction: true,
    );
    if (result != OkCancelResult.ok) return;
    if (!context.mounted) return;
    await P.conversation.onDeleteClicked(context, conversation);
    _slots.forget(conversation.createdAtUS);
    parkedLesson.q = _slots.slotOf(ChatSpace.learning);
    await _db?.untagConversation(conversation.createdAtUS);
    learningConversationIds.q = {...learningConversationIds.q}..remove(conversation.createdAtUS);
    await refreshLearning();
  }

  // ---------------------------------------------------------------------------
  // Stars
  // ---------------------------------------------------------------------------

  void toggleStar() {
    starArmed.q = !starArmed.q;
    P.app.hapticLight();
    if (starArmed.q) Alert.info(S.current.journal_star_on);
  }

  Future<void> onMessageStarTapped(Message msg) async {
    final JournalService? service = _service;
    if (service == null) return;
    P.app.hapticLight();
    try {
      final bool on = await service.toggleDirectReward(conversationId: _conversationId, target: msg, snapshotFor: _snapshotFor);
      await _refreshMarks();
      if (on) Alert.success(S.current.journal_rewarded);
      if (!on) Alert.info(S.current.journal_reward_removed);
    } catch (e) {
      qqe("journal: star failed: $e");
    }
  }

  /// Long-press menu on a Logi reply: Regenerate and Edit, then the journal
  /// actions. Rewarding lives on the star in the reply's footer.
  Future<void> showMessageMenu(
    BuildContext context,
    Message msg, {
    required int index,
    bool canEdit = true,
    bool journal = true,
  }) async {
    final S s = S.of(context);
    final bool withJournal = journal && _service != null;
    final List<RewardAnnotation> current = rewards.q[msg.id] ?? const <RewardAnnotation>[];
    final bool saved = savedTargets.q.contains(msg.id);
    final String? picked = await showIterumSheet<String>(
      context: context,
      items: [
        IterumSheetItem<String>(value: "regenerate", label: s.regenerate),
        if (canEdit) IterumSheetItem<String>(value: "edit_reply", label: s.edit),
        if (withJournal) ...[
          const IterumSheetItem<String>.divider(),
          IterumSheetItem<String>(value: "save", label: saved ? s.journal_already_saved : s.journal_save_to_journal),
          IterumSheetItem<String>(value: "open", label: s.journal_open_journal),
          if (current.isNotEmpty) IterumSheetItem<String>(value: "edit", label: s.journal_edit_reward),
        ],
      ],
    );
    if (picked == null) return;
    if (picked == "regenerate") return P.chat.onRegeneratePressed(index: index, preferredDemoType: .chat);
    if (picked == "edit_reply") return P.chat.onTapEditInBotMessageBubble(index: index);
    if (picked == "save") return saveToJournal(msg);
    if (picked == "open") return openJournal();
    if (!context.mounted) return;
    await editRewards(context, current);
  }

  Future<void> saveToJournal(Message msg) async {
    final JournalService? service = _service;
    if (service == null) return;
    if (rewardableMiss(msg) != null) {
      Alert.info(S.current.journal_reply_not_rewardable);
      return;
    }
    try {
      final ({JournalExample example, bool created}) r = await service.saveExchange(
        conversationId: _conversationId,
        target: msg,
        snapshotFor: _snapshotFor,
      );
      await _refreshMarks();
      if (r.created) Alert.success(S.current.journal_saved);
      if (!r.created) Alert.info(S.current.journal_already_saved);
    } catch (e) {
      qqe("journal: save failed: $e");
    }
  }

  /// Edits value and reason of the annotations on one reply (newest first).
  Future<void> editRewards(BuildContext context, List<RewardAnnotation> annotations) async {
    final JournalService? service = _service;
    if (service == null || annotations.isEmpty) return;
    final S s = S.of(context);
    final RewardAnnotation a = annotations.last;
    final List<String>? res = await showTextInputDialog(
      context: context,
      title: s.journal_edit_reward,
      okLabel: s.journal_save,
      cancelLabel: s.journal_cancel,
      textFields: [
        DialogTextField(
          initialText: a.value.toString(),
          hintText: s.journal_reward_value,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          validator: (String? v) => double.tryParse((v ?? "").trim()) == null ? s.journal_invalid_number : null,
        ),
        DialogTextField(initialText: a.reason ?? "", hintText: s.journal_reason),
      ],
    );
    if (res == null || res.isEmpty) return;
    await service.editReward(a.id, value: double.parse(res[0].trim()), reason: res.length > 1 ? res[1] : null);
    await _refreshMarks();
    await refreshJournal();
    Alert.success(s.journal_changes_saved);
  }

  // ---------------------------------------------------------------------------
  // Journal
  // ---------------------------------------------------------------------------

  Future<void> openJournal() async {
    await refreshJournal();
    push(.journal);
  }

  Future<void> refreshJournal() async {
    final JournalService? service = _service;
    if (service == null) return;
    examples.q = await service.allExamples();
    allRewards.q = _groupRewards(await service.db.allRewards());
  }

  Future<void> setIncluded(JournalExample e, bool included) async {
    await _service?.setIncluded(e.id, included);
    await refreshJournal();
  }

  /// Returns whether the entry was deleted.
  Future<bool> deleteExample(BuildContext context, JournalExample e) async {
    final S s = S.of(context);
    final OkCancelResult result = await showOkCancelAlertDialog(
      context: context,
      title: s.journal_delete_example,
      message: s.journal_delete_example_message,
      okLabel: s.journal_delete,
      cancelLabel: s.journal_cancel,
      isDestructiveAction: true,
    );
    if (result != OkCancelResult.ok) return false;
    await _service?.deleteExample(e.id);
    await refreshJournal();
    await _refreshMarks();
    return true;
  }

  Future<void> openEditor(BuildContext context, JournalExample e) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext _) => JournalExampleEditor(example: e),
    );
  }

  /// Saves the editor's fields. Returns false when the reward value is not a number.
  Future<bool> saveEdits(
    JournalExample e, {
    required String corrected,
    required String rewardValue,
    required String reason,
    required String chosen,
    required String rejected,
    required String note,
  }) async {
    final String rv = rewardValue.trim();
    final double? value = rv.isEmpty ? null : double.tryParse(rv);
    if (rv.isNotEmpty && value == null) {
      Alert.warning(S.current.journal_invalid_number);
      return false;
    }
    await _service?.editExample(
      e.id,
      correctedResponse: corrected,
      rewardValue: value,
      clearRewardValue: value == null,
      rewardReason: reason,
      chosen: e.type == JournalExampleType.preference ? chosen : null,
      rejected: e.type == JournalExampleType.preference ? rejected : null,
      note: note,
    );
    await refreshJournal();
    Alert.success(S.current.journal_changes_saved);
    return true;
  }

  Future<void> makePreference(JournalExample e) async {
    final JournalService? service = _service;
    if (service == null) return;
    await service.preferenceFrom(e.id);
    await refreshJournal();
    Alert.success(S.current.journal_changes_saved);
  }

  // ---------------------------------------------------------------------------
  // Export
  // ---------------------------------------------------------------------------

  Future<void> showExportSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (BuildContext _) => const JournalExportSheet(),
    );
  }

  Future<List<File>?> _writeExportFiles() async {
    final JournalService? service = _service;
    final String? namespace = _namespace;
    if (service == null || namespace == null) return null;
    await refreshJournal();
    final List<JournalExample> list = examples.q;
    final Map<String, String> hashes = {};
    for (final JournalExample e in list) {
      final Map<String, Object?> m = e.snapshot.model;
      final String? path = m["path"] as String?;
      final int? size = m["size"] as int?;
      final int? mtime = m["mtime_ms"] as int?;
      if (path == null || size == null || mtime == null) continue;
      final String? h = await service.db.modelHash(path: path, size: size, mtimeMs: mtime);
      if (h != null) hashes[modelHashKey(m)] = h;
      if (h == null) _ensureModelHash(m);
    }
    final DateTime now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, "0");
    final String base = "logi-journal-${now.year}${two(now.month)}${two(now.day)}-${two(now.hour)}${two(now.minute)}${two(now.second)}";
    final JournalExportBundle bundle = buildJournalExport(
      examples: list,
      rewardsByTarget: allRewards.q,
      namespace: namespace,
      includeExcluded: exportIncludeExcluded.q,
      app: {
        "name": "RWKV Glitter",
        "application_id": "com.ruya.rwkvglitter",
        "version": P.app.version.q,
        "build_number": P.app.buildNumber.q,
        "platform": Platform.operatingSystem,
      },
      exportedAt: now.toUtc(),
      modelHashes: hashes,
      fileBaseName: base,
    );
    if (bundle.lines.isEmpty) {
      Alert.info(S.current.journal_export_empty);
      return null;
    }
    final Directory tempDir = await getTemporaryDirectory();
    final File jsonl = File(join(tempDir.path, "$base.jsonl"));
    final File manifest = File(join(tempDir.path, "$base.manifest.json"));
    final File transcript = File(join(tempDir.path, "$base.md"));
    await jsonl.writeAsString(bundle.jsonl, encoding: utf8);
    await manifest.writeAsString(bundle.manifestJson, encoding: utf8);
    await transcript.writeAsString(bundle.transcript, encoding: utf8);
    return [jsonl, manifest, transcript];
  }

  Future<void> exportShare() async {
    if (exporting.q) return;
    exporting.q = true;
    try {
      final List<File>? files = await _writeExportFiles();
      if (files == null) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile(files[0].path, mimeType: "application/jsonl"),
            XFile(files[1].path, mimeType: "application/json"),
            XFile(files[2].path, mimeType: "text/markdown"),
          ],
          subject: S.current.journal_training_journal,
          title: S.current.journal_training_journal,
        ),
      );
    } catch (e) {
      qqe("journal: export failed: $e");
      Alert.error(S.current.journal_export_failed);
    } finally {
      exporting.q = false;
    }
  }

  Future<void> exportToFolder() async {
    if (exporting.q) return;
    exporting.q = true;
    try {
      final List<File>? files = await _writeExportFiles();
      if (files == null) return;
      final (String, String)? target = await P.remote._pickExportDirectory();
      if (target == null) return;
      final (String targetDirectory, String displayDirectory) = target;
      for (final File file in files) {
        final String fileName = basename(file.path);
        if (P.remote._isAndroidDocumentTreeTarget(targetDirectory)) {
          await P.remote._exportFileToAndroidDocumentTree(sourceFile: file, targetDirectory: targetDirectory, fileName: fileName);
          continue;
        }
        await P.remote._copyFileForExport(sourceFile: file, targetFile: File(join(targetDirectory, fileName)));
      }
      Alert.success("${S.current.journal_exported}\n\n$displayDirectory");
    } catch (e) {
      qqe("journal: export failed: $e");
      Alert.error(S.current.journal_export_failed);
    } finally {
      exporting.q = false;
    }
  }
}
