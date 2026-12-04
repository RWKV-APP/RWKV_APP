import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/journal.dart';
import 'package:zone/store/p.dart';

void main() {
  testWidgets('journal actions stay visible while scrolling and typing', (tester) async {
    const screen = Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = screen;
    tester.view.viewPadding = const FakeViewPadding(bottom: 24);
    tester.view.padding = const FakeViewPadding(bottom: 24);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: const [S.delegate],
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => P.journal.openEditor(context, _example),
                child: const Text('Open entry'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open entry'));
    await tester.pumpAndSettle();

    final preference = find.widgetWithText(TextButton, S.current.journal_make_preference);
    final cancel = find.widgetWithText(TextButton, S.current.journal_cancel);
    final save = find.widgetWithText(FilledButton, S.current.journal_save);
    final actions = [preference, cancel, save];
    for (final action in actions) {
      expect(tester.getRect(action).bottom, lessThanOrEqualTo(screen.height - 24));
      expect(action.hitTestable(), findsOneWidget);
    }

    final reply = find.byType(SelectableText);
    final originalPosition = tester.getTopLeft(reply);
    final savePosition = tester.getTopLeft(save);
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(reply).dy, lessThan(originalPosition.dy));
    expect(tester.getTopLeft(save), savePosition);

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    tester.view.padding = const FakeViewPadding();
    await tester.pumpAndSettle();
    for (final action in actions) {
      expect(tester.getRect(action).bottom, lessThanOrEqualTo(screen.height - 300));
      expect(action.hitTestable(), findsOneWidget);
    }

    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect(save, findsNothing);
  });
}

final _example = JournalExample(
  id: 'reward-example',
  type: .reward,
  targetMessageId: 2,
  conversationId: 1,
  included: true,
  autoCreated: true,
  edited: false,
  snapshot: JournalSnapshot.fromJson({
    'context': List.generate(30, (index) => {'role': index.isEven ? 'user' : 'assistant', 'content': 'Turn $index'}),
    'original_response': 'I do not know.',
  }),
  correctedResponse: null,
  rewardValue: 1,
  rewardReason: null,
  chosen: null,
  rejected: null,
  note: null,
  createdAtMs: 0,
  updatedAtMs: 0,
);
