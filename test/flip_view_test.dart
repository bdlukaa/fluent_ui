import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

/// The focus border is only displayed on the platforms that have a keyboard.
final _windows = TargetPlatformVariant.only(TargetPlatform.windows);

final _left = _button(WindowsIcons.caret_left_solid8);
final _right = _button(WindowsIcons.caret_right_solid8);
final _up = _button(WindowsIcons.caret_up_solid8);
final _down = _button(WindowsIcons.caret_down_solid8);

/// A finder of the visible navigation button that displays [icon].
Finder _button(IconData icon) => find.ancestor(
  of: find.byWidgetPredicate(
    (widget) => widget is WindowsIcon && widget.icon == icon,
  ),
  matching: find.byType(HoverButton),
);

List<Widget> _items(int count) => [
  for (var i = 0; i < count; i++) Center(child: Text('Item $i')),
];

Widget _wrap(
  Widget child, {
  TextDirection textDirection = TextDirection.ltr,
  double width = 400,
}) {
  return wrapApp(
    child: Directionality(
      textDirection: textDirection,
      child: Center(
        child: SizedBox(width: width, height: 270, child: child),
      ),
    ),
  );
}

PageController _pageController({int initialPage = 0}) {
  final controller = PageController(initialPage: initialPage);
  addTearDown(controller.dispose);
  return controller;
}

FocusNode _focusNode() {
  final node = FocusNode();
  addTearDown(node.dispose);
  return node;
}

/// Moves a new mouse over the center of the flip view.
Future<TestGesture> _hover(WidgetTester tester) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  await mouse.moveTo(tester.getCenter(find.byType(FlipView)));
  await tester.pump();
  return mouse;
}

/// Turns the mouse wheel by [delta] over [finder], or over the flip view.
Future<void> _wheel(WidgetTester tester, Offset delta, {Finder? finder}) async {
  final pointer = TestPointer(1, PointerDeviceKind.mouse)
    ..hover(tester.getCenter(finder ?? find.byType(FlipView).first));
  await tester.sendEventToBinding(pointer.scroll(delta));
  await tester.pump();
}

/// Scrolls by [delta] with two fingers on a trackpad, over the flip view.
Future<void> _scrollTrackpad(WidgetTester tester, Offset delta) async {
  final position = tester.getCenter(find.byType(FlipView));
  final gesture = await tester.createGesture(kind: PointerDeviceKind.trackpad);
  await gesture.panZoomStart(position);
  for (var i = 1; i <= 10; i++) {
    await gesture.panZoomUpdate(position, pan: delta * (i / 10));
    await tester.pump(const Duration(milliseconds: 16));
  }
  await gesture.panZoomEnd();
  await tester.pumpAndSettle();
}

/// Waits for the end of the animations and until the wheel can flip again.
Future<void> _settleWheel(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 250));
}

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

/// Lets the navigation buttons hide, so that no timer is pending.
Future<void> _hideButtons(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 4));

bool _hasFocusBorder(WidgetTester tester) {
  final border = find.descendant(
    of: find.byType(FlipView),
    matching: find.byType(FocusBorder),
  );
  return tester.widget<FocusBorder>(border.first).focused;
}

/// An item that keeps its state when it is not displayed.
class _KeepAliveItem extends StatefulWidget {
  const _KeepAliveItem({super.key});

  @override
  State<_KeepAliveItem> createState() => _KeepAliveItemState();
}

class _KeepAliveItemState extends State<_KeepAliveItem>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return const SizedBox.expand();
  }
}

