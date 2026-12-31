import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('AutoSuggestBox basics testing', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: AutoSuggestBox(
          items: [
            AutoSuggestBoxItem<String>(label: 'One', value: 'one'),
            AutoSuggestBoxItem<String>(label: 'Two', value: 'two'),
            AutoSuggestBoxItem<String>(label: 'Three', value: 'three'),
          ],
          leadingIcon: const Icon(FluentIcons.number),
          placeholder: 'Numbers',
        ),
      ),
    );
    expect(find.text('Numbers'), findsOneWidget);
    expect(find.byIcon(FluentIcons.number), findsOneWidget);
    expect(find.text('One'), findsNothing);
    expect(find.text('Two'), findsNothing);
    expect(find.text('Three'), findsNothing);
  });

  testWidgets('AutoSuggestBox popupDirection defaults to below', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        child: AutoSuggestBox<String>(
          items: [AutoSuggestBoxItem<String>(label: 'One', value: 'one')],
        ),
      ),
    );

    final box = tester.widget<AutoSuggestBox<String>>(
      find.byType(AutoSuggestBox<String>),
    );
    expect(box.popupDirection, PopupDirection.below);
  });

  testWidgets('AutoSuggestBox accepts custom popupDirection', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: AutoSuggestBox<String>(
          popupDirection: PopupDirection.auto,
          items: [AutoSuggestBoxItem<String>(label: 'One', value: 'one')],
        ),
      ),
    );

    final box = tester.widget<AutoSuggestBox<String>>(
      find.byType(AutoSuggestBox<String>),
    );
    expect(box.popupDirection, PopupDirection.auto);
  });

  testWidgets(
    'AutoSuggestBox positions overlay above when PopupDirection.above',
    (tester) async {
      await tester.pumpWidget(
        wrapApp(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: AutoSuggestBox<String>(
              popupDirection: PopupDirection.above,
              items: [AutoSuggestBoxItem<String>(label: 'One', value: 'one')],
            ),
          ),
        ),
      );

      final box = tester.widget<AutoSuggestBox<String>>(
        find.byType(AutoSuggestBox<String>),
      );
      expect(box.popupDirection, PopupDirection.above);

      await tester.enterText(find.byType(TextBox), 'o');
      await tester.pumpAndSettle();
      // The text box's selection handles are followers too, so only look
      // inside the AutoSuggestBox.
      final followerFinder = find.descendant(
        of: find.byType(AutoSuggestBox<String>),
        matching: find.byType(CompositedTransformFollower),
      );
      expect(followerFinder, findsOneWidget);
      final follower = tester.widget<CompositedTransformFollower>(
        followerFinder,
      );
      expect(follower.offset.dy, lessThan(0));
      expect(
        tester.widget<Acrylic>(find.byType(Acrylic)).luminosityAlpha,
        0.85,
      );
    },
  );

  testWidgets('AutoSuggestBox keyboard selection uses the updated items', (
    tester,
  ) async {
    var items = [
      AutoSuggestBoxItem<String>(label: 'Apple', value: 'apple'),
      AutoSuggestBoxItem<String>(label: 'Avocado', value: 'avocado'),
    ];
    late StateSetter setItems;
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      wrapApp(
        child: StatefulBuilder(
          builder: (context, setState) {
            setItems = setState;
            return Column(
              children: [
                AutoSuggestBox<String>(controller: controller, items: items),
              ],
            );
          },
        ),
      ),
    );

    await tester.enterText(find.byType(TextBox), 'a');
    await tester.pumpAndSettle();

    // The items are replaced while the text stays the same, for example
    // when suggestions are fetched after the user typed.
    setItems(() {
      items = [AutoSuggestBoxItem<String>(label: 'Banana', value: 'banana')];
    });
    await tester.pumpAndSettle();
    expect(find.text('Banana'), findsOneWidget);
    expect(find.text('Apple'), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(controller.text, 'Banana');
  });

  testWidgets('AutoSuggestBox leaves candidate navigation to the IME', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    final highlighted = <String>[];
    await tester.pumpWidget(
      wrapApp(
        child: Column(
          children: [
            AutoSuggestBox<String>(
              controller: controller,
              items: [
                for (final text in ['你好', '你们'])
                  AutoSuggestBoxItem<String>(
                    label: text,
                    value: text,
                    onFocusChange: (focused) {
                      if (focused) highlighted.add(text);
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
    await tester.showKeyboard(find.byType(EditableText));
    const marked = TextEditingValue(
      text: '你',
      selection: TextSelection.collapsed(offset: 1),
      composing: TextRange(start: 0, end: 1),
    );
    tester.testTextInput.updateEditingValue(marked);
    await tester.pumpAndSettle();
    expect(find.text('你好'), findsOneWidget);

    for (final key in [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowUp,
      LogicalKeyboardKey.escape,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      expect(highlighted, isEmpty);
      expect(controller.value, marked);
      expect(find.text('你好'), findsOneWidget);
    }

    // A commit can clear the composing range without changing the text.
    tester.testTextInput.updateEditingValue(
      marked.copyWith(composing: TextRange.empty),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(highlighted, ['你好']);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('你好'), findsNothing);
  });

  testWidgets(
    'AutoSuggestBox keeps the keyboard selection when rebuilt with equal items',
    (tester) async {
      List<AutoSuggestBoxItem<String>> buildItems() => [
        AutoSuggestBoxItem<String>(label: 'One', value: 'one'),
        AutoSuggestBoxItem<String>(label: 'Two', value: 'two'),
      ];
      var items = buildItems();
      late StateSetter setItems;
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        wrapApp(
          child: StatefulBuilder(
            builder: (context, setState) {
              setItems = setState;
              return Column(
                children: [
                  AutoSuggestBox<String>(controller: controller, items: items),
                ],
              );
            },
          ),
        ),
      );

      await tester.enterText(find.byType(TextBox), 'o');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();

      // A parent rebuild creates new item objects with the same values.
      setItems(() => items = buildItems());
      await tester.pumpAndSettle();

      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(controller.text, 'Two');
    },
  );

  testWidgets('AutoSuggestBox renders TextBox', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: AutoSuggestBox<String>(
          items: [AutoSuggestBoxItem<String>(label: 'One', value: 'one')],
        ),
      ),
    );

    expect(find.byType(TextBox), findsOneWidget);
  });

  testWidgets('AutoSuggestBox renders TextFormBox when validator provided', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        child: AutoSuggestBox<String>.form(
          items: [AutoSuggestBoxItem<String>(label: 'One', value: 'one')],
          validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
        ),
      ),
    );

    expect(find.byType(TextFormBox), findsOneWidget);
  });

  group('text field semantics', () {
    final items = [AutoSuggestBoxItem<String>(value: 'a', label: 'a')];
    testWidgets('enabled AutoSuggestBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        AutoSuggestBox<String>(items: items),
        enabled: true,
      );
    });
    testWidgets('disabled AutoSuggestBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        AutoSuggestBox<String>(items: items, enabled: false),
        enabled: false,
      );
    });
    testWidgets('enabled AutoSuggestBox.form', (tester) async {
      await expectTextFieldSemantics(
        tester,
        AutoSuggestBox<String>.form(items: items),
        enabled: true,
      );
    });
    testWidgets('disabled AutoSuggestBox.form', (tester) async {
      await expectTextFieldSemantics(
        tester,
        AutoSuggestBox<String>.form(items: items, enabled: false),
        enabled: false,
      );
    });
  });
}
