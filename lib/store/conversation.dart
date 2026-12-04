part of 'p.dart';

class _Conversation {
  // ===========================================================================
  // Static
  // ===========================================================================

  static final _conversationColors = [
    for (int i = 0; i < 12; i++) HSLColor.fromAHSL(1.0, 30.0 * i, 0.4, 0.7).toColor(),
  ];

  static final _invalidExportFileNameChars = RegExp(r'[<>:"/\\|?*]');
  static final _blankExportFileNameChars = RegExp(r'\s+');
  static final _trailingExportFileNameChars = RegExp(r'[. ]+$');
  static const _maxExportFileNameBaseBytes = 120;
  static const _fallbackExportFileNameBase = 'conversation';

  // ===========================================================================
  // StateProvider
  // ===========================================================================

  final conversations = qs<List<ConversationData>>([]);

  final currentCreatedAtUS = qs<int?>(null);

  final interactingCreatedAtUS = qs<int?>(null);

  // 批量选择相关状态
  final isBatchMode = qs(false);
  final selectedConversations = qs<Set<int>>({});
}

/// Private methods
extension _$Conversation on _Conversation {
  Future<void> _init() async {
    await load();
    P.msg.msgNode.lv(_onMsgNodeChanged, fireImmediately: true);
  }

  Future<void> _onMsgNodeChanged() async {
    qq;
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;

    final createAtUS = P.msg.msgNode.q.createAtInUS;
    if (currentCreatedAtUS.q == createAtUS) {
      return;
    }
    currentCreatedAtUS.q = createAtUS;
  }

  Future<void> _syncNode() async {
    qq;
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;

    final msgNode = P.msg.msgNode.q;
    final db = P.app._db;

    if (msgNode.isEmpty) {
      qqw("msgNode is empty, skip upsert");
      return;
    }

    await db.upsertConv(msgNode);
    await load();
  }

  Future<Set<int>> _getAllMsgIdsFromConv(int createAtInUS) async {
    final db = P.app._db;
    final msgDataList = await db.findConvByCreateAtInUS(createAtInUS);
    if (msgDataList == null) return {};
    final msgNode = MsgNode.fromJson(msgDataList.data, createAtInUS: createAtInUS);
    final ids = msgNode.allMsgIdsFromRoot;
    return ids;
  }

  MsgNode _buildMsgNodeFromConversation(ConversationData conversation) {
    return MsgNode.fromJson(
      conversation.data,
      createAtInUS: conversation.createdAtUS,
    );
  }

  Future<bool> _deleteConversationByCreatedAtUS(int createdAtUS) async {
    final db = P.app._db;
    final allRelatedMsgIds = await _getAllMsgIdsFromConv(createdAtUS);
    final success = await db.deleteConv(createdAtUS);
    if (!success) {
      return false;
    }
    await db.deleteMsgsByCreateAtInUS(allRelatedMsgIds);
    P.session._forgetConversation(createdAtUS);
    return true;
  }

  void _clearLoadedConversationState() {
    P.msg.ids.q = [];
    P.msg.msgNode.q = MsgNode(0);
    P.msg._clear();
  }

  void _clearCurrentConversationIfDeleted(Iterable<int> deletedConversationIds) {
    final currentConversationId = currentCreatedAtUS.q;
    if (currentConversationId == null) {
      return;
    }
    if (!deletedConversationIds.contains(currentConversationId)) {
      return;
    }

    _clearLoadedConversationState();
    currentCreatedAtUS.q = null;
  }

  void _resetBatchSelection() {
    isBatchMode.q = false;
    selectedConversations.q = {};
  }

  List<Message> _orderMessagesFromNode(MsgNode msgNode, List<Message> messages) {
    final orderedMessages = <Message>[];
    final messageMap = {
      for (final msg in messages) msg.id: msg,
    };

    void traverseNode(MsgNode node) {
      final message = messageMap[node.id];
      if (message != null) {
        orderedMessages.add(message);
      }
      for (final child in node.children) {
        traverseNode(child);
      }
    }

    traverseNode(msgNode);
    return orderedMessages;
  }

  String _formatConversationExportTime(S s, int? timeUS) {
    if (timeUS == null) {
      return s.unknown;
    }

    final dateTime = DateTime.fromMicrosecondsSinceEpoch(timeUS);
    final year = dateTime.year;
    final month = dateTime.month.toString().padLeft(2, '0');
    final day = dateTime.day.toString().padLeft(2, '0');
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final second = dateTime.second.toString().padLeft(2, '0');
    return '$year-$month-$day $hour:$minute:$second';
  }

