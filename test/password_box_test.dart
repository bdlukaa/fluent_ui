import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind, kPressTimeout;
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

void main() {
  testWidgets('PasswordBox shows reveal button in peek mode when focused', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        child: PasswordBox(controller: TextEditingController(text: 'password')),
      ),
    );

    await tester.tap(find.byType(PasswordBox));
    await tester.pumpAndSettle();

    expect(find.byIcon(FluentIcons.red_eye), findsOneWidget);
  });

  testWidgets('PasswordBox always shows reveal button in peekAlways mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        child: PasswordBox(
          controller: TextEditingController(text: 'password'),
          revealMode: PasswordRevealMode.peekAlways,
        ),
      ),
    );

    await tester.tap(find.byType(PasswordBox));
    await tester.pump();
    await tester.tapAt(Offset.zero);
    await tester.pump();

    expect(find.byIcon(FluentIcons.red_eye), findsOneWidget);
  });

  group('PasswordBox reveal button', () {
    // Touches have pointer events too, so each test runs with both.
    final kinds = ValueVariant({
      PointerDeviceKind.touch,
      PointerDeviceKind.mouse,
    });

    Future<TestGesture> pressRevealButton(WidgetTester tester) async {
      await tester.pumpWidget(wrapApp(child: const PasswordBox()));
      await tester.enterText(find.byType(PasswordBox), 'password');
      await tester.pumpAndSettle();

      final gesture = await tester.startGesture(
        tester.getCenter(find.byIcon(FluentIcons.red_eye)),
        kind: kinds.currentValue!,
      );
      await tester.pump(kPressTimeout);
      return gesture;
    }

    bool isObscured(WidgetTester tester) =>
        tester.widget<EditableText>(find.byType(EditableText)).obscureText;

    testWidgets('shows the password while it is pressed', (tester) async {
      final gesture = await pressRevealButton(tester);
      expect(isObscured(tester), isFalse);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(isObscured(tester), isTrue);
    }, variant: kinds);

    testWidgets('hides the password when released outside of the button', (
      tester,
    ) async {
      final gesture = await pressRevealButton(tester);
      expect(isObscured(tester), isFalse);

      await gesture.moveTo(Offset.zero);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(isObscured(tester), isTrue);
    }, variant: kinds);

    testWidgets('hides the password when the press is canceled', (
      tester,
    ) async {
      final gesture = await pressRevealButton(tester);
      expect(isObscured(tester), isFalse);

      await gesture.cancel();
      await tester.pumpAndSettle();
      expect(isObscured(tester), isTrue);
    }, variant: kinds);
  });

  testWidgets('PasswordBox does not dispose the focus node it was given', (
    tester,
  ) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(wrapApp(child: PasswordBox(focusNode: focusNode)));
    await tester.pumpWidget(wrapApp(child: const SizedBox()));

    // Throws if the focus node is already disposed.
    focusNode.addListener(() {});
  });

  testWidgets('PasswordBox disposes the focus node it created', (tester) async {
    await tester.pumpWidget(wrapApp(child: const PasswordBox()));
    final focusNode = tester.widget<TextBox>(find.byType(TextBox)).focusNode!;
    await tester.pumpWidget(wrapApp(child: const SizedBox()));

    expect(() => focusNode.addListener(() {}), throwsFlutterError);
  });

  testWidgets('PasswordBox shows placeholder when empty', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: const PasswordBox(
          placeholder: 'Enter password',
          revealMode: PasswordRevealMode.hidden,
        ),
      ),
    );

    expect(find.text('Enter password'), findsOneWidget);
  });

  testWidgets('PasswordBox calls onChanged when text changes', (tester) async {
    String? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: PasswordBox(
          onChanged: (value) => newValue = value,
          revealMode: PasswordRevealMode.hidden,
        ),
      ),
    );

    await tester.enterText(find.byType(PasswordBox), 'newpass');
    await tester.pump();

    expect(newValue, equals('newpass'));
  });

  testWidgets('PasswordBox is disabled when enabled is false', (tester) async {
    await tester.pumpWidget(
      wrapApp(child: const ScaffoldPage(content: PasswordBox(enabled: false))),
    );

    final textBox = tester.widget<PasswordBox>(find.byType(PasswordBox));
    expect(textBox.enabled, isFalse);

    await tester.tap(find.byType(PasswordBox));
    await tester.pump();

    expect(find.byIcon(FluentIcons.red_eye), findsNothing);
  });

  testWidgets('PasswordBox shows leading icon when provided', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: const ScaffoldPage(
          content: PasswordBox(
            leadingIcon: Icon(FluentIcons.password_field),
            revealMode: PasswordRevealMode.hidden,
          ),
        ),
      ),
    );

    expect(find.byIcon(FluentIcons.password_field), findsOneWidget);
  });

  group('text field semantics', () {
    testWidgets('enabled PasswordBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        const PasswordBox(),
        enabled: true,
      );
    });
    testWidgets('disabled PasswordBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        const PasswordBox(enabled: false),
        enabled: false,
      );
    });
    testWidgets('enabled PasswordFormBox', (tester) async {
      await expectTextFieldSemantics(tester, PasswordFormBox(), enabled: true);
    });
    testWidgets('disabled PasswordFormBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        PasswordFormBox(enabled: false),
        enabled: false,
      );
    });
  });
}
