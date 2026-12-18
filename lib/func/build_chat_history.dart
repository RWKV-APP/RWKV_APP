// Project imports:
import 'package:zone/model/message.dart';
import 'package:zone/model/message_type.dart';

/// An empty Fast tag may disappear when an answer becomes chat history.
/// The normalized prefix needs a separate evaluation only if the user continues.
bool shouldDeferReplyPrefill(Message reply) {
  if (reply.isMine || reply.type != .text || reply.changing || reply.paused) return false;
  if (!reply.content.startsWith('<think></think>')) return false;
  return reply.getHistoryContent() != reply.content;
}

/// Only for the private, zero-length warm-up request. A completed turn in
/// the standard text template includes the separator before the next User.
String assistantTextForPrefill(Message message, {required bool useFastTurnCache}) {
  final history = message.getHistoryContent();
  if (!useFastTurnCache ||
      message.type != MessageType.text ||
      message.isMine ||
      message.changing ||
      message.paused ||
      history != message.content ||
      !history.startsWith('<think></think>') ||
      history.length == '<think></think>'.length) {
    return history;
  }
  return '$history\n\n';
}

List<String> buildChatHistory({
  required Iterable<Message> messages,
  required String newChatTemplate,
  int? excludedMessageId,
}) {
  final textMessages = <Message>[];
  for (final Message msg in messages) {
    if (msg.type != MessageType.text) continue;
    if (excludedMessageId != null && msg.id == excludedMessageId) continue;
    textMessages.add(msg);
  }

  if (textMessages.isEmpty) return <String>[];

  if (textMessages.length == 1) {
    final template = newChatTemplate.trim();
    if (template.isNotEmpty) {
      return template.split("\n\n").where((String entry) => entry.isNotEmpty).toList();
    }
  }

  final result = <String>[];
  for (int i = 0; i < textMessages.length; i = i + 2) {
    final userMsg = textMessages[i];
    final botMsg = i + 1 < textMessages.length ? textMessages[i + 1] : null;

    final userContent = userMsg.getContentForHistoryWithRef(botMsg?.reference);
    result.add(userContent);

    if (botMsg == null) continue;

    result.add(botMsg.getHistoryContent());
  }

  return result;
}
