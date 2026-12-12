import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

/// Pumps a [Checkbox] whose value is driven by [value].
Future<void> _pumpCheckbox(
  WidgetTester tester,
  ValueNotifier<bool?> value, {
  bool disableAnimations = false,
}) async {
  await tester.pumpWidget(
    wrapApp(
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(disableAnimations: disableAnimations),
          child: ValueListenableBuilder<bool?>(
            valueListenable: value,
            builder: (context, checked, _) =>
                Checkbox(checked: checked, onChanged: (_) {}),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The fraction of the glyph's width that is visible.
double _glyphReveal(WidgetTester tester) {
  final clip = tester.widget<ClipRect>(
    find.descendant(of: find.byType(Checkbox), matching: find.byType(ClipRect)),
  );
  const size = Size(10, 10);
  final rect = clip.clipper!.getClip(size);
  if (rect == Rect.largest) return 1;
  return rect.width / size.width;
}

void main() {
  testWidgets('Checkbox change state accordingly', (tester) async {
    bool? checkBoxValue = false;

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return wrapApp(
            child: Checkbox(
              checked: checkBoxValue,
              onChanged: (value) {
                setState(() {
                  checkBoxValue = value;
                });
              },
            ),
          );
        },
      ),
    );

    expect(tester.widget<Checkbox>(find.byType(Checkbox)).checked, false);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(checkBoxValue, true);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(checkBoxValue, false);
  });

  for (final (name, target) in [('check mark', true), ('dash', null)]) {
    testWidgets('Checkbox draws the $name in from left to right', (
      tester,
    ) async {
      final value = ValueNotifier<bool?>(false);
      addTearDown(value.dispose);
      await _pumpCheckbox(tester, value);
      expect(_glyphReveal(tester), 1);

      value.value = target;
      await tester.pump();
      expect(_glyphReveal(tester), 0);

      await tester.pump(const Duration(milliseconds: 150));
      expect(_glyphReveal(tester), inExclusiveRange(0, 1));

      await tester.pump(const Duration(milliseconds: 167));
      expect(_glyphReveal(tester), 1);
    });
  }

  testWidgets('Checkbox draws the check mark in after the dash', (
    tester,
  ) async {
    final value = ValueNotifier<bool?>(null);
    addTearDown(value.dispose);
    await _pumpCheckbox(tester, value);

    value.value = true;
    await tester.pump();
    expect(_glyphReveal(tester), 0);
    await tester.pumpAndSettle();
    expect(_glyphReveal(tester), 1);
  });

  testWidgets('Checkbox removes the check mark without animating', (
    tester,
  ) async {
    final value = ValueNotifier<bool?>(true);
    addTearDown(value.dispose);
    await _pumpCheckbox(tester, value);

    value.value = false;
    await tester.pump();
    expect(_glyphReveal(tester), 1);
  });

  testWidgets('Checkbox does not animate when animations are disabled', (
    tester,
  ) async {
    final value = ValueNotifier<bool?>(false);
    addTearDown(value.dispose);
    await _pumpCheckbox(tester, value, disableAnimations: true);

    value.value = true;
    await tester.pump();
    expect(_glyphReveal(tester), 1);
  });
}
