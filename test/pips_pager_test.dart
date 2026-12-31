import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

/// The focus border is only displayed on the platforms that have a keyboard.
final _windows = TargetPlatformVariant.only(TargetPlatform.windows);

const _visible = PipsPagerButtonVisibility.visible;
const _visibleOnPointerOver = PipsPagerButtonVisibility.visibleOnPointerOver;
const _collapsed = PipsPagerButtonVisibility.collapsed;

const _tab = LogicalKeyboardKey.tab;
const _enter = LogicalKeyboardKey.enter;
const _space = LogicalKeyboardKey.space;
const _arrowLeft = LogicalKeyboardKey.arrowLeft;
const _arrowRight = LogicalKeyboardKey.arrowRight;
const _arrowUp = LogicalKeyboardKey.arrowUp;
const _arrowDown = LogicalKeyboardKey.arrowDown;

final _pips = find.descendant(
  of: find.byType(PipsPager),
  matching: find.byType(ListView),
);
final _left = _button(WindowsIcons.caret_left_solid8);
final _right = _button(WindowsIcons.caret_right_solid8);
final _up = _button(WindowsIcons.caret_up_solid8);
final _down = _button(WindowsIcons.caret_down_solid8);

/// A finder of the button of the pager that displays [icon].
Finder _button(IconData icon) => find.descendant(
  of: find.byType(PipsPager),
  matching: find.ancestor(
    of: find.byWidgetPredicate(
      (widget) => widget is WindowsIcon && widget.icon == icon,
    ),
    matching: find.byType(HoverButton),
  ),
);

/// Whether [button] is displayed, or only keeps its space.
bool _isShown(WidgetTester tester, Finder button) {
  final opacity = find.ancestor(of: button, matching: find.byType(Opacity));
  return tester.widget<Opacity>(opacity.first).opacity == 1;
}

/// A pager between two buttons, that changes its page when the user asks for it.
class _Pager extends StatefulWidget {
  const _Pager({
    this.pages = 10,
    this.initialIndex = 0,
    this.maxVisiblePips = 5,
    this.direction = Axis.horizontal,
    this.previous = _collapsed,
    this.next = _collapsed,
    this.wrap = false,
    this.enabled = true,
    this.acceptsChanges = true,
    this.focusNode,
    this.autofocus = false,
  });

  final int? pages;
  final int initialIndex;
  final int maxVisiblePips;
  final Axis direction;
  final PipsPagerButtonVisibility previous;
  final PipsPagerButtonVisibility next;
  final bool wrap;
  final bool enabled;
  final bool acceptsChanges;
  final FocusNode? focusNode;
  final bool autofocus;

  @override
  State<_Pager> createState() => _PagerState();
}

class _PagerState extends State<_Pager> {
  /// The pages the user asked for.
  final changes = <int>[];

  late int _index = widget.initialIndex;
  int get index => _index;
  set index(int value) => setState(() => _index = value);

  void _handleChanged(int value) {
    changes.add(value);
    if (widget.acceptsChanges) index = value;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Button(onPressed: () {}, child: const Text('Before')),
        PipsPager(
          numberOfPages: widget.pages,
          selectedIndex: index,
          maxVisiblePips: widget.maxVisiblePips,
          direction: widget.direction,
          previousButtonVisibility: widget.previous,
          nextButtonVisibility: widget.next,
          wrap: widget.wrap,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          onChanged: widget.enabled ? _handleChanged : null,
        ),
        Button(onPressed: () {}, child: const Text('After')),
      ],
    );
  }
}