  String _buildConversationExportContent({
    required S s,
    required ConversationData conversation,
    required List<Message> orderedMessages,
  }) {
    final buffer = StringBuffer()
      ..writeln(s.export_title)
      ..writeln()
      ..writeln(conversation.title)
      ..writeln()
      ..writeln('${s.created_at}: ${_formatConversationExportTime(s, conversation.createdAtUS)}')
      ..writeln()
      ..writeln('${s.updated_at}: ${_formatConversationExportTime(s, conversation.updatedAtUS)}')
      ..writeln()
      ..writeln('${s.message_content}:')
      ..writeln();

    for (final message in orderedMessages) {
      final speaker = message.isMine ? s.user : s.assistant;
      buffer
        ..writeln(speaker)
        ..writeln()
        ..writeln(message.content)
        ..writeln();
    }

    return buffer.toString().replaceAll(Config.batchMarker + "<", Config.batchMarker + "\n<").replaceAll(Config.batchMarker, "");
  }

  String _stripUserMessageTail(String content) {
    return content.split(Config.userMsgModifierSep).first.trim();
  }

  String _firstBatchUserPrompt(List<Message> orderedMessages) {
    for (final message in orderedMessages) {
      if (!message.isMine) continue;
      if (message.type != MessageType.text) continue;

      final content = _stripUserMessageTail(message.content);
      if (!getIsBatch(content)) continue;

      final prompt = content.split(Config.batchMarker).first.trim();
      if (prompt.isEmpty) continue;
      return prompt;
    }
    return "";
  }

  String _truncateExportFileNameBase(String value) {
    if (utf8.encode(value).length <= _Conversation._maxExportFileNameBaseBytes) {
      return value;
    }

    final buffer = StringBuffer();
    int bytes = 0;
    for (final rune in value.runes) {
      final char = String.fromCharCode(rune);
      final charBytes = utf8.encode(char).length;
      if (bytes + charBytes > _Conversation._maxExportFileNameBaseBytes) break;
      buffer.write(char);
      bytes += charBytes;
    }

    final truncated = buffer.toString().trimRight();
    if (truncated.isEmpty) {
      return _Conversation._fallbackExportFileNameBase;
    }
    return truncated;
  }

  String _sanitizeConversationExportFileNameBase(String value) {
    final sanitized = value
        .replaceAll(_Conversation._invalidExportFileNameChars, '_')
        .replaceAll(_Conversation._blankExportFileNameChars, ' ')
        .replaceAll(_Conversation._trailingExportFileNameChars, '')
        .trim();
    if (sanitized.isEmpty) {
      return _Conversation._fallbackExportFileNameBase;
    }
    return _truncateExportFileNameBase(sanitized);
  }

  String _buildConversationExportFileNameBase({
    required ConversationData conversation,
    required List<Message> orderedMessages,
  }) {
    final firstBatchUserPrompt = _firstBatchUserPrompt(orderedMessages);
    if (firstBatchUserPrompt.isNotEmpty) {
      return _sanitizeConversationExportFileNameBase(firstBatchUserPrompt);
    }
    return _sanitizeConversationExportFileNameBase(conversation.title);
  }

  String _buildConversationExportFileName({
    required ConversationData conversation,
    required List<Message> orderedMessages,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileNameBase = _buildConversationExportFileNameBase(
      conversation: conversation,
      orderedMessages: orderedMessages,
    );
    return '${fileNameBase}_$timestamp.txt';
  }

  Future<File> _writeConversationExportFile({
    required ConversationData conversation,
    required List<Message> orderedMessages,
    required String content,
  }) async {
    final tempDir = await getTemporaryDirectory();
    final fileName = _buildConversationExportFileName(
      conversation: conversation,
      orderedMessages: orderedMessages,
    );
    final file = File(join(tempDir.path, fileName));
    await file.writeAsString(content, encoding: utf8);
    return file;
  }

  bool _shouldSaveConversationExportFile() {
    if (Platform.isWindows) return true;
    if (Platform.isMacOS) return true;
    if (Platform.isLinux) return true;
    return false;
  }

  String _ensureConversationExportTxtPath(String targetPath) {
    if (extension(targetPath).isNotEmpty) {
      return targetPath;
    }
    return '$targetPath.txt';
  }

  Future<void> _saveConversationExportFile({
    required ConversationData conversation,
    required List<Message> orderedMessages,
    required String content,
  }) async {
    final fileName = _buildConversationExportFileName(
      conversation: conversation,
      orderedMessages: orderedMessages,
    );
    final targetPath = await file_picker.FilePicker.saveFile(
      dialogTitle: S.current.export_conversation_to_txt,
      fileName: fileName,
      type: file_picker.FileType.custom,
      allowedExtensions: const ['txt'],
      lockParentWindow: true,
    );
    if (targetPath == null) {
      return;
    }

    final outputPath = _ensureConversationExportTxtPath(targetPath);
    await File(outputPath).writeAsString(content, encoding: utf8);
    Alert.success("${S.current.export_success}\n\n$outputPath");
  }

  Future<void> _shareConversationExportFile({
    required ConversationData conversation,
    required List<Message> orderedMessages,
    required String content,
  }) async {
    final file = await _writeConversationExportFile(
      conversation: conversation,
      orderedMessages: orderedMessages,
      content: content,
    );
    final xFile = XFile(file.path, mimeType: 'text/plain');
    await SharePlus.instance.share(
      ShareParams(
        files: [xFile],
        subject: conversation.title,
        title: conversation.title,
      ),
    );
  }

  bool _shouldUseMessageForCurrentConvSubtitle(Message message) {
    if (message.isMine) return false;
    if (message.type != MessageType.text) return false;

    final messages = P.msg.list.q.where((msg) => msg.type == MessageType.text).toList();
    if (messages.length < 2) return false;
    if (messages.length > 2) return false;

    final botMessage = messages[1];
    return botMessage.id == message.id;
  }
}

/// Public methods
extension $Conversation on _Conversation {
  Future<void> load() async {
    try {
      final db = P.app._db;
      final list = await db.convPage();
      conversations.q = P.journal._filterChatConversations(list);
    } catch (e) {
      qqe(e);
      Sentry.captureException(e, stackTrace: StackTrace.current);
    }
  }