void main() {
  group('items', () {
    testWidgets('displays one item at a time', (tester) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(3))));

      expect(find.text('Item 0'), findsOneWidget);
      expect(find.text('Item 1'), findsNothing);
    });

    testWidgets('builder only builds the displayed item', (tester) async {
      final built = <int>{};
      await tester.pumpWidget(
        _wrap(
          FlipView.builder(
            itemCount: 25,
            itemBuilder: (context, index) {
              built.add(index);
              return Text('Item $index');
            },
          ),
        ),
      );

      expect(built, {0});
    });

    for (final useBuilder in [false, true]) {
      testWidgets('keep their state when they are reordered with '
          '${useBuilder ? 'the builder' : 'children'}', (tester) async {
        final globalKey = GlobalKey();
        const keyB = ValueKey('b');
        const keyC = ValueKey('c');

        Widget build(List<Key> order) {
          return _wrap(
            useBuilder
                ? FlipView.builder(
                    itemCount: order.length,
                    findChildIndexCallback: order.indexOf,
                    itemBuilder: (context, index) =>
                        _KeepAliveItem(key: order[index]),
                  )
                : FlipView(
                    children: [
                      for (final key in order) _KeepAliveItem(key: key),
                    ],
                  ),
          );
        }

        await tester.pumpWidget(build([globalKey, keyB, keyC]));
        final state = tester.state(find.byType(_KeepAliveItem));

        await tester.pumpWidget(build([keyC, globalKey, keyB]));
        expect(tester.takeException(), isNull);
        await _wheel(tester, const Offset(0, 100));
        await _settleWheel(tester);

        expect(tester.state(find.byType(_KeepAliveItem)), same(state));
      });
    }

    testWidgets('displays the last item when the current one is removed', (
      tester,
    ) async {
      final changes = <int>[];
      final controller = _pageController(initialPage: 4);
      Future<void> pump(int count) async {
        await tester.pumpWidget(
          _wrap(
            FlipView(
              controller: controller,
              onPageChanged: changes.add,
              children: _items(count),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      await pump(5);
      expect(changes, isEmpty);

      await pump(3);
      expect(find.text('Item 2'), findsOneWidget);
      expect(changes, [2]);

      await pump(0);
      expect(changes, [2]);

      await pump(2);
      expect(find.text('Item 0'), findsOneWidget);
      expect(changes, [2, 0]);
    });

    testWidgets(
      'onPageChanged can rebuild the parent when an item is removed',
      (tester) async {
        final controller = _pageController(initialPage: 4);
        late StateSetter setState;
        var count = 5;
        var current = 4;
        await tester.pumpWidget(
          _wrap(
            StatefulBuilder(
              builder: (context, setter) {
                setState = setter;
                return Column(
                  children: [
                    Text('Current: $current'),
                    Expanded(
                      child: FlipView(
                        controller: controller,
                        onPageChanged: (index) => setter(() => current = index),
                        children: _items(count),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );

        setState(() => count = 2);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('Current: 1'), findsOneWidget);
      },
    );

    testWidgets('stays on the same item when it is resized', (tester) async {
      final changes = <int>[];
      final controller = _pageController(initialPage: 2);
      for (final width in [400.0, 250.0, 0.0, 600.0]) {
        await tester.pumpWidget(
          _wrap(
            FlipView(
              controller: controller,
              onPageChanged: changes.add,
              children: _items(5),
            ),
            width: width,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      expect(controller.page, 2);
      expect(changes, isEmpty);
    });
  });

  group('controller', () {
    testWidgets('chooses the displayed item', (tester) async {
      final changes = <int>[];
      final controller = _pageController(initialPage: 2);
      await tester.pumpWidget(
        _wrap(
          FlipView(
            controller: controller,
            onPageChanged: changes.add,
            children: _items(5),
          ),
        ),
      );
      expect(find.text('Item 2'), findsOneWidget);
      expect(changes, isEmpty);

      controller.jumpToPage(4);
      await tester.pumpAndSettle();

      expect(find.text('Item 4'), findsOneWidget);
      expect(changes, [4]);
    });

    testWidgets('can be replaced', (tester) async {
      final a = _pageController();
      final b = _pageController();
      for (final controller in [null, a, b, null, a]) {
        await tester.pumpWidget(
          _wrap(FlipView(controller: controller, children: _items(5))),
        );
        expect(tester.takeException(), isNull);
      }
      expect(b.hasClients, isFalse);

      a.jumpToPage(3);
      await tester.pumpAndSettle();

      expect(find.text('Item 3'), findsOneWidget);
    });
  });

  group('style', () {
    Finder background(Color color) => find.descendant(
      of: find.byType(FlipView),
      matching: find.byWidgetPredicate(
        (widget) => widget is ColoredBox && widget.color == color,
      ),
    );

    testWidgets('uses the background of the theme', (tester) async {
      for (final theme in [FluentThemeData.light(), FluentThemeData.dark()]) {
        await tester.pumpWidget(
          _wrap(
            FluentTheme(
              data: theme,
              child: FlipView(children: _items(1)),
            ),
          ),
        );

        expect(
          background(theme.resources.solidBackgroundFillColorBase),
          findsOneWidget,
        );
      }
    });

    testWidgets('backgroundColor overrides the theme', (tester) async {
      const color = Color(0xFF123456);
      await tester.pumpWidget(
        _wrap(FlipView(backgroundColor: color, children: _items(1))),
      );

      expect(background(color), findsOneWidget);
    });

    testWidgets('has no scrollbar', (tester) async {
      for (final axis in Axis.values) {
        await tester.pumpWidget(
          _wrap(FlipView(scrollDirection: axis, children: _items(3))),
        );

        expect(find.byType(Scrollbar), findsNothing);
      }
    }, variant: _windows);
  });

  group('touch', () {
    for (final (axis, textDirection, offset) in [
      (Axis.horizontal, TextDirection.ltr, const Offset(-300, 0)),
      (Axis.horizontal, TextDirection.rtl, const Offset(300, 0)),
      (Axis.vertical, TextDirection.ltr, const Offset(0, -200)),
    ]) {
      testWidgets('swipes the items (${axis.name}, ${textDirection.name})', (
        tester,
      ) async {
        final changes = <int>[];
        await tester.pumpWidget(
          _wrap(
            FlipView(
              scrollDirection: axis,
              onPageChanged: changes.add,
              children: _items(3),
            ),
            textDirection: textDirection,
          ),
        );

        await tester.drag(find.byType(FlipView), offset);
        await tester.pumpAndSettle();
        expect(changes, [1]);

        await tester.drag(find.byType(FlipView), -offset);
        await tester.pumpAndSettle();
        expect(changes, [1, 0]);
      });
    }

    testWidgets('scrolling a list inside of an item is not a flip', (
      tester,
    ) async {
      final changes = <int>[];
      await tester.pumpWidget(
        _wrap(
          FlipView(
            onPageChanged: changes.add,
            children: [
              ListView(children: const [SizedBox(height: 3000)]),
              const Text('Last'),
            ],
          ),
        ),
      );

      await tester.drag(find.byType(ListView), const Offset(0, -900));
      await tester.pumpAndSettle();

      expect(changes, isEmpty);
    });

    testWidgets('hides the buttons and never shows them', (tester) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(3))));
      await tester.drag(find.byType(FlipView), const Offset(-300, 0));
      await tester.pumpAndSettle();
      expect(_left, findsNothing);
      expect(_right, findsNothing);

      await _hover(tester);
      expect(_right, findsOneWidget);

      await tester.tap(find.byType(FlipView));
      await tester.pump();
      expect(_left, findsNothing);
      expect(_right, findsNothing);
    });
  });

  group('buttons', () {
    testWidgets('are displayed while the mouse moves', (tester) async {
      await tester.pumpWidget(
        _wrap(
          FlipView(
            controller: _pageController(initialPage: 1),
            children: _items(3),
          ),
        ),
      );
      expect(_left, findsNothing);
      expect(_right, findsNothing);

      final mouse = await _hover(tester);
      expect(_left, findsOneWidget);
      expect(_right, findsOneWidget);

      await tester.pump(const Duration(milliseconds: 2900));
      await mouse.moveBy(const Offset(5, 0));
      await tester.pump(const Duration(milliseconds: 2900));
      expect(_right, findsOneWidget);

      await tester.pump(const Duration(milliseconds: 200));
      expect(_left, findsNothing);
      expect(_right, findsNothing);
    });

    testWidgets('remain visible while the mouse is over them', (tester) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(3))));
      final mouse = await _hover(tester);

      await mouse.moveTo(tester.getCenter(_right));
      await tester.pump();
      await tester.pump(const Duration(seconds: 10));
      expect(_right, findsOneWidget);

      await mouse.moveTo(Offset.zero);
      await tester.pump();
      expect(_right, findsOneWidget);

      await tester.pump(const Duration(milliseconds: 3100));
      expect(_right, findsNothing);
    });

    testWidgets('have the size and the position of WinUI', (tester) async {
      Future<Rect> pump(Axis axis) async {
        await tester.pumpWidget(
          _wrap(
            FlipView(
              scrollDirection: axis,
              controller: _pageController(initialPage: 1),
              children: _items(3),
            ),
          ),
        );
        return tester.getRect(find.byType(FlipView));
      }

      var view = await pump(Axis.horizontal);
      final mouse = await _hover(tester);
      expect(
        tester.getRect(_left),
        Rect.fromLTWH(view.left + 1, view.center.dy - 19, 16, 38),
      );
      expect(
        tester.getRect(_right),
        Rect.fromLTWH(view.right - 17, view.center.dy - 19, 16, 38),
      );

      view = await pump(Axis.vertical);
      await mouse.moveBy(const Offset(1, 0));
      await tester.pump();
      expect(
        tester.getRect(_up),
        Rect.fromLTWH(view.center.dx - 19, view.top + 1, 38, 16),
      );
      expect(
        tester.getRect(_down),
        Rect.fromLTWH(view.center.dx - 19, view.bottom - 17, 38, 16),
      );
      await _hideButtons(tester);
    });

    testWidgets('change when they are hovered and pressed', (tester) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(3))));
      final resources = FluentTheme.of(
        tester.element(find.byType(FlipView)),
      ).resources;
      Color? color() => IconTheme.of(
        tester.element(
          find.descendant(of: _right, matching: find.byType(WindowsIcon)),
        ),
      ).color;
      double scale() => tester
          .widget<Transform>(
            find.descendant(of: _right, matching: find.byType(Transform)).first,
          )
          .transform
          .entry(0, 0);

      final mouse = await _hover(tester);
      expect(color(), resources.controlStrongFillColorDefault);

      await mouse.moveTo(tester.getCenter(_right));
      await tester.pump();
      expect(color(), resources.textFillColorSecondary);
      expect(scale(), 1);

      await mouse.down(tester.getCenter(_right));
      await tester.pump(kPressTimeout);
      expect(scale(), 0.875);

      await mouse.up();
      await tester.pumpAndSettle();
    });

    testWidgets('use the acrylic of the theme', (tester) async {
      for (final theme in [FluentThemeData.light(), FluentThemeData.dark()]) {
        await tester.pumpWidget(
          _wrap(
            FluentTheme(
              data: theme,
              child: FlipView(children: _items(3)),
            ),
          ),
        );

        final acrylics = tester.widgetList<Acrylic>(
          find.byType(Acrylic, skipOffstage: false),
        );
        expect(acrylics, hasLength(2));
        for (final acrylic in acrylics) {
          expect(acrylic.luminosityAlpha, theme.acrylicLuminosityOpacity);
        }
      }
    });

    testWidgets('are not displayed when there is no item to flip to', (
      tester,
    ) async {
      Future<void> pump(int count) =>
          tester.pumpWidget(_wrap(FlipView(children: _items(count))));

      await pump(0);
      await _hover(tester);
      expect(_left, findsNothing);
      expect(_right, findsNothing);

      await pump(1);
      expect(_left, findsNothing);
      expect(_right, findsNothing);

      await pump(2);
      expect(_left, findsNothing);
      expect(_right, findsOneWidget);
    });

    testWidgets('disappear once the last item is reached', (tester) async {
      final changes = <int>[];
      await tester.pumpWidget(
        _wrap(FlipView(onPageChanged: changes.add, children: _items(2))),
      );
      final mouse = await _hover(tester);
      final position = tester.getCenter(_right);
      await mouse.moveTo(position);
      await mouse.down(position);
      await mouse.up();
      await tester.pump();
      expect(_right, findsNothing);
      expect(_left, findsOneWidget);

      await tester.pumpAndSettle();
      expect(changes, [1]);

      // The mouse is still where the button was, but doesn't keep it visible.
      await _hideButtons(tester);
      expect(_left, findsNothing);
    });

    testWidgets('count every press during the animation', (tester) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(5))));
      final mouse = await _hover(tester);
      Future<void> click(Finder button, int times) async {
        final position = tester.getCenter(button);
        for (var i = 0; i < times; i++) {
          await mouse.down(position);
          await mouse.up();
          await tester.pump(const Duration(milliseconds: 60));
        }
      }

      await click(_right, 3);
      await tester.pumpAndSettle();
      expect(find.text('Item 3'), findsOneWidget);

      await click(_left, 2);
      await click(_right, 1);
      await tester.pumpAndSettle();
      expect(find.text('Item 2'), findsOneWidget);
    });

    testWidgets('support the removal of the items during the animation', (
      tester,
    ) async {
      Future<void> pump(int count) =>
          tester.pumpWidget(_wrap(FlipView(children: _items(count))));

      await pump(5);
      await _hover(tester);
      for (var i = 0; i < 4; i++) {
        await tester.tap(_right, kind: PointerDeviceKind.mouse);
        await tester.pump(const Duration(milliseconds: 30));
      }
      await pump(2);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Item 1'), findsOneWidget);
      expect(_left, findsOneWidget);
      expect(_right, findsNothing);
    });

    testWidgets('do not animate when animate is false', (tester) async {
      await tester.pumpWidget(
        _wrap(FlipView(animate: false, children: _items(3))),
      );
      await _hover(tester);

      await tester.tap(_right, kind: PointerDeviceKind.mouse);
      await tester.pump();

      expect(find.text('Item 0'), findsNothing);
      expect(find.text('Item 1'), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('are mirrored in right-to-left layouts', (tester) async {
      await tester.pumpWidget(
        _wrap(FlipView(children: _items(3)), textDirection: TextDirection.rtl),
      );
      await _hover(tester);
      expect(_right, findsNothing);
      expect(
        tester.getCenter(_left).dx,
        lessThan(tester.getCenter(find.byType(FlipView)).dx),
      );

      await tester.tap(_left, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();

      expect(find.text('Item 1'), findsOneWidget);
    });

    testWidgets('flip vertically', (tester) async {
      await tester.pumpWidget(
        _wrap(FlipView(scrollDirection: Axis.vertical, children: _items(3))),
      );
      await _hover(tester);
      expect(_up, findsNothing);

      await tester.tap(_down, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();

      expect(find.text('Item 1'), findsOneWidget);
      expect(_up, findsOneWidget);
    });

    testWidgets('do not leave a timer when the flip view is removed', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(3))));
      await _hover(tester);

      await tester.pumpWidget(_wrap(const SizedBox()));

      expect(tester.takeException(), isNull);
    });
  });

  group('keyboard', () {
    for (final axis in Axis.values) {
      for (final textDirection in TextDirection.values) {
        testWidgets('flips the items (${axis.name}, ${textDirection.name})', (
          tester,
        ) async {
          await tester.pumpWidget(
            _wrap(
              FlipView(
                autofocus: true,
                scrollDirection: axis,
                children: _items(5),
              ),
              textDirection: textDirection,
            ),
          );
          await tester.pump();

          final (previous, next) = switch (textDirection) {
            TextDirection.ltr => (
              LogicalKeyboardKey.arrowLeft,
              LogicalKeyboardKey.arrowRight,
            ),
            TextDirection.rtl => (
              LogicalKeyboardKey.arrowRight,
              LogicalKeyboardKey.arrowLeft,
            ),
          };
          for (final (key, index) in [
            (next, 1),
            (LogicalKeyboardKey.arrowDown, 2),
            (LogicalKeyboardKey.pageDown, 3),
            (previous, 2),
            (LogicalKeyboardKey.arrowUp, 1),
            (LogicalKeyboardKey.pageUp, 0),
            (previous, 0),
            (LogicalKeyboardKey.end, 4),
            (next, 4),
            (LogicalKeyboardKey.home, 0),
          ]) {
            await _press(tester, key);
            expect(
              find.text('Item $index'),
              findsOneWidget,
              reason: 'after ${key.keyLabel}',
            );
          }
          await _hideButtons(tester);
        }, variant: _windows);
      }
    }

    testWidgets('Home and End do not animate', (tester) async {
      final changes = <int>[];
      await tester.pumpWidget(
        _wrap(
          FlipView(
            autofocus: true,
            onPageChanged: changes.add,
            children: _items(6),
          ),
        ),
      );
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.end);
      await tester.pump();
      expect(find.text('Item 5'), findsOneWidget);
      expect(changes, [5]);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.sendKeyEvent(LogicalKeyboardKey.home);
      await tester.pumpAndSettle();
      expect(find.text('Item 0'), findsOneWidget);
      await _hideButtons(tester);
    }, variant: _windows);

    testWidgets('ignores the keys pressed with a modifier', (tester) async {
      await tester.pumpWidget(
        _wrap(FlipView(autofocus: true, children: _items(3))),
      );
      await tester.pump();

      for (final modifier in [
        LogicalKeyboardKey.altLeft,
        LogicalKeyboardKey.controlLeft,
        LogicalKeyboardKey.metaLeft,
        LogicalKeyboardKey.shiftLeft,
      ]) {
        await tester.sendKeyDownEvent(modifier);
        await _press(tester, LogicalKeyboardKey.arrowRight);
        await tester.sendKeyUpEvent(modifier);
        expect(find.text('Item 0'), findsOneWidget);
      }
      await _hideButtons(tester);
    }, variant: _windows);

    testWidgets('supports zero and one item', (tester) async {
      for (final count in [0, 1]) {
        await tester.pumpWidget(
          _wrap(FlipView(autofocus: true, children: _items(count))),
        );
        await tester.pump();
        for (final key in [
          LogicalKeyboardKey.end,
          LogicalKeyboardKey.home,
          LogicalKeyboardKey.arrowRight,
        ]) {
          await _press(tester, key);
        }
        await _wheel(tester, const Offset(0, 100));

        expect(tester.takeException(), isNull);
      }
      await _hideButtons(tester);
    }, variant: _windows);

    testWidgets('does not take the keys of a text field', (tester) async {
      final controller = TextEditingController(text: 'abc');
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        _wrap(
          FlipView(
            children: [
              Center(child: TextBox(controller: controller)),
              const Text('Last'),
            ],
          ),
        ),
      );
      await tester.tap(find.byType(TextBox));
      await tester.pumpAndSettle();
      controller.selection = const TextSelection.collapsed(offset: 3);
      await tester.pump();

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(controller.selection.baseOffset, 2);
      await _press(tester, LogicalKeyboardKey.home);
      expect(controller.selection.baseOffset, 0);
      expect(find.text('Last'), findsNothing);
      await _hideButtons(tester);
    }, variant: _windows);

    testWidgets('keeps working when the focused item is flipped', (
      tester,
    ) async {
      final focusNode = _focusNode();
      final buttonFocusNode = _focusNode();
      await tester.pumpWidget(
        _wrap(
          FlipView(
            focusNode: focusNode,
            children: [
              Button(
                focusNode: buttonFocusNode,
                onPressed: () {},
                child: const Text('First'),
              ),
              const Text('Second'),
              const Text('Third'),
            ],
          ),
        ),
      );
      buttonFocusNode.requestFocus();
      await tester.pump();

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(find.text('Second'), findsOneWidget);
      expect(focusNode.hasPrimaryFocus, isTrue);

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(find.text('Third'), findsOneWidget);
      await _hideButtons(tester);
    }, variant: _windows);
  });

  group('focus', () {
    testWidgets('shows the border and the buttons with the keyboard', (
      tester,
    ) async {
      final focusNode = _focusNode();
      await tester.pumpWidget(
        _wrap(FlipView(focusNode: focusNode, children: _items(3))),
      );
      expect(_hasFocusBorder(tester), isFalse);

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      expect(focusNode.hasPrimaryFocus, isTrue);
      expect(_hasFocusBorder(tester), isTrue);
      expect(_right, findsOneWidget);
      expect(
        focusNode.descendants.where((node) => node.canRequestFocus),
        isEmpty,
        reason: 'The buttons are not focusable',
      );

      await _hideButtons(tester);
      expect(_right, findsNothing);
      expect(_hasFocusBorder(tester), isTrue);
    }, variant: _windows);

    testWidgets('does not show the border after a click', (tester) async {
      final focusNode = _focusNode();
      final otherFocusNode = _focusNode();
      await tester.pumpWidget(
        _wrap(
          Column(
            children: [
              Button(
                focusNode: otherFocusNode,
                onPressed: () {},
                child: const Text('Other'),
              ),
              Expanded(
                child: FlipView(focusNode: focusNode, children: _items(4)),
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Item 0'), kind: PointerDeviceKind.mouse);
      await tester.pump();
      expect(focusNode.hasPrimaryFocus, isTrue);
      expect(_hasFocusBorder(tester), isFalse);

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(_hasFocusBorder(tester), isTrue);

      await _wheel(tester, const Offset(0, 100));
      await _settleWheel(tester);
      expect(find.text('Item 2'), findsOneWidget);
      expect(_hasFocusBorder(tester), isFalse);

      otherFocusNode.requestFocus();
      await tester.pump();
      focusNode.requestFocus();
      await tester.pump();
      expect(_hasFocusBorder(tester), isTrue);
      await _hideButtons(tester);
    }, variant: _windows);

    testWidgets('focusNode can be replaced', (tester) async {
      final a = _focusNode();
      final b = _focusNode();
      for (final focusNode in [null, a, b, null, a]) {
        await tester.pumpWidget(
          _wrap(FlipView(focusNode: focusNode, children: _items(3))),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      }

      a.requestFocus();
      await tester.pump();

      expect(_hasFocusBorder(tester), isTrue);
      await _hideButtons(tester);
    }, variant: _windows);
  });

  group('mouse wheel', () {
    const forward = Offset(0, 100);
    const backward = Offset(0, -100);

    for (final axis in Axis.values) {
      testWidgets('flips one item at a time (${axis.name})', (tester) async {
        final changes = <int>[];
        await tester.pumpWidget(
          _wrap(
            FlipView(
              scrollDirection: axis,
              onPageChanged: changes.add,
              children: _items(5),
            ),
          ),
        );

        await _wheel(tester, forward);
        await _settleWheel(tester);
        expect(changes, [1]);

        // The wheel must stop before it can flip again.
        for (var i = 0; i < 8; i++) {
          await _wheel(tester, forward);
          await tester.pump(const Duration(milliseconds: 100));
        }
        await _settleWheel(tester);
        expect(changes, [1, 2]);

        // Unless it turns in the other direction.
        await _wheel(tester, forward);
        await _wheel(tester, backward);
        await _settleWheel(tester);
        expect(find.text('Item 2'), findsOneWidget);
      });

      testWidgets('scrolls the page after the last item (${axis.name})', (
        tester,
      ) async {
        final controller = ScrollController();
        addTearDown(controller.dispose);
        await tester.pumpWidget(
          wrapApp(
            child: ListView(
              controller: controller,
              children: [
                SizedBox(
                  height: 270,
                  child: FlipView(scrollDirection: axis, children: _items(2)),
                ),
                const SizedBox(height: 3000),
              ],
            ),
          ),
        );

        for (var i = 0; i < 6; i++) {
          await _wheel(tester, forward);
          await tester.pump(const Duration(milliseconds: 100));
        }
        await _settleWheel(tester);
        expect(find.text('Item 1'), findsOneWidget);
        expect(controller.offset, 0);

        await _wheel(tester, const Offset(0, 20));
        await _wheel(tester, const Offset(0, 20));
        await _settleWheel(tester);
        expect(controller.offset, 40);

        await _wheel(tester, backward);
        await _settleWheel(tester);
        expect(find.text('Item 0'), findsOneWidget);
        expect(controller.offset, 40);
      });
    }

    testWidgets('does not flip while Control is pressed', (tester) async {
      await tester.pumpWidget(
        _wrap(FlipView(scrollDirection: Axis.vertical, children: _items(3))),
      );

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await _wheel(tester, forward);
      await _settleWheel(tester);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);

      expect(find.text('Item 0'), findsOneWidget);
    });

    testWidgets('scrolls the list of an item before flipping', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        _wrap(
          FlipView(
            children: [
              ListView(
                controller: controller,
                children: const [SizedBox(height: 370)],
              ),
              const Text('Last'),
            ],
          ),
        ),
      );

      await _wheel(tester, forward);
      await _settleWheel(tester);
      expect(controller.offset, 100);
      expect(find.text('Last'), findsNothing);

      await _wheel(tester, forward);
      await _settleWheel(tester);
      expect(find.text('Last'), findsOneWidget);
    });

    testWidgets('flips over a button and with a horizontal wheel', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(FlipView(children: _items(4)), textDirection: TextDirection.rtl),
      );
      final mouse = await _hover(tester);
      await mouse.moveTo(tester.getCenter(_left));
      await tester.pump();

      await _wheel(tester, forward, finder: _left);
      await _settleWheel(tester);
      expect(find.text('Item 1'), findsOneWidget);

      await _wheel(tester, const Offset(-50, 0));
      await _settleWheel(tester);
      expect(find.text('Item 2'), findsOneWidget);
    });

    testWidgets('never stops between two items', (tester) async {
      final controller = _pageController();
      await tester.pumpWidget(
        _wrap(
          FlipView(
            controller: controller,
            scrollDirection: Axis.vertical,
            children: _items(6),
          ),
        ),
      );

      unawaited(
        controller.animateToPage(
          3,
          duration: const Duration(milliseconds: 400),
          curve: Curves.linear,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await _wheel(tester, forward);
      await _settleWheel(tester);

      expect(controller.page, controller.page!.roundToDouble());
    });
  });

  group('trackpad', () {
    const forward = Offset(0, -200);
    const backward = Offset(0, 200);

    for (final textDirection in TextDirection.values) {
      testWidgets('scrolling vertically flips a horizontal view, one item at a '
          'time (${textDirection.name})', (tester) async {
        final changes = <int>[];
        await tester.pumpWidget(
          _wrap(
            FlipView(onPageChanged: changes.add, children: _items(4)),
            textDirection: textDirection,
          ),
        );

        await _scrollTrackpad(tester, forward);
        await _scrollTrackpad(tester, forward);
        expect(changes, [1, 2]);

        await _scrollTrackpad(tester, backward);
        expect(changes, [1, 2, 1]);
      });
    }

    testWidgets('scrolling along the axis of the view flips it', (
      tester,
    ) async {
      for (final (axis, offset) in [
        (Axis.horizontal, const Offset(-250, 0)),
        (Axis.vertical, forward),
      ]) {
        final changes = <int>[];
        await tester.pumpWidget(
          _wrap(
            FlipView(
              key: ValueKey(axis),
              scrollDirection: axis,
              onPageChanged: changes.add,
              children: _items(3),
            ),
          ),
        );

        await _scrollTrackpad(tester, offset);

        expect(changes, [1], reason: axis.name);
      }
    });

    testWidgets('scrolls the page when there is no item to flip to', (
      tester,
    ) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        wrapApp(
          child: ListView(
            controller: controller,
            children: [
              SizedBox(height: 270, child: FlipView(children: _items(2))),
              const SizedBox(height: 3000),
            ],
          ),
        ),
      );

      await _scrollTrackpad(tester, forward);
      expect(find.text('Item 1'), findsOneWidget);
      expect(controller.offset, 0);

      await _scrollTrackpad(tester, const Offset(0, -100));
      expect(find.text('Item 1'), findsOneWidget);
      expect(controller.offset, greaterThan(0));
    });

    testWidgets('scrolls the list of an item', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        _wrap(
          FlipView(
            children: [
              ListView(
                controller: controller,
                children: const [SizedBox(height: 3000)],
              ),
              const Text('Last'),
            ],
          ),
        ),
      );

      await _scrollTrackpad(tester, forward);

      expect(controller.offset, greaterThan(0));
      expect(find.text('Last'), findsNothing);
    });

    testWidgets('does not flip vertically with a touch', (tester) async {
      await tester.pumpWidget(_wrap(FlipView(children: _items(3))));

      await tester.drag(find.byType(FlipView), forward);
      await tester.pumpAndSettle();

      expect(find.text('Item 0'), findsOneWidget);
    });
  });

  testWidgets('can be nested', (tester) async {
    final outerFocusNode = _focusNode();
    final innerFocusNode = _focusNode();
    await tester.pumpWidget(
      _wrap(
        FlipView(
          focusNode: outerFocusNode,
          children: [
            FlipView(
              focusNode: innerFocusNode,
              scrollDirection: Axis.vertical,
              children: _items(2),
            ),
            const Center(child: Text('Last')),
          ],
        ),
      ),
    );

    await tester.tap(find.text('Item 0'), kind: PointerDeviceKind.mouse);
    await tester.pump();
    expect(innerFocusNode.hasPrimaryFocus, isTrue);

    await _press(tester, LogicalKeyboardKey.arrowDown);
    expect(find.text('Item 1'), findsOneWidget);

    await _wheel(tester, const Offset(0, 100));
    await _settleWheel(tester);
    expect(find.text('Last'), findsOneWidget);

    await tester.tap(find.text('Last'), kind: PointerDeviceKind.mouse);
    await tester.pump();
    expect(outerFocusNode.hasPrimaryFocus, isTrue);
    await _hideButtons(tester);
  }, variant: _windows);
}