/// Displays [pager] and returns its state.
Future<_PagerState> _pumpPager(
  WidgetTester tester,
  _Pager pager, {
  TextDirection textDirection = TextDirection.ltr,
  double? width,
}) async {
  await tester.pumpWidget(
    wrapApp(
      child: Directionality(
        textDirection: textDirection,
        child: Center(
          child: SizedBox(width: width, child: pager),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return tester.state(find.byType(_Pager));
}

ScrollPosition _position(WidgetTester tester) => tester
    .state<ScrollableState>(
      find.descendant(of: _pips, matching: find.byType(Scrollable)),
    )
    .position;

/// The first and the last visible pips.
(int, int) _visibleRange(WidgetTester tester) {
  final position = _position(tester);
  final first = position.pixels / 12;
  final last = (position.pixels + position.viewportDimension) / 12 - 1;
  expect(first, first.roundToDouble(), reason: 'The first pip is cut');
  expect(last, last.roundToDouble(), reason: 'The last pip is cut');
  return (first.round(), last.round());
}

/// The center of the pip at [index].
Offset _pipCenter(WidgetTester tester, int index) {
  final rect = tester.getRect(_pips);
  final position = _position(tester);
  final offset = index * 12 + 6 - position.pixels;
  if (position.axis == Axis.vertical) {
    return rect.topCenter + Offset(0, offset);
  }
  return switch (Directionality.of(tester.element(_pips))) {
    TextDirection.ltr => rect.centerLeft + Offset(offset, 0),
    TextDirection.rtl => rect.centerRight - Offset(offset, 0),
  };
}

Finder _pip(WidgetTester tester, int index) {
  final center = _pipCenter(tester, index);
  final pip = tester
      .widgetList(
        find.descendant(of: _pips, matching: find.byType(HoverButton)),
      )
      .singleWhere(
        (pip) => (tester.getCenter(find.byWidget(pip)) - center).distance < 1,
      );
  return find.byWidget(pip);
}

/// The size and the decoration of the dot at [index].
(Size, ShapeDecoration) _dotDecoration(WidgetTester tester, int index) {
  final dot = find.descendant(
    of: _pip(tester, index),
    matching: find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox && widget.decoration is ShapeDecoration,
    ),
  );
  // The first one is the background, and the last ones are the focus border.
  final decoration = tester.widget<DecoratedBox>(dot.at(1)).decoration;
  return (tester.getSize(dot.at(1)), decoration as ShapeDecoration);
}

/// The size and the color of the dot at [index].
(double, Color?) _dot(WidgetTester tester, int index) {
  final (size, decoration) = _dotDecoration(tester, index);
  return (size.width, decoration.color);
}

ResourceDictionary _resources(WidgetTester tester) =>
    FluentTheme.of(tester.element(find.byType(PipsPager))).resources;

Future<TestGesture> _mouse(WidgetTester tester, Offset position) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  await mouse.moveTo(position);
  await tester.pump();
  return mouse;
}

Future<void> _tapPip(WidgetTester tester, int index) async {
  await tester.tapAt(_pipCenter(tester, index), kind: PointerDeviceKind.mouse);
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder button) async {
  await tester.tap(button, kind: PointerDeviceKind.mouse, warnIfMissed: false);
  await tester.pumpAndSettle();
}

/// Lets the pager forget a page that was refused.
Future<void> _forgetTarget(WidgetTester tester) =>
    tester.pump(const Duration(milliseconds: 400));

/// What displays the focus border: the text of a button outside of the pager,
/// the finder of a button of the pager, or the index of a pip.
Object? _focused(WidgetTester tester) {
  bool hasBorder(Finder finder) {
    final borders = find.descendant(
      of: finder,
      matching: find.byWidgetPredicate(
        (widget) => widget is FocusBorder && widget.focused,
      ),
    );
    return borders.evaluate().isNotEmpty;
  }

  final (first, last) = _visibleRange(tester);
  final focused = [
    for (final text in ['Before', 'After'])
      if (hasBorder(find.widgetWithText(Button, text))) text,
    for (final button in [_left, _right, _up, _down])
      if (hasBorder(button)) button,
    for (var i = first; i <= last; i++)
      if (hasBorder(_pip(tester, i))) i,
  ];
  expect(focused.length, lessThan(2));
  return focused.firstOrNull;
}

/// Presses [keys] and returns what is focused after each one.
Future<List<Object?>> _press(
  WidgetTester tester,
  List<LogicalKeyboardKey> keys,
) async {
  final focused = <Object?>[];
  for (final key in keys) {
    await tester.sendKeyEvent(key);
    await tester.pumpAndSettle();
    focused.add(_focused(tester));
  }
  return focused;
}

void main() {
  group('pips', () {
    testWidgets('have the sizes and the colors of WinUI', (tester) async {
      await _pumpPager(tester, const _Pager(pages: 3, initialIndex: 1));
      final resources = _resources(tester);

      expect(tester.getSize(find.byType(PipsPager)), const Size(36, 24));
      expect(tester.getSize(_pip(tester, 0)), const Size(12, 24));
      expect(_dot(tester, 0), (4, resources.controlStrongFillColorDefault));
      expect(_dot(tester, 1), (6, resources.controlStrongFillColorDefault));

      await _pumpPager(
        tester,
        const _Pager(pages: 3, direction: Axis.vertical),
      );
      expect(tester.getSize(find.byType(PipsPager)), const Size(24, 36));
      expect(tester.getSize(_pip(tester, 0)), const Size(24, 12));
    });

    testWidgets('change when they are hovered and pressed', (tester) async {
      await _pumpPager(tester, const _Pager(pages: 3));
      final color = _resources(tester).textFillColorSecondary;

      final mouse = await _mouse(tester, _pipCenter(tester, 1));
      expect(_dot(tester, 1), (6, color));

      await mouse.down(_pipCenter(tester, 1));
      await tester.pump(kPressTimeout);
      expect(_dot(tester, 1), (4, color));

      await mouse.up();
      await tester.pumpAndSettle();
      expect(_dot(tester, 1), (6, color));
    });

    testWidgets('ask for a page', (tester) async {
      final state = await _pumpPager(tester, const _Pager(pages: 3));

      await _tapPip(tester, 0);
      expect(state.changes, isEmpty);

      await _tapPip(tester, 2);
      expect(state.changes, [2]);
      expect(_dot(tester, 0).$1, 4);
    });

    testWidgets('do not change by themselves', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: 3, acceptsChanges: false),
      );

      await _tapPip(tester, 2);
      expect(state.changes, [2]);
      await tester.pumpAndSettle();
      expect(_dot(tester, 0).$1, 6);
    });

    testWidgets('are disabled without onChanged', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: 3, enabled: false),
      );
      final color = _resources(tester).controlStrongFillColorDisabled;

      await _mouse(tester, _pipCenter(tester, 1));
      expect(_dot(tester, 0), (6, color));
      expect(_dot(tester, 1), (4, color));

      await _tapPip(tester, 1);
      expect(state.changes, isEmpty);
    });

    testWidgets('support zero and one page', (tester) async {
      await _pumpPager(
        tester,
        const _Pager(pages: 0, previous: _visible, next: _visible, wrap: true),
      );
      expect(tester.getSize(_pips).width, 0);
      expect(_isShown(tester, _left), isFalse);
      expect(_isShown(tester, _right), isFalse);

      final state = await _pumpPager(
        tester,
        const _Pager(pages: 1, previous: _visible, next: _visible, wrap: true),
      );
      expect(_dot(tester, 0).$1, 6);
      expect(_isShown(tester, _left), isFalse);
      expect(_isShown(tester, _right), isFalse);

      await _tap(tester, _left);
      await _tap(tester, _right);
      expect(state.changes, isEmpty);
    });
  });

  group('scroll', () {
    for (final (axis, textDirection) in [
      (Axis.horizontal, TextDirection.ltr),
      (Axis.horizontal, TextDirection.rtl),
      (Axis.vertical, TextDirection.ltr),
    ]) {
      testWidgets(
        'centers the selected pip (${axis.name}, ${textDirection.name})',
        (tester) async {
          final state = await _pumpPager(
            tester,
            _Pager(direction: axis),
            textDirection: textDirection,
          );

          for (final (index, range) in [
            (2, (0, 4)),
            (3, (1, 5)),
            (6, (4, 8)),
            (9, (5, 9)),
            (0, (0, 4)),
          ]) {
            state.index = index;
            await tester.pumpAndSettle();
            expect(_visibleRange(tester), range, reason: 'page $index');
            expect(_dot(tester, index).$1, 6);
          }

          await _tapPip(tester, 4);
          expect(state.index, 4);
          expect(_visibleRange(tester), (2, 6));
        },
      );
    }

    testWidgets('is animated', (tester) async {
      final state = await _pumpPager(tester, const _Pager(initialIndex: 2));

      state.index = 5;
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 125));
      expect(_position(tester).pixels, inExclusiveRange(0, 36));

      await tester.pumpAndSettle();
      expect(_visibleRange(tester), (3, 7));
    });

    testWidgets('never cuts a pip with an even maxVisiblePips', (tester) async {
      await _pumpPager(
        tester,
        const _Pager(initialIndex: 5, maxVisiblePips: 4),
      );
      expect(_visibleRange(tester), (3, 6));
    });

    testWidgets('follows the changes of the pager', (tester) async {
      await _pumpPager(tester, const _Pager(pages: 20, initialIndex: 19));
      expect(_visibleRange(tester), (15, 19));

      // The selected index is now greater than the index of the last page.
      await _pumpPager(tester, const _Pager(pages: 8));
      expect(_visibleRange(tester), (3, 7));
      expect(_dot(tester, 7).$1, 6);

      await _pumpPager(tester, const _Pager(pages: 20, maxVisiblePips: 3));
      expect(_visibleRange(tester), (17, 19));

      await _pumpPager(tester, const _Pager(pages: 20, maxVisiblePips: 50));
      expect(_visibleRange(tester), (0, 19));
    });

    testWidgets('keeps the selected pip visible in a narrow space', (
      tester,
    ) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: 5, initialIndex: 4),
        width: 200,
      );
      expect(_visibleRange(tester), (0, 4));

      await _pumpPager(tester, const _Pager(pages: 5), width: 36);
      expect(_visibleRange(tester), (2, 4));

      state.index = 0;
      await tester.pumpAndSettle();
      expect(_visibleRange(tester), (0, 2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('does not lose the clicks', (tester) async {
      final state = await _pumpPager(tester, const _Pager(initialIndex: 4));
      final edge = _pipCenter(tester, 6);

      await tester.tapAt(edge);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 110));
      expect(_position(tester).pixels, inExclusiveRange(30, 48));

      await tester.tapAt(edge);
      await tester.pumpAndSettle();
      expect(state.changes, [6, 7]);
    });

    testWidgets('stays centered when a change is undone at once', (
      tester,
    ) async {
      final state = await _pumpPager(tester, const _Pager(initialIndex: 4));

      state.index = 5;
      await tester.pump();
      state.index = 4;
      await tester.pumpAndSettle();
      expect(_visibleRange(tester), (2, 6));
    });

    testWidgets('leaves the mouse wheel to the page', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        wrapApp(
          child: ListView(
            controller: controller,
            children: const [
              Center(child: _Pager(direction: Axis.vertical)),
              SizedBox(height: 3000),
            ],
          ),
        ),
      );

      final pointer = TestPointer(1, PointerDeviceKind.mouse)
        ..hover(_pipCenter(tester, 0));
      await tester.sendEventToBinding(pointer.scroll(const Offset(0, 50)));
      await tester.pump();
      expect(controller.offset, 50);
      expect(_position(tester).pixels, 0);
    });
  });

  group('buttons', () {
    testWidgets('are collapsed by default', (tester) async {
      await _pumpPager(tester, const _Pager(initialIndex: 5));
      expect(_left, findsNothing);
      expect(_right, findsNothing);
      expect(tester.getSize(find.byType(PipsPager)), const Size(60, 24));
    });

    for (final (axis, textDirection, previous, next) in [
      (Axis.horizontal, TextDirection.ltr, _left, _right),
      (Axis.horizontal, TextDirection.rtl, _right, _left),
      (Axis.vertical, TextDirection.ltr, _up, _down),
      (Axis.vertical, TextDirection.rtl, _up, _down),
    ]) {
      testWidgets('change the page (${axis.name}, ${textDirection.name})', (
        tester,
      ) async {
        final state = await _pumpPager(
          tester,
          _Pager(
            initialIndex: 5,
            direction: axis,
            previous: _visible,
            next: _visible,
          ),
          textDirection: textDirection,
        );
        expect(tester.getSize(next), const Size.square(24));
        expect(tester.getCenter(next) - tester.getCenter(previous), switch ((
          axis,
          textDirection,
        )) {
          (Axis.vertical, _) => const Offset(0, 84),
          (_, TextDirection.ltr) => const Offset(84, 0),
          (_, TextDirection.rtl) => const Offset(-84, 0),
        });

        await _tap(tester, next);
        await _tap(tester, next);
        await _tap(tester, previous);
        expect(state.changes, [6, 7, 6]);
      });
    }

    testWidgets('are hidden at the ends without moving the pips', (
      tester,
    ) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: 2, previous: _visible, next: _visible),
      );
      final rect = tester.getRect(_pips);
      expect(_isShown(tester, _left), isFalse);
      expect(_isShown(tester, _right), isTrue);

      await _tap(tester, _left);
      expect(state.changes, isEmpty);

      await _tap(tester, _right);
      expect(_isShown(tester, _left), isTrue);
      expect(_isShown(tester, _right), isFalse);

      await _tap(tester, _right);
      expect(state.changes, [1]);
      expect(tester.getRect(_pips), rect);
    });

    testWidgets('go to the other end with wrap', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(previous: _visible, next: _visible, wrap: true),
      );
      expect(_isShown(tester, _left), isTrue);

      await _tap(tester, _left);
      expect(_isShown(tester, _right), isTrue);

      await _tap(tester, _right);
      expect(state.changes, [9, 0]);
    });

    testWidgets('can be displayed when the mouse is over the pager', (
      tester,
    ) async {
      final state = await _pumpPager(
        tester,
        const _Pager(
          pages: 3,
          initialIndex: 1,
          previous: _visibleOnPointerOver,
          next: _visibleOnPointerOver,
        ),
      );
      expect(_isShown(tester, _left), isFalse);
      expect(_isShown(tester, _right), isFalse);

      final mouse = await _mouse(tester, tester.getCenter(_pips));
      expect(_isShown(tester, _left), isTrue);
      expect(_isShown(tester, _right), isTrue);

      // The button hides itself, but the mouse is still over the pager.
      await mouse.moveTo(tester.getCenter(_right));
      await mouse.down(tester.getCenter(_right));
      await mouse.up();
      await tester.pumpAndSettle();
      expect(state.index, 2);
      expect(_isShown(tester, _left), isTrue);
      expect(_isShown(tester, _right), isFalse);

      await mouse.moveTo(Offset.zero);
      await tester.pump();
      expect(_isShown(tester, _left), isFalse);
    });

    testWidgets('are configured independently', (tester) async {
      await _pumpPager(tester, const _Pager(initialIndex: 5, next: _visible));
      expect(_left, findsNothing);
      expect(_isShown(tester, _right), isTrue);
    });

    testWidgets('keep the scroll offset when they are added and removed', (
      tester,
    ) async {
      final state = await _pumpPager(tester, const _Pager());
      state.index = 6;
      await tester.pumpAndSettle();

      await _pumpPager(
        tester,
        const _Pager(previous: _visible, next: _visible),
      );
      expect(_visibleRange(tester), (4, 8));

      await _pumpPager(tester, const _Pager());
      expect(_visibleRange(tester), (4, 8));
    });

    testWidgets('change when they are hovered, pressed and disabled', (
      tester,
    ) async {
      const pager = _Pager(initialIndex: 5, next: _visible);
      await _pumpPager(tester, pager);
      final resources = _resources(tester);
      final icon = find.descendant(
        of: _right,
        matching: find.byType(WindowsIcon),
      );
      IconThemeData theme() => IconTheme.of(tester.element(icon));
      expect(theme().size, 8);
      expect(theme().color, resources.controlStrongFillColorDefault);
      final width = tester.getRect(icon).width;

      final mouse = await _mouse(tester, tester.getCenter(_right));
      expect(theme().color, resources.textFillColorSecondary);

      await mouse.down(tester.getCenter(_right));
      await tester.pump(kPressTimeout);
      expect(theme().color, resources.textFillColorSecondary);
      expect(tester.getRect(icon).width, width * 0.875);
      await mouse.up();
      await tester.pumpAndSettle();

      final state = await _pumpPager(
        tester,
        const _Pager(
          next: _visible,
          previous: _visibleOnPointerOver,
          enabled: false,
        ),
      );
      expect(theme().color, resources.controlStrongFillColorDisabled);
      expect(_isShown(tester, _right), isTrue);
      expect(_isShown(tester, _left), isFalse);

      state.changes.clear();
      await _tap(tester, _right);
      expect(state.changes, isEmpty);
    }, variant: _windows);

    testWidgets('are relative to the page that was asked for', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(
          initialIndex: 3,
          previous: _visible,
          next: _visible,
          acceptsChanges: false,
        ),
      );

      await _tap(tester, _right);
      await _tap(tester, _right);
      expect(state.changes, [4, 5]);

      // The pages were refused.
      await _forgetTarget(tester);
      await _tap(tester, _right);
      expect(state.changes, [4, 5, 4]);

      // The page was changed to another one.
      state.index = 2;
      await tester.pump();
      await _tap(tester, _right);
      expect(state.changes, [4, 5, 4, 3]);

      // The page that was asked for doesn't exist anymore.
      await _pumpPager(
        tester,
        const _Pager(
          pages: 3,
          previous: _visible,
          next: _visible,
          acceptsChanges: false,
        ),
      );
      await _tap(tester, _left);
      expect(state.changes, [4, 5, 4, 3, 1]);
    });
  });

  group('style', () {
    ShapeDecoration background(WidgetTester tester, Finder finder) {
      final box = find.descendant(
        of: finder,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is DecoratedBox && widget.decoration is ShapeDecoration,
        ),
      );
      final decoration = tester.widget<DecoratedBox>(box.first).decoration;
      return decoration as ShapeDecoration;
    }

    Future<void> pumpStyles(
      WidgetTester tester, {
      ButtonStyle? normalPip,
      ButtonStyle? selectedPip,
      ButtonStyle? previous,
      ButtonStyle? next,
      bool enabled = true,
    }) async {
      await tester.pumpWidget(
        wrapApp(
          child: Center(
            child: PipsPager(
              numberOfPages: 3,
              selectedIndex: 1,
              onChanged: enabled ? (_) {} : null,
              previousButtonVisibility: _visible,
              nextButtonVisibility: _visible,
              normalPipStyle: normalPip,
              selectedPipStyle: selectedPip,
              previousButtonStyle: previous,
              nextButtonStyle: next,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('customizes the normal and the selected pips', (tester) async {
      await pumpStyles(
        tester,
        normalPip: const ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(Color(0xFF111111)),
          iconSize: WidgetStatePropertyAll(5),
        ),
        selectedPip: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Color(0xFF222222)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder()),
        ),
      );
      final color = _resources(tester).controlStrongFillColorDefault;

      expect(_dot(tester, 0), (5, const Color(0xFF111111)));
      expect(_dotDecoration(tester, 0).$2.shape, const CircleBorder());
      expect(background(tester, _pip(tester, 0)).color, isNull);

      expect(_dot(tester, 1), (6, color));
      expect(
        _dotDecoration(tester, 1).$2.shape,
        const RoundedRectangleBorder(),
      );
      expect(
        background(tester, _pip(tester, 1)).color,
        const Color(0xFF222222),
      );
    });

    testWidgets('depends on the states', (tester) async {
      final style = ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) return Colors.white;
          if (states.contains(WidgetState.selected)) return Colors.black;
          if (states.contains(WidgetState.pressed)) return Colors.red;
          if (states.contains(WidgetState.hovered)) return Colors.blue;
          return null;
        }),
      );
      await pumpStyles(tester, normalPip: style, selectedPip: style);
      final color = _resources(tester).controlStrongFillColorDefault;
      expect(_dot(tester, 0), (4, color));
      expect(_dot(tester, 1), (6, Colors.black));

      final mouse = await _mouse(tester, _pipCenter(tester, 0));
      expect(_dot(tester, 0), (6, Colors.blue));
      await mouse.down(_pipCenter(tester, 0));
      await tester.pump(kPressTimeout);
      expect(_dot(tester, 0), (4, Colors.red));
      await mouse.up();
      await tester.pumpAndSettle();

      await pumpStyles(
        tester,
        normalPip: style,
        selectedPip: style,
        enabled: false,
      );
      expect(_dot(tester, 0).$2, Colors.white);
      expect(_dot(tester, 1).$2, Colors.white);
    });

    testWidgets('does not change the size of the pager', (tester) async {
      const style = ButtonStyle(iconSize: WidgetStatePropertyAll(50));
      await pumpStyles(tester, normalPip: style, selectedPip: style);

      expect(_dotDecoration(tester, 0).$1, const Size.square(12));
      expect(tester.getSize(_pip(tester, 0)), const Size(12, 24));
      expect(tester.getSize(find.byType(PipsPager)), const Size(84, 24));
    });

    testWidgets('customizes each button', (tester) async {
      await pumpStyles(
        tester,
        previous: const ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(Color(0xFF111111)),
          iconSize: WidgetStatePropertyAll(10),
        ),
        next: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Color(0xFF222222)),
          shape: WidgetStatePropertyAll(CircleBorder()),
        ),
      );
      IconThemeData arrow(Finder button) => IconTheme.of(
        tester.element(
          find.descendant(of: button, matching: find.byType(WindowsIcon)),
        ),
      );

      expect(arrow(_left).color, const Color(0xFF111111));
      expect(arrow(_left).size, 10);
      expect(background(tester, _left).color, isNull);

      expect(
        arrow(_right).color,
        _resources(tester).controlStrongFillColorDefault,
      );
      expect(arrow(_right).size, 8);
      expect(background(tester, _right).color, const Color(0xFF222222));
      expect(background(tester, _right).shape, const CircleBorder());
      expect(tester.getSize(_right), const Size.square(24));
    });
  });

  group('unknown number of pages', () {
    /// The number of pips, including the ones that are scrolled out of view.
    int pipCount(WidgetTester tester) {
      final position = _position(tester);
      final extent = position.maxScrollExtent + position.viewportDimension;
      return (extent / 12).round();
    }

    testWidgets('adds a pip when the last one is selected', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: null, previous: _visible, next: _visible),
      );
      expect(pipCount(tester), 5);
      expect(_visibleRange(tester), (0, 4));
      expect(_isShown(tester, _left), isFalse);
      expect(_isShown(tester, _right), isTrue);

      await _tapPip(tester, 3);
      expect(pipCount(tester), 5);

      await _tapPip(tester, 4);
      expect(pipCount(tester), 6);
      expect(_visibleRange(tester), (1, 5));
      expect(_dot(tester, 4).$1, 6);

      await _tap(tester, _right);
      await _tap(tester, _right);
      expect(state.changes, [3, 4, 5, 6]);
      expect(pipCount(tester), 8);
      expect(_isShown(tester, _right), isTrue);
    });

    testWidgets('keeps the pips when navigating back', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: null, initialIndex: 9),
      );
      expect(pipCount(tester), 11);
      expect(_visibleRange(tester), (6, 10));

      state.index = 0;
      await tester.pumpAndSettle();
      expect(pipCount(tester), 11);
      expect(_visibleRange(tester), (0, 4));
    });

    testWidgets('can become known, and unknown again', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: null, initialIndex: 7, next: _visible),
      );
      expect(pipCount(tester), 9);

      await _pumpPager(tester, const _Pager(pages: 8, next: _visible));
      expect(pipCount(tester), 8);
      expect(_visibleRange(tester), (3, 7));
      expect(_isShown(tester, _right), isFalse);

      await _pumpPager(tester, const _Pager(pages: null, next: _visible));
      expect(pipCount(tester), 9);
      await _tap(tester, _right);
      expect(state.index, 8);
    });

    testWidgets('does not wrap', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(
          pages: null,
          previous: _visible,
          next: _visible,
          wrap: true,
        ),
      );
      expect(_isShown(tester, _left), isFalse);
      await _tap(tester, _left);
      expect(state.changes, isEmpty);
    });

    testWidgets('supports a single visible pip', (tester) async {
      await _pumpPager(
        tester,
        const _Pager(pages: null, maxVisiblePips: 1, next: _visible),
      );
      expect(_visibleRange(tester), (0, 0));

      await _tap(tester, _right);
      await _tap(tester, _right);
      expect(_visibleRange(tester), (2, 2));
    });

    testWidgets('counts the clicks beyond the last pip', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(
          pages: null,
          initialIndex: 3,
          next: _visible,
          acceptsChanges: false,
        ),
      );
      for (var i = 0; i < 4; i++) {
        await tester.tap(_right, kind: PointerDeviceKind.mouse);
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(state.changes, [4, 5, 6, 7]);

      // The app is still displaying the first page that was asked for.
      state.index = 4;
      await tester.pump();
      await tester.tap(_right, kind: PointerDeviceKind.mouse);
      expect(state.changes, [4, 5, 6, 7, 8]);

      state.index = 7;
      await tester.pumpAndSettle();
      expect(_visibleRange(tester), (4, 8));
    });

    testWidgets('can be navigated with the keyboard', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(
          pages: null,
          initialIndex: 3,
          next: _visible,
          autofocus: true,
        ),
      );
      expect(await _press(tester, [_arrowRight, _enter, _arrowRight, _enter]), [
        4,
        4,
        5,
        5,
      ]);
      expect(state.changes, [4, 5]);
      expect(await _press(tester, [_arrowRight, _arrowRight, _enter, _enter]), [
        6,
        _right,
        _right,
        _right,
      ]);
      expect(state.changes, [4, 5, 6, 7]);
    }, variant: _windows);
  });

  group('keyboard', () {
    testWidgets('Tab stops once on the pips', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(initialIndex: 3, previous: _visible, next: _visible),
      );
      expect(await _press(tester, [_tab, _tab, _tab, _tab, _tab]), [
        'Before',
        _left,
        3,
        _right,
        'After',
      ]);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      expect(await _press(tester, [_tab, _tab]), [_right, 3]);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);

      // The focus returns to the selected pip.
      expect(await _press(tester, [_arrowRight, _tab]), [4, _right]);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      expect(await _press(tester, [_tab]), [3]);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(state.changes, isEmpty);
    }, variant: _windows);

    testWidgets('Tab skips a disabled pager', (tester) async {
      await _pumpPager(
        tester,
        const _Pager(
          initialIndex: 3,
          previous: _visible,
          next: _visible,
          enabled: false,
        ),
      );
      expect(await _press(tester, [_tab, _tab]), ['Before', 'After']);
    }, variant: _windows);

    for (final (axis, textDirection, next, previous) in [
      (
        Axis.horizontal,
        TextDirection.ltr,
        [_arrowRight, _arrowDown],
        [_arrowLeft, _arrowUp],
      ),
      (
        Axis.horizontal,
        TextDirection.rtl,
        [_arrowLeft, _arrowDown],
        [_arrowRight, _arrowUp],
      ),
      (
        Axis.vertical,
        TextDirection.ltr,
        [_arrowRight, _arrowDown],
        [_arrowLeft, _arrowUp],
      ),
      (
        Axis.vertical,
        TextDirection.rtl,
        [_arrowRight, _arrowDown],
        [_arrowLeft, _arrowUp],
      ),
    ]) {
      testWidgets(
        'the arrows move the focus (${axis.name}, ${textDirection.name})',
        (tester) async {
          final state = await _pumpPager(
            tester,
            _Pager(initialIndex: 5, direction: axis, autofocus: true),
            textDirection: textDirection,
          );
          expect(_focused(tester), 5);
          expect(await _press(tester, next), [6, 7]);
          expect(await _press(tester, next), [7, 7]);
          expect(await _press(tester, previous), [6, 5]);
          expect(await _press(tester, previous), [4, 3]);
          expect(await _press(tester, previous), [3, 3]);
          expect(state.changes, isEmpty);
          expect(_visibleRange(tester), (3, 7));
        },
        variant: _windows,
      );
    }

    testWidgets('the arrows move the focus to the buttons', (tester) async {
      await _pumpPager(
        tester,
        const _Pager(
          initialIndex: 1,
          previous: _visible,
          next: _visible,
          autofocus: true,
        ),
      );
      expect(
        await _press(tester, [_arrowLeft, _arrowLeft, _arrowLeft, _arrowRight]),
        [0, _left, _left, 1],
      );
      expect(await _press(tester, List.filled(5, _arrowRight)), [
        2,
        3,
        4,
        _right,
        _right,
      ]);
      expect(await _press(tester, [_arrowLeft]), [1]);
    }, variant: _windows);

    testWidgets('Enter and Space navigate to the focused pip', (tester) async {
      final state = await _pumpPager(tester, const _Pager(autofocus: true));
      expect(await _press(tester, [_enter, _arrowRight, _arrowRight, _enter]), [
        0,
        1,
        2,
        2,
      ]);
      expect(state.changes, [2]);

      expect(
        await _press(tester, [_arrowRight, _arrowRight, _space, _arrowRight]),
        [3, 4, 4, 5],
      );
      expect(state.changes, [2, 4]);
      expect(_visibleRange(tester), (2, 6));
    }, variant: _windows);

    testWidgets('ignores the arrows pressed with a modifier', (tester) async {
      await _pumpPager(tester, const _Pager(autofocus: true));

      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      expect(await _press(tester, [_arrowRight]), [0]);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    }, variant: _windows);

    testWidgets('the focus moves to the pips when its button is hidden', (
      tester,
    ) async {
      final state = await _pumpPager(
        tester,
        const _Pager(
          initialIndex: 7,
          previous: _visible,
          next: _visible,
          autofocus: true,
        ),
      );
      await _press(tester, [_tab]);
      expect(await _press(tester, [_enter, _enter]), [_right, 9]);

      state.index = 1;
      await tester.pumpAndSettle();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      expect(await _press(tester, [_tab]), [_left]);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);

      // The page is changed by the app.
      state.index = 0;
      await tester.pumpAndSettle();
      expect(_focused(tester), 0);
    }, variant: _windows);

    testWidgets('shows the buttons that are hidden without the mouse', (
      tester,
    ) async {
      await _pumpPager(
        tester,
        const _Pager(initialIndex: 5, next: _visibleOnPointerOver),
      );
      expect(await _press(tester, [_tab]), ['Before']);
      expect(_isShown(tester, _right), isFalse);

      expect(await _press(tester, [_tab]), [5]);
      expect(_isShown(tester, _right), isTrue);

      expect(await _press(tester, [_tab, _tab]), [_right, 'After']);
      expect(_isShown(tester, _right), isFalse);
    }, variant: _windows);

    testWidgets('the focused pip is always visible', (tester) async {
      final state = await _pumpPager(
        tester,
        const _Pager(pages: 20, initialIndex: 3, autofocus: true),
      );
      expect(await _press(tester, [_arrowRight]), [4]);

      state.index = 2;
      await tester.pumpAndSettle();
      expect(_focused(tester), 4);

      state.index = 15;
      await tester.pumpAndSettle();
      expect(_focused(tester), 13);

      await _pumpPager(tester, const _Pager(pages: 2));
      expect(_focused(tester), 1);

      await _pumpPager(tester, const _Pager(pages: 0));
      expect(tester.takeException(), isNull);
    }, variant: _windows);

    testWidgets('a click moves the focused pip', (tester) async {
      await _pumpPager(tester, const _Pager(initialIndex: 2, autofocus: true));
      await _tapPip(tester, 3);
      expect(_focused(tester), 3);
    }, variant: _windows);

    testWidgets('focusNode can be replaced', (tester) async {
      final node = FocusNode();
      addTearDown(node.dispose);

      await _pumpPager(tester, const _Pager());
      await _pumpPager(tester, _Pager(focusNode: node));
      node.requestFocus();
      await tester.pumpAndSettle();
      expect(await _press(tester, [_arrowRight, _tab]), [1, 'After']);

      await _pumpPager(tester, const _Pager());
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      expect(await _press(tester, [_tab]), [0]);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(node.hasFocus, isFalse);
      expect(tester.takeException(), isNull);
    }, variant: _windows);
  });

  group('with a FlipView', () {
    /// Displays a pager with a flip view and returns its current page.
    Future<int Function()> pumpFlipView(WidgetTester tester) async {
      final controller = PageController();
      addTearDown(controller.dispose);
      var index = 0;
      await tester.pumpWidget(
        wrapApp(
          child: StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                PipsPager(
                  numberOfPages: 5,
                  selectedIndex: index,
                  nextButtonVisibility: _visible,
                  autofocus: true,
                  onChanged: (value) => controller.animateToPage(
                    value,
                    duration: FluentTheme.of(context).slowAnimationDuration,
                    curve: FluentTheme.of(context).animationCurve,
                  ),
                ),
                Expanded(
                  child: FlipView(
                    controller: controller,
                    onPageChanged: (value) => setState(() => index = value),
                    children: [for (var i = 0; i < 5; i++) Text('Item $i')],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return () => index;
    }

    /// Lets the animation run, but not until its end.
    Future<void> pumpAnimation(WidgetTester tester) async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
    }

    testWidgets('counts every click during the animation', (tester) async {
      final index = await pumpFlipView(tester);

      for (var i = 0; i < 4; i++) {
        await tester.tap(_right.first, kind: PointerDeviceKind.mouse);
        await pumpAnimation(tester);
      }
      await tester.pumpAndSettle();
      expect(index(), 4);
      expect(find.text('Item 4'), findsOneWidget);
    }, variant: _windows);

    testWidgets('counts every key during the animation', (tester) async {
      final index = await pumpFlipView(tester);
      expect(await _press(tester, [_tab]), [_right]);

      for (var i = 0; i < 4; i++) {
        await tester.sendKeyEvent(_enter);
        await pumpAnimation(tester);
      }
      await tester.pumpAndSettle();
      expect(index(), 4);
      expect(_focused(tester), 4);
    }, variant: _windows);
  });
}