  Color getConversationColor(int timestamp) {
    final index = timestamp % _Conversation._conversationColors.length;
    return _Conversation._conversationColors[index];
  }

  Future<void> onTapInList(ConversationData conversation) async {
    qq;
    await P.journal._enterSpaceForConversation(conversation.createdAtUS);
    currentCreatedAtUS.q = conversation.createdAtUS;
    // Pager.toggle();
    final msgNode = _buildMsgNodeFromConversation(conversation);
    final ids = msgNode.latestMsgIdsWithoutRoot;
    final allIds = msgNode.allMsgIdsFromRoot;
    await P.msg._loadMessages(allIds);
    P.msg.msgNode.q = msgNode;
    P.msg.ids.q = ids;
    final containsWebDemo = allIds.any((int id) => P.msg.pool.q[id]?.runningMode == "web_demo");
    if (containsWebDemo && !Platform.isAndroid && !Platform.isIOS) {
      P.webDemo.hydrateFromCurrentConversation(force: true);
      push(.webDemo);
      return;
    }
    push(.chat);
  }

  Future<void> onDeleteClicked(BuildContext context, ConversationData conversation) async {
    qq;
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;

    final createAtInUS = conversation.createdAtUS;
    final success = await _deleteConversationByCreatedAtUS(createAtInUS);
    if (!success) {
      qqe('delete conversation failed: $createAtInUS');
      return;
    }

    await load();
    _clearCurrentConversationIfDeleted({createAtInUS});
  }

  Future<void> onRenameClicked(BuildContext context, ConversationData conversation) async {
    qq;
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;

    final s = S.of(context);
    final currentTitle = conversation.title;
    final initialText = currentTitle.length > Config.maxTitleLength ? currentTitle.substring(0, Config.maxTitleLength) : currentTitle;
    final res = await showTextInputDialog(
      context: context,
      title: s.rename,
      textFields: [
        DialogTextField(
          initialText: initialText,
          hintText: s.please_enter_conversation_name,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return s.conversation_name_cannot_be_empty;
            }
            if (value.length > Config.maxTitleLength) {
              return s.conversation_name_cannot_be_longer_than_30_characters(Config.maxTitleLength);
            }
            return null;
          },
          maxLength: Config.maxTitleLength,
        ),
      ],
    );

    if (res == null || res.isEmpty) {
      return;
    }

