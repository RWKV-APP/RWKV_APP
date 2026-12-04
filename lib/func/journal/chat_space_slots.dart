// Project imports:
import 'package:zone/model/journal.dart';

/// The result of moving from one chat area to another.
final class ChatSpaceSwitch {
  final ChatSpace from;
  final ChatSpace to;

  /// The conversation that was open in [from] and is now parked in its slot.
  final int? parkedConversationId;

  /// The conversation to reopen in [to], or null for a fresh session.
  final int? restoreConversationId;

  const ChatSpaceSwitch({
    required this.from,
    required this.to,
    required this.parkedConversationId,
    required this.restoreConversationId,
  });

  bool get changed => from != to;
}

/// Keeps one "current conversation" slot per chat area.
///
/// Recurrent state in this runtime is rebuilt from a conversation's own text
/// (the full history is sent every turn and the native cache only reuses a
/// state whose token prefix is identical). So keeping each area on its own
/// conversation is what keeps their contexts from replacing each other.
final class ChatSpaceSlots {
  ChatSpace _active;
  final Map<ChatSpace, int?> _slots = {for (final ChatSpace s in ChatSpace.values) s: null};

  ChatSpaceSlots({ChatSpace initial = ChatSpace.chat}) : _active = initial;

  ChatSpace get active => _active;

  int? slotOf(ChatSpace space) => _slots[space];

  /// Remembers [conversationId] as the open conversation of the active area.
  void noteCurrent(int? conversationId) {
    _slots[_active] = conversationId;
  }

  /// Forgets a deleted conversation wherever it was parked.
  void forget(int conversationId) {
    for (final ChatSpace space in ChatSpace.values) {
      if (_slots[space] == conversationId) _slots[space] = null;
    }
  }

  /// Parks [currentConversationId] in the active slot and activates [next].
  ChatSpaceSwitch switchTo(ChatSpace next, {required int? currentConversationId}) {
    final ChatSpace from = _active;
    if (from == next) {
      _slots[from] = currentConversationId;
      return ChatSpaceSwitch(from: from, to: next, parkedConversationId: currentConversationId, restoreConversationId: currentConversationId);
    }
    _slots[from] = currentConversationId;
    _active = next;
    return ChatSpaceSwitch(from: from, to: next, parkedConversationId: currentConversationId, restoreConversationId: _slots[next]);
  }
}
