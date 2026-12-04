// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/journal/chat_space_slots.dart';
import 'package:zone/model/journal.dart';

void main() {
  group("ChatSpaceSlots", () {
    test("Learning and Chat keep separate current conversations", () {
      final ChatSpaceSlots slots = ChatSpaceSlots();
      slots.noteCurrent(100); // ordinary chat conversation open

      final ChatSpaceSwitch toLearning = slots.switchTo(ChatSpace.learning, currentConversationId: 100);
      expect(toLearning.changed, isTrue);
      expect(toLearning.parkedConversationId, 100);
      expect(toLearning.restoreConversationId, isNull, reason: "first visit starts a fresh Learning session");
      slots.noteCurrent(200); // a lesson is open

      final ChatSpaceSwitch backToChat = slots.switchTo(ChatSpace.chat, currentConversationId: 200);
      expect(backToChat.restoreConversationId, 100, reason: "Chat gets its own conversation back");
      expect(slots.slotOf(ChatSpace.learning), 200);

      final ChatSpaceSwitch again = slots.switchTo(ChatSpace.learning, currentConversationId: 100);
      expect(again.restoreConversationId, 200, reason: "Learning gets its lesson back");
      expect(slots.slotOf(ChatSpace.chat), 100);
    });

    test("switching back and forth many times never swaps or loses slots", () {
      final ChatSpaceSlots slots = ChatSpaceSlots();
      int chatConv = 1;
      int learningConv = 2;
      slots.noteCurrent(chatConv);
      for (int i = 0; i < 10; i++) {
        final ChatSpaceSwitch a = slots.switchTo(ChatSpace.learning, currentConversationId: chatConv);
        expect(a.restoreConversationId, i == 0 ? isNull : learningConv);
        slots.noteCurrent(learningConv);
        final ChatSpaceSwitch b = slots.switchTo(ChatSpace.chat, currentConversationId: learningConv);
        expect(b.restoreConversationId, chatConv);
        chatConv += 10;
        learningConv += 10;
        slots.noteCurrent(chatConv);
        slots.switchTo(ChatSpace.learning, currentConversationId: chatConv);
        slots.noteCurrent(learningConv);
        slots.switchTo(ChatSpace.chat, currentConversationId: learningConv);
      }
      expect(slots.slotOf(ChatSpace.chat), chatConv);
      expect(slots.slotOf(ChatSpace.learning), learningConv);
    });

    test("same-area switch is a no-op and forget clears a deleted conversation", () {
      final ChatSpaceSlots slots = ChatSpaceSlots();
      final ChatSpaceSwitch same = slots.switchTo(ChatSpace.chat, currentConversationId: 5);
      expect(same.changed, isFalse);
      slots.switchTo(ChatSpace.learning, currentConversationId: 5);
      slots.forget(5);
      expect(slots.slotOf(ChatSpace.chat), isNull);
    });
  });
}