    final db = P.app._db;
    final newTitle = res[0];
    final success = await db.updateConv(conversation.createdAtUS, title: newTitle);
    if (!success) return;
    await P.conversation.load();
  }

  Future<void> updateCurrentConvSubtitle(String subtitle, {bool force = false}) async {
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;
    final currentConversationId = currentCreatedAtUS.q;
    if (currentConversationId == null) {
      return;
    }

    final conversation = conversations.q.firstWhereOrNull((item) => item.createdAtUS == currentConversationId);
    if (conversation == null) return;
    if (!force && (conversation.subtitle?.length ?? 0) > 100) {
      return;
    }
    if (conversation.subtitle == subtitle) {
      return;
    }

    try {
      await P.app._db.updateConv(currentConversationId, subtitle: subtitle);
      await load();
    } catch (e, stackTrace) {
      qqe('update conversation subtitle failed: $e');
      Sentry.captureException(e, stackTrace: stackTrace);
    }
  }

  Future<void> updateCurrentConvSubtitleFromResponseContent(String content, {int? selectedBatch, bool force = false}) async {
    final subtitle = buildConversationSubtitleFromResponseContent(content, selectedBatch: selectedBatch);
    if (subtitle.isEmpty) return;
    await updateCurrentConvSubtitle(subtitle, force: force);
  }

  Future<void> updateCurrentConvSubtitleFromMessage(Message message, {int? selectedBatch, String? contentOverride}) async {
    if (!_shouldUseMessageForCurrentConvSubtitle(message)) return;

    final content = contentOverride != null && contentOverride.isNotEmpty ? contentOverride : message.content;
    await updateCurrentConvSubtitleFromResponseContent(content, selectedBatch: selectedBatch, force: true);
  }

  /// 将 conversation 导出为 .txt 文件
  ///
  /// 文件格式如下
  ///
  /// Title
  ///
  /// 创建时间: 2025-01-01 12:00:00
  ///
  /// 更新时间: 2025-01-01 12:00:00
  ///
  /// 消息内容
  ///
  /// 直接使用 ConversationData 转成的 [MsgNode] 的 [MsgNode.allMsgIdsFromRoot] 作为要获取的消息
  ///
  /// 然后根据这些 ID 查询消息
  ///
  /// 渲染消息的格式为:
  ///
  /// User:
  ///
  /// context
  ///
  /// Assistant:
  ///
  /// context
  Future<void> onExportClicked(BuildContext context, ConversationData conversation) async {
    qq;
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;
    final s = S.of(context);

    try {
      final msgNode = _buildMsgNodeFromConversation(conversation);
      final allMsgIds = msgNode.allMsgIdsFromRoot;
      if (allMsgIds.isEmpty) {
        Alert.warning(s.no_message_to_export);
        return;
      }

      final db = P.app._db;
      final messages = await db.getMessagesByIds(allMsgIds);
      final orderedMessages = _orderMessagesFromNode(msgNode, messages);
      if (orderedMessages.isEmpty) {
        Alert.warning(s.no_message_to_export);
        return;
      }

      final content = _buildConversationExportContent(
        s: s,
        conversation: conversation,
        orderedMessages: orderedMessages,
      );
      if (_shouldSaveConversationExportFile()) {
        await _saveConversationExportFile(
          conversation: conversation,
          orderedMessages: orderedMessages,
          content: content,
        );
        return;
      }

      await _shareConversationExportFile(
        conversation: conversation,
        orderedMessages: orderedMessages,
        content: content,
      );
    } catch (e, stackTrace) {
      qqe("Export conversation failed: $e");
      Sentry.captureException(e, stackTrace: stackTrace);
      Alert.error(s.export_conversation_failed);
    }
  }

  // 批量选择相关方法
  void toggleBatchMode() {
    qq;
    if (isBatchMode.q) {
      _resetBatchSelection();
      return;
    }

    isBatchMode.q = true;
  }

  void toggleConversationSelection(int createdAtUS) {
    qq;
    final selected = Set<int>.from(selectedConversations.q);
    if (selected.contains(createdAtUS)) {
      selected.remove(createdAtUS);
    } else {
      selected.add(createdAtUS);
    }
    selectedConversations.q = selected;
  }

  void selectAllConversations() {
    qq;
    final allIds = conversations.q.map((c) => c.createdAtUS).toSet();
    selectedConversations.q = allIds;
  }

  void clearSelection() {
    qq;
    selectedConversations.q = {};
  }

  bool isConversationSelected(int createdAtUS) {
    return selectedConversations.q.contains(createdAtUS);
  }

  Future<void> deleteSelectedConversations(BuildContext context) async {
    qq;
    if (P.rwkvContext.inTTSTranslateOrSee.q) return;

    final s = S.of(context);
    final selectedIds = Set<int>.from(selectedConversations.q);

    if (selectedIds.isEmpty) return;

    final result = await showOkCancelAlertDialog(
      context: context,
      title: s.delete_conversation,
      message: s.delete_conversations_message(selectedIds.length),
      okLabel: s.delete,
      cancelLabel: s.cancel,
      isDestructiveAction: true,
    );

    if (result != OkCancelResult.ok) return;

    try {
      for (final createdAtUS in selectedIds) {
        final success = await _deleteConversationByCreatedAtUS(createdAtUS);
        if (!success) {
          throw StateError('delete conversation failed: $createdAtUS');
        }
      }

      await load();
      _clearCurrentConversationIfDeleted(selectedIds);
      _resetBatchSelection();
    } catch (e, stackTrace) {
      qqe("Batch delete conversations failed: $e");
      Sentry.captureException(e, stackTrace: stackTrace);
      Alert.error(s.delete_conversations_failed);
    }
  }
}
