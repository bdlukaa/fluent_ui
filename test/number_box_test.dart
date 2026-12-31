import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

import 'app_test.dart';

void main() {
  testWidgets('NumberBox renders with initial value', (tester) async {
    await tester.pumpWidget(
      wrapApp(child: NumberBox<int>(value: 42, onChanged: (value) {})),
    );

    expect(find.text('42'), findsOneWidget);
  });

  testWidgets('NumberBox updates value when text changes', (tester) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 10,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.enterText(find.byType(TextBox), '20');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(newValue, equals(20));
  });

  testWidgets('NumberBox shows clear button when focused', (tester) async {
    await tester.pumpWidget(
      wrapApp(child: NumberBox<int>(value: 5, onChanged: (value) {})),
    );

    await tester.tap(find.byType(TextBox));
    await tester.pump();

    expect(find.byIcon(FluentIcons.clear), findsOneWidget);
  });

  testWidgets('NumberBox clears value when clear button is pressed', (
    tester,
  ) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 15,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.tap(find.byType(NumberBox<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(FluentIcons.clear));
    await tester.pumpAndSettle();

    expect(newValue, isNull);
    expect(find.text('15'), findsNothing);
  });

  testWidgets(
    'NumberBox shows increment and decrement buttons in inline mode',
    (tester) async {
      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<int>(
            value: 0,
            onChanged: (value) {},
            mode: SpinButtonPlacementMode.inline,
          ),
        ),
      );

      expect(find.byIcon(FluentIcons.chevron_up), findsOneWidget);
      expect(find.byIcon(FluentIcons.chevron_down), findsOneWidget);
    },
  );

  testWidgets('NumberBox increments value when increment button is pressed', (
    tester,
  ) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 0,
          onChanged: (value) {
            newValue = value;
          },
          mode: SpinButtonPlacementMode.inline,
        ),
      ),
    );

    await tester.tap(find.byIcon(FluentIcons.chevron_up));
    await tester.pumpAndSettle();

    expect(newValue, equals(1));
  });

  testWidgets('NumberBox decrements value when decrement button is pressed', (
    tester,
  ) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 0,
          onChanged: (value) {
            newValue = value;
          },
          mode: SpinButtonPlacementMode.inline,
        ),
      ),
    );

    await tester.tap(find.byIcon(FluentIcons.chevron_down));
    await tester.pumpAndSettle();

    expect(newValue, equals(-1));
  });

  testWidgets('NumberBox respects min value', (tester) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 5,
          min: 0,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.enterText(find.byType(TextBox), '-5');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(newValue, equals(0));
  });

  testWidgets('NumberBox respects max value', (tester) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 5,
          max: 10,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.enterText(find.byType(TextBox), '15');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(newValue, equals(10));
  });

  testWidgets('NumberBox evaluates expressions when allowExpressions is true', (
    tester,
  ) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 1,
          allowExpressions: true,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.enterText(find.byType(TextBox), '2+3');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(newValue, equals(5));
  });

  testWidgets('NumberBox responds to keyboard arrow keys', (tester) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 0,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.tap(find.byType(TextBox));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();

    expect(newValue, equals(1));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();

    expect(newValue, equals(0));
  });

  testWidgets('NumberBox responds to page up/down keys', (tester) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 0,
          largeChange: 5,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    await tester.tap(find.byType(TextBox));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.pageUp);
    await tester.pump();

    expect(newValue, equals(5));

    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    await tester.pump();

    expect(newValue, equals(0));
  });

  testWidgets('NumberBox responds to mouse wheel scroll', (tester) async {
    int? newValue;
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 0,
          onChanged: (value) {
            newValue = value;
          },
        ),
      ),
    );

    final numberBoxFinder = find.byType(NumberBox<int>);
    await tester.tap(numberBoxFinder);
    await tester.pumpAndSettle();

    final box = tester.getRect(numberBoxFinder);
    final center = box.center;

    await tester.sendEventToBinding(
      PointerScrollEvent(position: center, scrollDelta: const Offset(0, -10)),
    );

    await tester.pumpAndSettle();

    expect(newValue, equals(1));

    await tester.sendEventToBinding(
      PointerScrollEvent(position: center, scrollDelta: const Offset(0, 10)),
    );
    await tester.pumpAndSettle();

    expect(newValue, equals(0));
  });

  testWidgets('NumberBox formats double values with specified precision', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(
        child: ScaffoldPage(
          content: NumberBox<double>(
            value: 3.14159,
            precision: 2,
            onChanged: (value) {},
          ),
        ),
      ),
    );

    expect(find.text('3.14'), findsOneWidget);
  });

  testWidgets('NumberBox shows placeholder when value is null', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: null,
          placeholder: 'Enter a number',
          onChanged: (value) {},
        ),
      ),
    );

    expect(find.text('Enter a number'), findsOneWidget);
  });

  testWidgets('NumberBox shows leading icon when provided', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: NumberBox<int>(
          value: 0,
          leadingIcon: const Icon(FluentIcons.number_field),
          onChanged: (value) {},
        ),
      ),
    );

    expect(find.byIcon(FluentIcons.number_field), findsOneWidget);
  });

  group('NumberBox with custom format and parse functions', () {
    testWidgets('NumberBox displays formatted value with custom format', (
      tester,
    ) async {
      final currencyFormat = NumberFormat.currency(symbol: r'$');

      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<double>(
            value: 1234.56,
            format: (number) =>
                number == null ? null : currencyFormat.format(number),
            parse: (text) {
              try {
                return currencyFormat.parse(text).toDouble();
              } catch (_) {
                return null;
              }
            },
            onChanged: (value) {},
          ),
        ),
      );

      // The value should be formatted as currency
      expect(find.textContaining(r'$'), findsOneWidget);
      expect(find.textContaining('1,234'), findsOneWidget);
    });

    testWidgets('NumberBox increments correctly with custom parse function', (
      tester,
    ) async {
      double? newValue;
      final currencyFormat = NumberFormat.currency(symbol: r'$');

      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<double>(
            value: 100,
            format: (number) =>
                number == null ? null : currencyFormat.format(number),
            parse: (text) {
              try {
                return currencyFormat.parse(text).toDouble();
              } catch (_) {
                return null;
              }
            },
            mode: SpinButtonPlacementMode.inline,
            onChanged: (value) {
              newValue = value;
            },
          ),
        ),
      );

      await tester.tap(find.byIcon(FluentIcons.chevron_up));
      await tester.pumpAndSettle();

      expect(newValue, equals(101.0));
    });

    testWidgets('NumberBox decrements correctly with custom parse function', (
      tester,
    ) async {
      double? newValue;
      final currencyFormat = NumberFormat.currency(symbol: r'$');

      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<double>(
            value: 100,
            format: (number) =>
                number == null ? null : currencyFormat.format(number),
            parse: (text) {
              try {
                return currencyFormat.parse(text).toDouble();
              } catch (_) {
                return null;
              }
            },
            mode: SpinButtonPlacementMode.inline,
            onChanged: (value) {
              newValue = value;
            },
          ),
        ),
      );

      await tester.tap(find.byIcon(FluentIcons.chevron_down));
      await tester.pumpAndSettle();

      expect(newValue, equals(99.0));
    });

    testWidgets(
      'NumberBox handles keyboard arrows with custom parse function',
      (tester) async {
        double? newValue;
        final currencyFormat = NumberFormat.currency(symbol: r'$');

        await tester.pumpWidget(
          wrapApp(
            child: NumberBox<double>(
              value: 50,
              format: (number) =>
                  number == null ? null : currencyFormat.format(number),
              parse: (text) {
                try {
                  return currencyFormat.parse(text).toDouble();
                } catch (_) {
                  return null;
                }
              },
              onChanged: (value) {
                newValue = value;
              },
            ),
          ),
        );

        await tester.tap(find.byType(TextBox));
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pump();

        expect(newValue, equals(51.0));

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();

        expect(newValue, equals(50.0));
      },
    );

    testWidgets('NumberBox handles page up/down with custom parse function', (
      tester,
    ) async {
      double? newValue;
      final currencyFormat = NumberFormat.currency(symbol: r'$');

      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<double>(
            value: 100,
            largeChange: 50,
            format: (number) =>
                number == null ? null : currencyFormat.format(number),
            parse: (text) {
              try {
                return currencyFormat.parse(text).toDouble();
              } catch (_) {
                return null;
              }
            },
            onChanged: (value) {
              newValue = value;
            },
          ),
        ),
      );

      await tester.tap(find.byType(TextBox));
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.pageUp);
      await tester.pump();

      expect(newValue, equals(150.0));

      await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
      await tester.pump();

      expect(newValue, equals(100.0));
    });

    testWidgets('NumberBox handles mouse scroll with custom parse function', (
      tester,
    ) async {
      double? newValue;
      final currencyFormat = NumberFormat.currency(symbol: r'$');

      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<double>(
            value: 200,
            format: (number) =>
                number == null ? null : currencyFormat.format(number),
            parse: (text) {
              try {
                return currencyFormat.parse(text).toDouble();
              } catch (_) {
                return null;
              }
            },
            onChanged: (value) {
              newValue = value;
            },
          ),
        ),
      );

      final numberBoxFinder = find.byType(NumberBox<double>);
      await tester.tap(numberBoxFinder);
      await tester.pumpAndSettle();

      final box = tester.getRect(numberBoxFinder);
      final center = box.center;

      await tester.sendEventToBinding(
        PointerScrollEvent(position: center, scrollDelta: const Offset(0, -10)),
      );
      await tester.pumpAndSettle();

      expect(newValue, equals(201.0));

      await tester.sendEventToBinding(
        PointerScrollEvent(position: center, scrollDelta: const Offset(0, 10)),
      );
      await tester.pumpAndSettle();

      expect(newValue, equals(200.0));
    });

    testWidgets('NumberBox respects min/max with custom parse function', (
      tester,
    ) async {
      double? newValue;
      final currencyFormat = NumberFormat.currency(symbol: r'$');

      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<double>(
            value: 50,
            min: 0,
            max: 100,
            format: (number) =>
                number == null ? null : currencyFormat.format(number),
            parse: (text) {
              try {
                return currencyFormat.parse(text).toDouble();
              } catch (_) {
                return null;
              }
            },
            mode: SpinButtonPlacementMode.inline,
            onChanged: (value) {
              newValue = value;
            },
          ),
        ),
      );

      // Try to exceed max
      await tester.enterText(find.byType(TextBox), r'$150.00');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(newValue, equals(100.0));

      // Try to go below min
      await tester.enterText(find.byType(TextBox), r'-$50.00');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(newValue, equals(0.0));
    });

    testWidgets(
      'NumberBox with thousand separators formats and parses correctly',
      (tester) async {
        int? newValue;
        final numberFormat = NumberFormat('#,###');

        await tester.pumpWidget(
          wrapApp(
            child: NumberBox<int>(
              value: 1000000,
              format: (number) =>
                  number == null ? null : numberFormat.format(number),
              parse: (text) {
                try {
                  return numberFormat.parse(text).toInt();
                } catch (_) {
                  return null;
                }
              },
              mode: SpinButtonPlacementMode.inline,
              onChanged: (value) {
                newValue = value;
              },
            ),
          ),
        );

        // Should display with thousand separators
        expect(find.text('1,000,000'), findsOneWidget);

        // Increment should work
        await tester.tap(find.byIcon(FluentIcons.chevron_up));
        await tester.pumpAndSettle();

        expect(newValue, equals(1000001));
      },
    );
  });

  group('NumberBox interval (hold-to-repeat) tests', () {
    testWidgets('NumberBox auto-increments when spin button is held', (
      tester,
    ) async {
      int? newValue;
      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<int>(
            value: 0,
            onChanged: (value) {
              newValue = value;
            },
            mode: SpinButtonPlacementMode.inline,
          ),
        ),
      );

      // Press and hold the increment button
      final gesture = await tester.startGesture(
        tester.getCenter(find.byIcon(FluentIcons.chevron_up)),
      );

      // First increment fires immediately on pointer down
      await tester.pump();
      expect(newValue, equals(1));

      // After one interval, should auto-increment again
      await tester.pump(const Duration(milliseconds: 100));
      expect(newValue, equals(2));

      // After another interval
      await tester.pump(const Duration(milliseconds: 100));
      expect(newValue, equals(3));

      // Release the button
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets(
      'NumberBox auto-decrements when decrement spin button is held',
      (tester) async {
        int? newValue;
        await tester.pumpWidget(
          wrapApp(
            child: NumberBox<int>(
              value: 10,
              onChanged: (value) {
                newValue = value;
              },
              mode: SpinButtonPlacementMode.inline,
            ),
          ),
        );

        // Press and hold the decrement button
        final gesture = await tester.startGesture(
          tester.getCenter(find.byIcon(FluentIcons.chevron_down)),
        );

        // First decrement fires immediately on pointer down
        await tester.pump();
        expect(newValue, equals(9));

        // After one interval, should auto-decrement again
        await tester.pump(const Duration(milliseconds: 100));
        expect(newValue, equals(8));

        // Release the button
        await gesture.up();
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'NumberBox stops auto-incrementing when spin button is released',
      (tester) async {
        int? newValue;
        await tester.pumpWidget(
          wrapApp(
            child: NumberBox<int>(
              value: 0,
              onChanged: (value) {
                newValue = value;
              },
              mode: SpinButtonPlacementMode.inline,
            ),
          ),
        );

        final gesture = await tester.startGesture(
          tester.getCenter(find.byIcon(FluentIcons.chevron_up)),
        );

        await tester.pump();
        expect(newValue, equals(1));

        await tester.pump(const Duration(milliseconds: 100));
        expect(newValue, equals(2));

        // Release the button
        await gesture.up();
        await tester.pumpAndSettle();

        // After release, value should not change further
        final valueAfterRelease = newValue;
        await tester.pump(const Duration(milliseconds: 300));
        expect(newValue, equals(valueAfterRelease));
      },
    );

    testWidgets('NumberBox uses smallChange step during auto-repeat', (
      tester,
    ) async {
      int? newValue;
      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<int>(
            value: 0,
            smallChange: 5,
            onChanged: (value) {
              newValue = value;
            },
            mode: SpinButtonPlacementMode.inline,
          ),
        ),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byIcon(FluentIcons.chevron_up)),
      );

      // Each step should be 5 (smallChange)
      await tester.pump();
      expect(newValue, equals(5));

      await tester.pump(const Duration(milliseconds: 100));
      expect(newValue, equals(10));

      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('NumberBox does not auto-repeat when interval is null', (
      tester,
    ) async {
      var callCount = 0;
      await tester.pumpWidget(
        wrapApp(
          child: NumberBox<int>(
            value: 0,
            onChanged: (value) {
              callCount++;
            },
            mode: SpinButtonPlacementMode.inline,
            interval: null,
          ),
        ),
      );

      // Press and hold the increment button
      final gesture = await tester.startGesture(
        tester.getCenter(find.byIcon(FluentIcons.chevron_up)),
      );

      // First press fires immediately
      await tester.pump();
      expect(callCount, equals(1));

      // Waiting well past a typical interval should not trigger more calls
      await tester.pump(const Duration(milliseconds: 300));
      expect(callCount, equals(1));

      await gesture.up();
      await tester.pumpAndSettle();
    });
  });

  group('text field semantics', () {
    testWidgets('enabled NumberBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        NumberBox<int>(value: 1, onChanged: (_) {}),
        enabled: true,
      );
    });
    testWidgets('disabled NumberBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        const NumberBox<int>(value: 1, onChanged: null),
        enabled: false,
      );
    });
    testWidgets('enabled NumberFormBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        NumberFormBox<int>(value: 1, onChanged: (_) {}),
        enabled: true,
      );
    });
    testWidgets('disabled NumberFormBox', (tester) async {
      await expectTextFieldSemantics(
        tester,
        NumberFormBox<int>(value: 1),
        enabled: false,
      );
    });
  });

  testWidgets('NumberFormBox has no value after it is cleared', (tester) async {
    final formKey = GlobalKey<FormState>();
    num? changed = 1;
    String? saved = 'not saved';
    await tester.pumpWidget(
      wrapApp(
        child: Form(
          key: formKey,
          child: NumberFormBox<num>(
            value: 1,
            onChanged: (value) => changed = value,
            onSaved: (value) => saved = value,
            validator: (value) =>
                value == null || value.isEmpty ? 'Required' : null,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(NumberFormBox<num>), '5');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(changed, 5);
    expect(formKey.currentState!.validate(), isTrue);

    await tester.enterText(find.byType(NumberFormBox<num>), '');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(changed, isNull);
    formKey.currentState!.save();
    expect(saved, isNull);
    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Required'), findsOneWidget);
  });

  group('NumberBox min/max updates', () {
    Widget numberBox({
      required int value,
      required ValueChanged<int?> onChanged,
      int? min,
      int? max,
    }) {
      return wrapApp(
        child: NumberBox<int>(
          value: value,
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      );
    }

    testWidgets('lowering max below the value clamps it', (tester) async {
      final changes = <int?>[];
      await tester.pumpWidget(
        numberBox(value: 50, max: 100, onChanged: changes.add),
      );
      expect(find.text('50'), findsOneWidget);

      await tester.pumpWidget(
        numberBox(value: 50, max: 20, onChanged: changes.add),
      );
      await tester.pumpAndSettle();

      expect(find.text('20'), findsOneWidget);
      expect(changes, [20]);
    });

    testWidgets('raising min above the value clamps it', (tester) async {
      final changes = <int?>[];
      await tester.pumpWidget(
        numberBox(value: 5, min: 0, onChanged: changes.add),
      );

      await tester.pumpWidget(
        numberBox(value: 5, min: 10, onChanged: changes.add),
      );
      await tester.pumpAndSettle();

      expect(find.text('10'), findsOneWidget);
      expect(changes, [10]);
    });

    testWidgets('a new max that still allows the value keeps it', (
      tester,
    ) async {
      final changes = <int?>[];
      await tester.pumpWidget(
        numberBox(value: 5, max: 10, onChanged: changes.add),
      );

      await tester.pumpWidget(
        numberBox(value: 5, max: 20, onChanged: changes.add),
      );
      await tester.pumpAndSettle();

      expect(find.text('5'), findsOneWidget);
      expect(changes, isEmpty);
    });

    testWidgets('a parent that stores onChanged gets the clamped value', (
      tester,
    ) async {
      var value = 50;
      var max = 100;
      var changeCount = 0;
      late StateSetter setParentState;
      await tester.pumpWidget(
        wrapApp(
          child: StatefulBuilder(
            builder: (context, setState) {
              setParentState = setState;
              return NumberBox<int>(
                value: value,
                max: max,
                mode: SpinButtonPlacementMode.inline,
                onChanged: (newValue) {
                  changeCount++;
                  setState(() => value = newValue!);
                },
              );
            },
          ),
        ),
      );

      setParentState(() => max = 20);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(value, 20);
      expect(changeCount, 1);
      expect(find.text('20'), findsOneWidget);
    });
  });

  group('NumberBox value updates', () {
    late int? value;
    late List<int?> changes;
    late StateSetter setParentState;

    Future<void> pumpNumberBox(WidgetTester tester) async {
      value = 1;
      changes = [];
      await tester.pumpWidget(
        wrapApp(
          child: StatefulBuilder(
            builder: (context, setState) {
              setParentState = setState;
              return NumberBox<int>(
                value: value,
                mode: SpinButtonPlacementMode.inline,
                onChanged: (newValue) {
                  changes.add(newValue);
                  setState(() => value = newValue);
                },
              );
            },
          ),
        ),
      );
    }

    testWidgets('incrementing again after the parent resets the value calls '
        'onChanged', (tester) async {
      await pumpNumberBox(tester);

      await tester.tap(find.byIcon(FluentIcons.chevron_up));
      await tester.pumpAndSettle();
      expect(changes, [2]);

      setParentState(() => value = 1);
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);
      expect(changes, [2]);

      await tester.tap(find.byIcon(FluentIcons.chevron_up));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);
      expect(changes, [2, 2]);
      expect(value, 2);
    });

    testWidgets('invalid text goes back to the value set by the parent', (
      tester,
    ) async {
      await pumpNumberBox(tester);

      await tester.enterText(find.byType(NumberBox<int>), '2');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      setParentState(() => value = 5);
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(NumberBox<int>), 'abc');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.text('5'), findsOneWidget);
      expect(value, 5);
      expect(changes, [2]);
    });

    testWidgets('text that the parent stores in onTextChange still calls '
        'onChanged when it is submitted', (tester) async {
      int? storedValue;
      final submitted = <int?>[];
      await tester.pumpWidget(
        wrapApp(
          child: StatefulBuilder(
            builder: (context, setState) => NumberBox<int>(
              value: storedValue,
              onTextChange: (text) => setState(
                () => storedValue = (int.tryParse(text) ?? 0).clamp(0, 10),
              ),
              onChanged: submitted.add,
            ),
          ),
        ),
      );

      Future<void> typeAndSubmit(List<String> texts) async {
        submitted.clear();
        await tester.tap(find.byType(NumberBox<int>));
        for (final text in texts) {
          await tester.enterText(find.byType(NumberBox<int>), text);
          await tester.pumpAndSettle();
        }
        expect(submitted, isEmpty);
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
      }

      await typeAndSubmit(['5', '']);
      expect(submitted, [0]);

      await typeAndSubmit(['7']);
      expect(submitted, [7]);

      await typeAndSubmit(['50']);
      expect(submitted, [10]);
    });

    testWidgets('a value that the parent sets while the user is editing '
        'replaces the edit', (tester) async {
      await pumpNumberBox(tester);
      await tester.tap(find.byType(NumberBox<int>));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(NumberBox<int>), '2');
      setParentState(() => value = 5);
      await tester.pumpAndSettle();
      expect(find.text('5'), findsOneWidget);

      FocusManager.instance.primaryFocus!.unfocus();
      await tester.pumpAndSettle();
      expect(changes, isEmpty);
      expect(value, 5);

      // The user can still edit the value afterwards.
      await tester.enterText(find.byType(NumberBox<int>), '2');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(changes, [2]);
      expect(value, 2);
    });

    group('when the parent stores the text in onTextChange', () {
      late bool storeText;

      Future<void> pumpNumberBox(WidgetTester tester) async {
        storeText = true;
        value = 1;
        changes = [];
        await tester.pumpWidget(
          wrapApp(
            child: StatefulBuilder(
              builder: (context, setState) {
                setParentState = setState;
                return NumberBox<int>(
                  value: value,
                  onTextChange: (text) {
                    if (!storeText) return;
                    setState(() => value = int.tryParse(text) ?? value);
                  },
                  onChanged: (newValue) {
                    changes.add(newValue);
                    setState(() => value = newValue);
                  },
                );
              },
            ),
          ),
        );
        await tester.tap(find.byType(NumberBox<int>));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(NumberBox<int>), '2');
        await tester.pumpAndSettle();
        expect(value, 2);
        expect(changes, isEmpty);
      }

      testWidgets('going back to the old value calls onChanged', (
        tester,
      ) async {
        await pumpNumberBox(tester);

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(find.text('1'), findsOneWidget);
        expect(changes, [1]);
        expect(value, 1);
      });

      testWidgets('a value that the parent sets afterwards replaces the edit', (
        tester,
      ) async {
        await pumpNumberBox(tester);

        setParentState(() => value = 5);
        await tester.pumpAndSettle();
        expect(find.text('5'), findsOneWidget);

        FocusManager.instance.primaryFocus!.unfocus();
        await tester.pumpAndSettle();
        expect(changes, isEmpty);
        expect(value, 5);
      });

      testWidgets('text that is stored later still calls onChanged when it is '
          'submitted', (tester) async {
        await pumpNumberBox(tester);

        // Typed without onTextChange storing it right away, like a debounce.
        storeText = false;
        await tester.enterText(find.byType(NumberBox<int>), '03');
        await tester.pumpAndSettle();
        setParentState(() => value = 3);
        await tester.pumpAndSettle();
        expect(changes, isEmpty);

        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        expect(changes, [3]);
        expect(value, 3);
      });

      testWidgets('invalid text goes back to the stored value', (tester) async {
        await pumpNumberBox(tester);

        await tester.enterText(find.byType(NumberBox<int>), '2-');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        expect(find.text('2'), findsOneWidget);
        expect(changes, [2]);
        expect(value, 2);
      });
    });
  });
}
