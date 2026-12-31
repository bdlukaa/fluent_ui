import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

const _itemExtent = 50.0;

class _TestList extends StatefulWidget {
  const _TestList({
    this.moves,
    this.itemCount = 4,
    this.itemBuilder,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.buildDefaultDragHandles = true,
    this.controller,
  });

  final List<(int, int)>? moves;
  final int itemCount;
  final Widget Function(int index, String item)? itemBuilder;
  final Axis scrollDirection;
  final bool reverse;
  final bool buildDefaultDragHandles;
  final ScrollController? controller;

  @override
  State<_TestList> createState() => _TestListState();
}

class _TestListState extends State<_TestList> {
  late final items = List.generate(widget.itemCount, (index) => 'Item $index');

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(
        width: 400,
        height: 300,
        child: ReorderableListView.builder(
          controller: widget.controller,
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          buildDefaultDragHandles: widget.buildDefaultDragHandles,
          itemCount: items.length,
          onReorderItem: (oldIndex, newIndex) {
            widget.moves?.add((oldIndex, newIndex));
            setState(() => items.insert(newIndex, items.removeAt(oldIndex)));
          },
          itemBuilder: (context, index) => SizedBox(
            key: ValueKey(items[index]),
            height: _itemExtent,
            width: 80,
            child:
                widget.itemBuilder?.call(index, items[index]) ??
                Text(items[index]),
          ),
        ),
      ),
    );
  }
}

/// Two lists, side by side, that exchange items.
class _TestLists extends StatefulWidget {
  const _TestLists({
    this.right = const ['X', 'Y', 'Z'],
    this.rightGroup = 'group',
    this.rightAcceptsItems = true,
    this.rightWidth = 200,
    this.rightController,
    this.leftController,
    this.left = const ['A', 'B', 'C', 'D'],
    this.itemBuilder,
    this.showRightLabel = true,
    this.rightLabel,
  });

  final List<String> right;
  final List<String> left;
  final Object? rightGroup;
  final bool rightAcceptsItems;
  final double rightWidth;
  final ScrollController? rightController;
  final ScrollController? leftController;
  final Widget Function(String item)? itemBuilder;
  final bool showRightLabel;
  final Widget? rightLabel;

  @override
  State<_TestLists> createState() => _TestListsState();
}

class _TestListsState extends State<_TestLists> {
  late final lists = {
    const ValueKey('left'): widget.left.toList(),
    const ValueKey('right'): widget.right.toList(),
  };
  final transfers = <(Key?, int, int)>[];

  /// How the drags of the items of each list started and ended.
  final events = <String>[];
  bool showLeft = true;
  bool showRight = true;

  List<String> get left => lists[const ValueKey('left')]!;
  List<String> get right => lists[const ValueKey('right')]!;

  void rebuild(VoidCallback callback) => setState(callback);

  Widget _buildList(
    ValueKey<String> key, {
    required Object? group,
    required bool acceptsItems,
    ScrollController? controller,
    bool showMoveLabel = true,
    Widget? moveLabel,
  }) {
    final items = lists[key]!;
    return ReorderableListView.builder(
      key: key,
      group: group,
      controller: controller,
      showMoveLabel: showMoveLabel,
      moveLabel: moveLabel,
      onReorderStart: (index) => events.add('${key.value} start $index'),
      onReorderEnd: (index) => events.add('${key.value} end $index'),
      onReorderCancel: () => events.add('${key.value} cancel'),
      itemCount: items.length,
      onReorderItem: (oldIndex, newIndex) =>
          setState(() => items.insert(newIndex, items.removeAt(oldIndex))),
      onItemReceived: acceptsItems
          ? (source, oldIndex, newIndex) {
              transfers.add((source, oldIndex, newIndex));
              events.add('${key.value} received');
              setState(
                () => items.insert(newIndex, lists[source]!.removeAt(oldIndex)),
              );
            }
          : null,
      itemBuilder: (context, index) => SizedBox(
        key: ValueKey(items[index]),
        height: _itemExtent,
        child: widget.itemBuilder?.call(items[index]) ?? Text(items[index]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        height: 300,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 200,
              child: showLeft
                  ? _buildList(
                      const ValueKey('left'),
                      group: 'group',
                      acceptsItems: true,
                      controller: widget.leftController,
                    )
                  : null,
            ),
            const SizedBox(width: 50),
            SizedBox(
              width: widget.rightWidth,
              child: showRight
                  ? _buildList(
                      const ValueKey('right'),
                      group: widget.rightGroup,
                      acceptsItems: widget.rightAcceptsItems,
                      controller: widget.rightController,
                      showMoveLabel: widget.showRightLabel,
                      moveLabel: widget.rightLabel,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// A dependency that is not an [InheritedTheme].
class _Scope extends InheritedWidget {
  const _Scope({required this.value, required super.child});

  final int value;

  static int? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_Scope>()?.value;

  @override
  bool updateShouldNotify(_Scope oldWidget) => value != oldWidget.value;
}

class _Counter extends StatefulWidget {
  const _Counter(this.name);

  final String name;

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Button(
      onPressed: () => setState(() => count++),
      child: Text('${widget.name}: $count'),
    );
  }
}

List<String> _order(WidgetTester tester) =>
    tester.state<_TestListState>(find.byType(_TestList)).items;

double _opacityOf(WidgetTester tester, String item) => tester
    .widget<FadeTransition>(
      find
          .ancestor(of: find.text(item), matching: find.byType(FadeTransition))
          .first,
    )
    .opacity
    .value;

double _scaleOf(WidgetTester tester, String item) => tester
    .widget<ScaleTransition>(
      find
          .ancestor(of: find.text(item), matching: find.byType(ScaleTransition))
          .first,
    )
    .scale
    .value;

Future<TestGesture> _startDrag(
  WidgetTester tester,
  Finder finder, {
  Offset by = const Offset(0, _itemExtent * 1.2),
  int? pointer,
}) async {
  final gesture = await tester.startGesture(
    tester.getCenter(finder),
    pointer: pointer,
    kind: PointerDeviceKind.mouse,
  );
  await tester.pump();
  for (var i = 0; i < 10; i++) {
    await gesture.moveBy(by / 10);
    await tester.pump(const Duration(milliseconds: 16));
  }
  await tester.pumpAndSettle();
  return gesture;
}

Future<void> _pressReorderKey(
  WidgetTester tester,
  LogicalKeyboardKey key,
) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
  await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
  await tester.sendKeyEvent(key);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
  await tester.pumpAndSettle();
}

/// Presses the right button of the mouse while the left one is still pressed,
/// which is reported as a move of the same [pointer].
Future<void> _pressRightButton(WidgetTester tester, int pointer) {
  return tester.sendEventToBinding(
    PointerMoveEvent(
      pointer: pointer,
      kind: PointerDeviceKind.mouse,
      buttons: kPrimaryMouseButton | kSecondaryMouseButton,
    ),
  );
}

void main() {
  final desktop = TargetPlatformVariant.only(TargetPlatform.windows);
  final mobile = TargetPlatformVariant.only(TargetPlatform.android);

  testWidgets('dragging an item reports the adjusted indexes', (tester) async {
    final moves = <(int, int)>[];
    await tester.pumpWidget(wrapApp(child: _TestList(moves: moves)));

    var gesture = await _startDrag(tester, find.text('Item 0'));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, [(0, 1)]);
    expect(_order(tester), ['Item 1', 'Item 0', 'Item 2', 'Item 3']);

    gesture = await _startDrag(
      tester,
      find.text('Item 3'),
      by: const Offset(0, -_itemExtent * 2.2),
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, [(0, 1), (3, 1)]);
    expect(_order(tester), ['Item 1', 'Item 3', 'Item 0', 'Item 2']);
  }, variant: desktop);

  testWidgets('children constructor builds and reorders its items', (
    tester,
  ) async {
    (int, int)? move;
    final events = <String>[];
    await tester.pumpWidget(
      wrapApp(
        child: ReorderableListView(
          onReorderItem: (oldIndex, newIndex) => move = (oldIndex, newIndex),
          onReorderStart: (index) => events.add('start $index'),
          onReorderEnd: (index) => events.add('end $index'),
          children: [
            for (final item in ['A', 'B', 'C'])
              SizedBox(
                key: ValueKey(item),
                height: _itemExtent,
                child: Text(item),
              ),
          ],
        ),
      ),
    );

    final gesture = await _startDrag(tester, find.text('A'));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(move, (0, 1));
    expect(events, ['start 0', 'end 1']);
  }, variant: desktop);

  testWidgets('items without a key throw', (tester) async {
    await tester.pumpWidget(
      wrapApp(
        child: ReorderableListView(
          onReorderItem: (_, _) {},
          children: const [Text('No key')],
        ),
      ),
    );
    expect(tester.takeException(), isAssertionError);
  });

  group('the background of the dragged item', () {
    Finder background(Color color) => find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox &&
          widget.decoration is ShapeDecoration &&
          (widget.decoration as ShapeDecoration).color == color,
    );

    Future<TestGesture> dragFirst(
      WidgetTester tester, {
      required Widget Function(String item) itemBuilder,
      Color? color,
    }) async {
      await tester.pumpWidget(
        wrapApp(
          child: ReorderableListView(
            onReorderItem: (_, _) {},
            draggedItemColor: color,
            children: [
              for (final item in ['A', 'B']) itemBuilder(item),
            ],
          ),
        ),
      );
      return _startDrag(tester, find.text('A'), by: const Offset(0, 10));
    }

    testWidgets('matches a hovered ListTile', (tester) async {
      const margin = EdgeInsets.all(8);
      const shape = StadiumBorder();
      final gesture = await dragFirst(
        tester,
        itemBuilder: (item) => ListTile(
          key: ValueKey(item),
          margin: margin,
          shape: shape,
          title: Text(item),
          onPressed: () {},
        ),
      );
      final color = FluentTheme.of(
        tester.element(find.text('A')),
      ).resources.subtleFillColorSecondary;
      final finder = background(color);
      expect(finder, findsOneWidget);
      final decoration = tester.widget<DecoratedBox>(finder).decoration;
      expect((decoration as ShapeDecoration).shape, shape);
      // It follows the pointer with the item.
      final tile = find.byKey(const ValueKey('A'));
      expect(tester.getRect(finder), margin.deflateRect(tester.getRect(tile)));

      await gesture.up();
      await tester.pumpAndSettle();
      await gesture.moveTo(const Offset(790, 590));
      await tester.pumpAndSettle();
      expect(finder, findsNothing);
    }, variant: desktop);

    testWidgets('can be customized and fills other items', (tester) async {
      const color = Color(0xFF123456);
      final gesture = await dragFirst(
        tester,
        color: color,
        itemBuilder: (item) => SizedBox(
          key: ValueKey(item),
          height: _itemExtent,
          child: Text(item),
        ),
      );
      expect(
        tester.getRect(background(color)),
        tester.getRect(find.byKey(const ValueKey('A'))),
      );
      await gesture.up();
      await tester.pumpAndSettle();
      expect(background(color), findsNothing);
    }, variant: desktop);
  });

  group('visuals', () {
    void expectIdle(WidgetTester tester) {
      for (var i = 0; i < 4; i++) {
        expect(_opacityOf(tester, 'Item $i'), 1.0);
        expect(_scaleOf(tester, 'Item $i'), 1.0);
      }
    }

    void expectDragging(WidgetTester tester) {
      expect(_opacityOf(tester, 'Item 0'), 0.8);
      expect(_scaleOf(tester, 'Item 0'), 1.0);
      for (var i = 1; i < 4; i++) {
        expect(_opacityOf(tester, 'Item $i'), 0.5);
        expect(_scaleOf(tester, 'Item $i'), 0.95);
      }
    }

    testWidgets('are restored when the item is dropped', (tester) async {
      await tester.pumpWidget(wrapApp(child: const _TestList()));
      expectIdle(tester);

      final gesture = await _startDrag(
        tester,
        find.text('Item 0'),
        by: const Offset(0, 10),
      );
      expectDragging(tester);

      await gesture.up();
      await tester.pumpAndSettle();
      expectIdle(tester);
    }, variant: desktop);

    testWidgets('are restored when the drag is canceled', (tester) async {
      final moves = <(int, int)>[];
      await tester.pumpWidget(wrapApp(child: _TestList(moves: moves)));

      final gesture = await _startDrag(tester, find.text('Item 0'));
      expectDragging(tester);

      await gesture.cancel();
      await tester.pumpAndSettle();
      expectIdle(tester);
      expect(moves, isEmpty);
    }, variant: desktop);
  });

  // Regression test for https://github.com/bdlukaa/fluent_ui/issues/845
  testWidgets('items with buttons can be dragged', (tester) async {
    final moves = <(int, int)>[];
    await tester.pumpWidget(
      wrapApp(
        child: _TestList(
          moves: moves,
          itemBuilder: (index, item) => ListTile(
            title: Text(item),
            leading: Button(onPressed: () {}, child: const Text('Button')),
            trailing: const FilledButton(
              onPressed: null,
              child: Text('Filled'),
            ),
          ),
        ),
      ),
    );

    final gesture = await _startDrag(tester, find.text('Item 0'));
    expect(tester.takeException(), isNull);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(moves, [(0, 1)]);
  }, variant: desktop);

  testWidgets('items can still be pressed', (tester) async {
    final moves = <(int, int)>[];
    final pressed = <String>[];
    await tester.pumpWidget(
      wrapApp(
        child: _TestList(
          moves: moves,
          itemBuilder: (index, item) =>
              ListTile(title: Text(item), onPressed: () => pressed.add(item)),
        ),
      ),
    );

    await tester.tap(find.text('Item 2'), kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(pressed, ['Item 2']);
    expect(moves, isEmpty);
  }, variant: desktop);

  testWidgets('the state of an item is preserved when it is moved', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapApp(child: _TestList(itemBuilder: (index, item) => _Counter(item))),
    );
    await tester.tap(find.text('Item 0: 0'));
    await tester.pumpAndSettle();

    final gesture = await _startDrag(tester, find.text('Item 0: 1'));
    expect(find.text('Item 0: 1'), findsOneWidget);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_order(tester).indexOf('Item 0'), 1);
    expect(find.text('Item 0: 1'), findsOneWidget);
  }, variant: desktop);

  group('keyboard', () {
    late Map<String, FocusNode> nodes;

    setUp(() {
      nodes = {
        for (var i = 0; i < 30; i++)
          'Item $i': FocusNode(debugLabel: 'Item $i'),
      };
    });

    tearDown(() {
      for (final node in nodes.values) {
        node.dispose();
      }
    });

    Widget buildItem(int index, String item) =>
        ListTile(title: Text(item), focusNode: nodes[item], onPressed: () {});

    Future<void> focus(WidgetTester tester, String item) async {
      nodes[item]!.requestFocus();
      await tester.pumpAndSettle();
    }

    testWidgets('moves the focused item, which keeps the focus', (
      tester,
    ) async {
      final moves = <(int, int)>[];
      await tester.pumpWidget(
        wrapApp(
          child: _TestList(moves: moves, itemBuilder: buildItem),
        ),
      );
      await focus(tester, 'Item 0');

      await _pressReorderKey(tester, LogicalKeyboardKey.arrowDown);
      expect(nodes['Item 0']!.hasPrimaryFocus, isTrue);
      await _pressReorderKey(tester, LogicalKeyboardKey.arrowDown);
      expect(nodes['Item 0']!.hasPrimaryFocus, isTrue);
      await _pressReorderKey(tester, LogicalKeyboardKey.arrowUp);
      expect(nodes['Item 0']!.hasPrimaryFocus, isTrue);
      expect(moves, [(0, 1), (1, 2), (2, 1)]);
    });

    testWidgets('does nothing at the edges of the list', (tester) async {
      final moves = <(int, int)>[];
      await tester.pumpWidget(
        wrapApp(
          child: _TestList(moves: moves, itemBuilder: buildItem),
        ),
      );
      await focus(tester, 'Item 0');
      await _pressReorderKey(tester, LogicalKeyboardKey.arrowUp);
      await focus(tester, 'Item 3');
      await _pressReorderKey(tester, LogicalKeyboardKey.arrowDown);
      expect(moves, isEmpty);
    });

    testWidgets('follows the visual order of a reversed list', (tester) async {
      final moves = <(int, int)>[];
      await tester.pumpWidget(
        wrapApp(
          child: _TestList(moves: moves, reverse: true, itemBuilder: buildItem),
        ),
      );
      await focus(tester, 'Item 1');
      await _pressReorderKey(tester, LogicalKeyboardKey.arrowUp);
      expect(moves, [(1, 2)]);
    });

    for (final (direction, expected) in [
      (TextDirection.ltr, (1, 2)),
      (TextDirection.rtl, (1, 0)),
    ]) {
      testWidgets('follows the visual order of a horizontal $direction list', (
        tester,
      ) async {
        final moves = <(int, int)>[];
        await tester.pumpWidget(
          wrapApp(
            child: Directionality(
              textDirection: direction,
              child: _TestList(
                moves: moves,
                scrollDirection: Axis.horizontal,
                itemBuilder: (index, item) => Button(
                  focusNode: nodes[item],
                  onPressed: () {},
                  child: Text('$index'),
                ),
              ),
            ),
          ),
        );
        await focus(tester, 'Item 1');
        await _pressReorderKey(tester, LogicalKeyboardKey.arrowRight);
        expect(moves, [expected]);
      });
    }

    testWidgets('scrolls to keep the moved item visible', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        wrapApp(
          child: _TestList(
            itemCount: 30,
            controller: controller,
            itemBuilder: buildItem,
          ),
        ),
      );
      await focus(tester, 'Item 5');
      expect(controller.offset, 0);

      await _pressReorderKey(tester, LogicalKeyboardKey.arrowDown);
      expect(controller.offset, _itemExtent);
      await _pressReorderKey(tester, LogicalKeyboardKey.arrowDown);
      expect(controller.offset, _itemExtent * 2);
    });

    testWidgets('the focus is kept after dragging the item', (tester) async {
      await tester.pumpWidget(
        wrapApp(child: _TestList(itemBuilder: buildItem)),
      );
      await focus(tester, 'Item 0');
      final gesture = await _startDrag(tester, find.text('Item 0'));
      await gesture.up();
      await tester.pumpAndSettle();
      expect(_order(tester).indexOf('Item 0'), 1);
      expect(nodes['Item 0']!.hasPrimaryFocus, isTrue);
    }, variant: desktop);
  });

  testWidgets('touch requires a long press to drag', (tester) async {
    final moves = <(int, int)>[];
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      wrapApp(
        child: _TestList(moves: moves, itemCount: 20, controller: controller),
      ),
    );

    await tester.drag(find.text('Item 3'), const Offset(0, -100));
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
    expect(moves, isEmpty);

    controller.jumpTo(0);
    await tester.pumpAndSettle();
    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Item 0')),
    );
    await tester.pump(kLongPressTimeout + kPressTimeout);
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(0, _itemExtent * 0.12));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await tester.pumpAndSettle();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, [(0, 1)]);
  }, variant: mobile);

  testWidgets('touch scrolls the list on desktop, unless long-pressed', (
    tester,
  ) async {
    final moves = <(int, int)>[];
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      wrapApp(
        child: _TestList(moves: moves, itemCount: 20, controller: controller),
      ),
    );

    await tester.drag(find.text('Item 3'), const Offset(0, -100));
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
    expect(moves, isEmpty);

    controller.jumpTo(0);
    await tester.pumpAndSettle();
    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Item 0')),
    );
    await tester.pump(kLongPressTimeout + kPressTimeout);
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(0, _itemExtent * 0.12));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, [(0, 1)]);
  }, variant: desktop);

  testWidgets('a mouse drags without a long press on mobile', (tester) async {
    final moves = <(int, int)>[];
    await tester.pumpWidget(wrapApp(child: _TestList(moves: moves)));
    final gesture = await _startDrag(tester, find.text('Item 0'));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, [(0, 1)]);
  }, variant: mobile);

  testWidgets('custom drag handles replace the default ones', (tester) async {
    final moves = <(int, int)>[];
    await tester.pumpWidget(
      wrapApp(
        child: _TestList(
          moves: moves,
          buildDefaultDragHandles: false,
          itemBuilder: (index, item) => Row(
            children: [
              Text(item),
              ReorderableDragStartListener(
                index: index,
                child: Text('Handle $index'),
              ),
            ],
          ),
        ),
      ),
    );

    var gesture = await _startDrag(tester, find.text('Item 0'));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, isEmpty);

    gesture = await _startDrag(tester, find.text('Handle 0'));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, [(0, 1)]);
  }, variant: desktop);

  testWidgets('scrolls when an item is dragged near an edge', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      wrapApp(child: _TestList(itemCount: 30, controller: controller)),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Item 0')),
      kind: PointerDeviceKind.mouse,
    );
    await gesture.moveBy(const Offset(0, 100));
    await tester.pump();
    await gesture.moveTo(const Offset(30, 295));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(controller.offset, greaterThan(100));

    await gesture.up();
    await tester.pumpAndSettle();
    expect(_order(tester).indexOf('Item 0'), greaterThan(6));
    expect(tester.takeException(), isNull);
  }, variant: desktop);

  for (final (axis, reverse, offset) in [
    (Axis.vertical, true, const Offset(0, -_itemExtent * 1.2)),
    (Axis.horizontal, false, const Offset(96, 0)),
    (Axis.horizontal, true, const Offset(-96, 0)),
  ]) {
    testWidgets('drags along a $axis list, reverse: $reverse', (tester) async {
      final moves = <(int, int)>[];
      await tester.pumpWidget(
        wrapApp(
          child: _TestList(
            moves: moves,
            scrollDirection: axis,
            reverse: reverse,
          ),
        ),
      );
      var gesture = await _startDrag(tester, find.text('Item 1'), by: offset);
      await gesture.up();
      await tester.pumpAndSettle();
      gesture = await _startDrag(tester, find.text('Item 1'), by: -offset);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(moves, [(1, 2), (2, 1)]);
    }, variant: desktop);
  }

  testWidgets('the item follows the pointer in every direction', (
    tester,
  ) async {
    await tester.pumpWidget(wrapApp(child: const _TestList()));
    final start = tester.getTopLeft(find.text('Item 0'));
    final gesture = await _startDrag(
      tester,
      find.text('Item 0'),
      by: const Offset(40, 20),
    );
    expect(
      tester.getTopLeft(find.text('Item 0')),
      offsetMoreOrLessEquals(start + const Offset(40, 20), epsilon: 0.01),
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('Item 0')), start);
  }, variant: desktop);

  testWidgets('an item dropped outside of the list is not moved', (
    tester,
  ) async {
    final moves = <(int, int)>[];
    await tester.pumpWidget(wrapApp(child: _TestList(moves: moves)));
    final gesture = await _startDrag(
      tester,
      find.text('Item 0'),
      by: const Offset(500, 100),
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(moves, isEmpty);
    expect(_opacityOf(tester, 'Item 1'), 1.0);
  }, variant: desktop);

  testWidgets('pressing an item while another settles drops the latter', (
    tester,
  ) async {
    final moves = <(int, int)>[];
    await tester.pumpWidget(wrapApp(child: _TestList(moves: moves)));
    final gesture = await _startDrag(tester, find.text('Item 0'));
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 10));
    expect(moves, isEmpty);
    await tester.tap(find.text('Item 3'), kind: PointerDeviceKind.mouse);
    await tester.pump();
    expect(moves, [(0, 1)]);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }, variant: desktop);

  testWidgets('the list can be scrolled with the wheel during a drag', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      wrapApp(child: _TestList(itemCount: 30, controller: controller)),
    );
    final gesture = await _startDrag(tester, find.text('Item 0'));
    await tester.sendEventToBinding(
      PointerScrollEvent(
        position: tester.getCenter(find.text('Item 0')),
        scrollDelta: const Offset(0, _itemExtent * 4),
      ),
    );
    await tester.pumpAndSettle();
    expect(controller.offset, _itemExtent * 4);

    await gesture.up();
    await tester.pumpAndSettle();
    expect(_order(tester).indexOf('Item 0'), 5);
  }, variant: desktop);

  testWidgets('the dragged item keeps its inherited dependencies', (
    tester,
  ) async {
    final value = ValueNotifier(1);
    addTearDown(value.dispose);
    await tester.pumpWidget(
      wrapApp(
        child: ValueListenableBuilder(
          valueListenable: value,
          builder: (context, value, child) =>
              _Scope(value: value, child: child!),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: _TestLists(
              itemBuilder: (item) => Builder(
                builder: (context) {
                  final direction = Directionality.of(context).name;
                  return Text('$item ${_Scope.maybeOf(context)} $direction');
                },
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('A 1 rtl'), findsOneWidget);

    final gesture = await _startDrag(tester, find.text('A 1 rtl'));
    expect(_opacityOf(tester, 'A 1 rtl'), 0.8);

    value.value = 2;
    await tester.pumpAndSettle();
    expect(find.text('A 2 rtl'), findsOneWidget);
    expect(_opacityOf(tester, 'A 2 rtl'), 0.8);

    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('A 2 rtl'), findsOneWidget);
    expect(_opacityOf(tester, 'A 2 rtl'), 1.0);
  }, variant: desktop);

  group('canceling a drag', () {
    final cancelers = <String, Future<void> Function(WidgetTester, int)>{
      'Escape': (tester, _) => tester.sendKeyEvent(LogicalKeyboardKey.escape),
      'the right mouse button': _pressRightButton,
    };

    for (final MapEntry(key: name, value: cancel) in cancelers.entries) {
      testWidgets('with $name moves the item back', (tester) async {
        final moves = <(int, int)>[];
        final events = <String>[];
        await tester.pumpWidget(
          wrapApp(
            child: ReorderableListView(
              onReorderItem: (oldIndex, newIndex) =>
                  moves.add((oldIndex, newIndex)),
              onReorderStart: (index) => events.add('start $index'),
              onReorderEnd: (index) => events.add('end $index'),
              onReorderCancel: () => events.add('cancel'),
              children: [
                for (var i = 0; i < 4; i++)
                  SizedBox(
                    key: ValueKey(i),
                    height: _itemExtent,
                    child: Text('Item $i'),
                  ),
              ],
            ),
          ),
        );
        final positions = [
          for (var i = 0; i < 4; i++) tester.getTopLeft(find.text('Item $i')),
        ];

        final gesture = await _startDrag(
          tester,
          find.text('Item 0'),
          pointer: 50,
        );
        await cancel(tester, 50);

        // The item is animated back to its position.
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 20));
        final position = tester.getTopLeft(find.text('Item 0'));
        expect(position.dy, greaterThan(positions[0].dy));
        expect(position.dy, lessThan(positions[0].dy + _itemExtent * 1.2));

        // The pointer is ignored until it is released.
        await gesture.moveBy(const Offset(0, _itemExtent));
        await tester.pumpAndSettle();
        for (var i = 0; i < 4; i++) {
          expect(tester.getTopLeft(find.text('Item $i')), positions[i]);
          expect(_opacityOf(tester, 'Item $i'), 1.0);
        }
        await gesture.up();
        await tester.pumpAndSettle();
        expect(moves, isEmpty);
        expect(events, ['start 0', 'cancel']);

        // The items can still be dragged.
        final nextGesture = await _startDrag(tester, find.text('Item 0'));
        await nextGesture.up();
        await tester.pumpAndSettle();
        expect(moves, [(0, 1)]);
        expect(events, ['start 0', 'cancel', 'start 0', 'end 1']);
      }, variant: desktop);

      testWidgets('with $name over another list closes its gap', (
        tester,
      ) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final state = tester.state<_TestListsState>(find.byType(_TestLists));
        final origin = tester.getTopLeft(find.text('B'));
        final gesture = await _startDrag(
          tester,
          find.text('B'),
          by: const Offset(250, 0),
          pointer: 50,
        );
        expect(tester.getTopLeft(find.text('Z')).dy, _itemExtent * 3);

        await cancel(tester, 50);
        await tester.pumpAndSettle();
        expect(tester.getTopLeft(find.text('B')), origin);
        expect(tester.getTopLeft(find.text('Z')).dy, _itemExtent * 2);

        await gesture.up();
        await tester.pumpAndSettle();
        expect(state.transfers, isEmpty);
        expect(state.left, ['A', 'B', 'C', 'D']);
      }, variant: desktop);
    }

    testWidgets('stops scrolling the list', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        wrapApp(child: _TestList(itemCount: 30, controller: controller)),
      );
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Item 0')),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveBy(const Offset(0, 100));
      await tester.pump();
      await gesture.moveTo(const Offset(30, 295));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(controller.offset, greaterThan(100));

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      final offset = controller.offset;
      await tester.pump(const Duration(seconds: 1));
      expect(controller.offset, offset);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(_order(tester).first, 'Item 0');
      expect(tester.takeException(), isNull);
    }, variant: desktop);

    testWidgets('only handles Escape during the drag', (tester) async {
      var escapes = 0;
      await tester.pumpWidget(
        wrapApp(
          child: CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.escape): () => escapes++,
            },
            child: const Focus(autofocus: true, child: _TestLists()),
          ),
        ),
      );
      await tester.pump();
      Future<void> pressEscape() =>
          tester.sendKeyEvent(LogicalKeyboardKey.escape);

      await pressEscape();
      expect(escapes, 1);

      var gesture = await _startDrag(tester, find.text('A'));
      await pressEscape();
      expect(escapes, 1);
      await tester.pumpAndSettle();
      await pressEscape();
      expect(escapes, 2);
      await gesture.up();
      await tester.pumpAndSettle();

      gesture = await _startDrag(tester, find.text('A'));
      await gesture.up();
      await tester.pumpAndSettle();
      await pressEscape();
      expect(escapes, 3);

      // Removing the list ends the drag.
      gesture = await _startDrag(tester, find.text('A'));
      final state = tester.state<_TestListsState>(find.byType(_TestLists));
      state.rebuild(() => state.showLeft = false);
      await tester.pumpAndSettle();
      await pressEscape();
      expect(escapes, 4);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }, variant: desktop);
  });

  group('between lists', () {
    _TestListsState stateOf(WidgetTester tester) =>
        tester.state<_TestListsState>(find.byType(_TestLists));

    /// Drags [item] so that its center is [offset] away from the top left
    /// corner of the right list.
    Future<TestGesture> dragToRight(
      WidgetTester tester,
      Finder item,
      Offset offset,
    ) {
      return _startDrag(
        tester,
        item,
        by: const Offset(250, 0) + offset - tester.getCenter(item),
      );
    }

    testWidgets('moves an item to the position of the pointer', (tester) async {
      await tester.pumpWidget(wrapApp(child: const _TestLists()));
      final state = stateOf(tester);

      final gesture = await dragToRight(
        tester,
        find.text('B'),
        const Offset(50, 80),
      );
      // Only the items of the source list are dimmed.
      expect(_opacityOf(tester, 'B'), 0.8);
      expect(_opacityOf(tester, 'A'), 0.5);
      expect(_opacityOf(tester, 'X'), 1.0);
      // A gap is opened in the target list, and the one in the source is kept.
      expect(tester.getTopLeft(find.text('X')).dy, 0);
      expect(tester.getTopLeft(find.text('Y')).dy, _itemExtent * 2);
      expect(tester.getTopLeft(find.text('Z')).dy, _itemExtent * 3);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(state.transfers, [(const ValueKey('left'), 1, 1)]);
      expect(state.left, ['A', 'C', 'D']);
      expect(state.right, ['X', 'B', 'Y', 'Z']);
      expect(tester.getTopLeft(find.text('B')), const Offset(250, _itemExtent));
      for (final item in ['A', 'B', 'X']) {
        expect(_opacityOf(tester, item), 1.0);
      }
    }, variant: desktop);

    testWidgets('moves an item to the end, to an empty list and back', (
      tester,
    ) async {
      await tester.pumpWidget(wrapApp(child: const _TestLists(right: [])));
      final state = stateOf(tester);

      var gesture = await dragToRight(
        tester,
        find.text('A'),
        const Offset(50, 150),
      );
      await gesture.up();
      await tester.pumpAndSettle();
      expect(state.right, ['A']);

      gesture = await dragToRight(
        tester,
        find.text('B'),
        const Offset(50, 250),
      );
      await gesture.up();
      await tester.pumpAndSettle();
      expect(state.right, ['A', 'B']);

      gesture = await _startDrag(
        tester,
        find.text('A'),
        by: const Offset(-250, 0),
      );
      await gesture.up();
      await tester.pumpAndSettle();
      expect(state.left, ['A', 'C', 'D']);
      expect(state.right, ['B']);
    }, variant: desktop);

    testWidgets('preserves the state and the focus of the item', (
      tester,
    ) async {
      final node = FocusNode();
      addTearDown(node.dispose);
      await tester.pumpWidget(
        wrapApp(
          child: _TestLists(
            itemBuilder: (item) => Focus(
              focusNode: item == 'A' ? node : null,
              child: _Counter(item),
            ),
          ),
        ),
      );
      await tester.tap(find.text('A: 0'));
      node.requestFocus();
      await tester.pumpAndSettle();

      final gesture = await dragToRight(
        tester,
        find.text('A: 1'),
        const Offset(80, 30),
      );
      await gesture.up();
      await tester.pumpAndSettle();
      expect(stateOf(tester).right.first, 'A');
      expect(find.text('A: 1'), findsOneWidget);
      expect(node.hasPrimaryFocus, isTrue);
    }, variant: desktop);

    testWidgets('closes the gap when the item leaves the list', (tester) async {
      await tester.pumpWidget(wrapApp(child: const _TestLists()));
      final gesture = await dragToRight(
        tester,
        find.text('A'),
        const Offset(50, 10),
      );
      expect(tester.getTopLeft(find.text('X')).dy, _itemExtent);

      await gesture.moveBy(const Offset(-80, 0));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text('X')).dy, 0);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(stateOf(tester).transfers, isEmpty);
      expect(stateOf(tester).left, ['A', 'B', 'C', 'D']);
    }, variant: desktop);

    for (final (name, lists) in [
      ('another group', const _TestLists(rightGroup: 'other')),
      ('no group', const _TestLists(rightGroup: null)),
      ('no onItemReceived', const _TestLists(rightAcceptsItems: false)),
    ]) {
      testWidgets('a list with $name does not accept items', (tester) async {
        await tester.pumpWidget(wrapApp(child: lists));
        final gesture = await dragToRight(
          tester,
          find.text('A'),
          const Offset(50, 10),
        );
        expect(tester.getTopLeft(find.text('X')).dy, 0);
        await gesture.up();
        await tester.pumpAndSettle();
        expect(stateOf(tester).left, ['A', 'B', 'C', 'D']);
        expect(stateOf(tester).right, ['X', 'Y', 'Z']);
      }, variant: desktop);
    }

    group('a drag ends with a single event', () {
      Future<(_TestListsState, TestGesture)> startDrag(
        WidgetTester tester, {
        Offset by = const Offset(250, 0),
      }) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final gesture = await _startDrag(tester, find.text('B'), by: by);
        final state = stateOf(tester);
        expect(state.events, ['left start 1']);
        return (state, gesture);
      }

      Future<void> expectEvent(
        WidgetTester tester,
        _TestListsState state,
        String event,
      ) async {
        await tester.pumpAndSettle();
        expect(state.events, ['left start 1', event]);
        expect(tester.takeException(), isNull);
      }

      testWidgets('when dropped in its list', (tester) async {
        final (state, gesture) = await startDrag(
          tester,
          by: const Offset(0, _itemExtent * 1.2),
        );
        await gesture.up();
        await expectEvent(tester, state, 'left end 2');
      }, variant: desktop);

      testWidgets('when dropped in another list', (tester) async {
        final (state, gesture) = await startDrag(tester);
        await gesture.up();
        await expectEvent(tester, state, 'right received');
      }, variant: desktop);

      testWidgets('when dropped outside of the lists', (tester) async {
        final (state, gesture) = await startDrag(
          tester,
          by: const Offset(550, 0),
        );
        await gesture.up();
        await tester.pump();
        // The item is still moving back.
        expect(state.events, ['left start 1']);
        await expectEvent(tester, state, 'left cancel');
      }, variant: desktop);

      testWidgets('when canceled over another list', (tester) async {
        final (state, gesture) = await startDrag(tester);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await expectEvent(tester, state, 'left cancel');
        await gesture.up();
        await expectEvent(tester, state, 'left cancel');
      }, variant: desktop);

      testWidgets('when the pointer is canceled', (tester) async {
        final (state, gesture) = await startDrag(tester);
        await gesture.cancel();
        await expectEvent(tester, state, 'left cancel');
      }, variant: desktop);

      for (final isSettling in [false, true]) {
        testWidgets('when the item is removed, settling: $isSettling', (
          tester,
        ) async {
          final (state, gesture) = await startDrag(
            tester,
            // Not aligned with the gap, so that the item has to settle.
            by: const Offset(250, 10),
          );
          if (isSettling) {
            await gesture.up();
            await tester.pump(const Duration(milliseconds: 10));
            expect(state.events, ['left start 1']);
          }
          state.rebuild(() => state.left.remove('B'));
          await expectEvent(tester, state, 'left cancel');
          if (!isSettling) await gesture.up();
          await expectEvent(tester, state, 'left cancel');
        }, variant: desktop);

        testWidgets('when the target is removed, settling: $isSettling', (
          tester,
        ) async {
          final (state, gesture) = await startDrag(
            tester,
            // Not aligned with the gap, so that the item has to settle.
            by: const Offset(250, 10),
          );
          if (isSettling) {
            await gesture.up();
            await tester.pump(const Duration(milliseconds: 10));
            expect(state.events, ['left start 1']);
          }
          state.rebuild(() => state.showRight = false);
          await tester.pump();
          if (!isSettling) await gesture.up();
          await expectEvent(tester, state, 'left cancel');
          expect(state.left, ['A', 'B', 'C', 'D']);
        }, variant: desktop);
      }
    });

    group('the move label', () {
      final label = find.text('Move');

      testWidgets('is only displayed over another list', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final gesture = await _startDrag(tester, find.text('B'));
        expect(label, findsNothing);

        const pointer = Offset(350, 180);
        await gesture.moveTo(pointer);
        await tester.pump();
        final rect = tester.getRect(label);
        expect(rect.center.dx, moreOrLessEquals(pointer.dx, epsilon: 1));
        expect(rect.bottom, lessThan(pointer.dy));
        expect(rect.bottom, greaterThan(pointer.dy - 40));

        // Over neither of the lists.
        await gesture.moveTo(const Offset(600, 180));
        await tester.pump();
        expect(label, findsNothing);

        await gesture.moveTo(pointer);
        await tester.pump();
        expect(label, findsOneWidget);
        await gesture.moveTo(const Offset(100, 180));
        await tester.pump();
        expect(label, findsNothing);

        await gesture.moveTo(pointer);
        await tester.pump();
        await gesture.up();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 10));
        expect(label, findsNothing);
        await tester.pumpAndSettle();
        expect(label, findsNothing);
      }, variant: desktop);

      testWidgets('is hidden over a list that does not accept items', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrapApp(child: const _TestLists(rightAcceptsItems: false)),
        );
        final gesture = await _startDrag(tester, find.text('B'));
        await gesture.moveTo(const Offset(350, 180));
        await tester.pump();
        expect(label, findsNothing);
        await gesture.up();
        await tester.pumpAndSettle();
      }, variant: desktop);

      testWidgets('is hidden when the drag is canceled', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final gesture = await _startDrag(tester, find.text('B'));
        await gesture.moveTo(const Offset(350, 180));
        await tester.pump();
        expect(label, findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pump();
        expect(label, findsNothing);
        await tester.pumpAndSettle();
        await gesture.up();
      }, variant: desktop);

      testWidgets('is hidden when the target is removed', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final gesture = await _startDrag(tester, find.text('B'));
        await gesture.moveTo(const Offset(350, 180));
        await tester.pump();
        expect(label, findsOneWidget);
        final state = stateOf(tester);
        state.rebuild(() => state.showRight = false);
        await tester.pumpAndSettle();
        expect(label, findsNothing);
        await gesture.up();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }, variant: desktop);

      testWidgets('stays inside of the window', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final gesture = await _startDrag(tester, find.text('B'));
        await gesture.moveTo(const Offset(350, 3));
        await tester.pump();
        expect(tester.getRect(label).top, greaterThan(3));
        await gesture.up();
        await tester.pumpAndSettle();
      }, variant: desktop);

      testWidgets('is translated and follows the tooltip theme', (
        tester,
      ) async {
        const style = TextStyle(fontSize: 20, color: Color(0xFF123456));
        const decoration = BoxDecoration(color: Color(0xFF654321));
        await tester.pumpWidget(
          wrapApp(
            child: Builder(
              builder: (context) => Localizations.override(
                context: context,
                locale: const Locale('fr'),
                child: const TooltipTheme(
                  data: TooltipThemeData(
                    textStyle: style,
                    decoration: decoration,
                  ),
                  child: _TestLists(),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final gesture = await _startDrag(tester, find.text('B'));
        await gesture.moveTo(const Offset(350, 180));
        await tester.pump();
        final text = find.text('D\u00e9placer');
        final textStyle = DefaultTextStyle.of(tester.element(text)).style;
        expect(textStyle.fontSize, 20);
        expect(textStyle.color, const Color(0xFF123456));
        expect(
          find.ancestor(
            of: text,
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is DecoratedBox && widget.decoration == decoration,
            ),
          ),
          findsOneWidget,
        );
        await gesture.up();
        await tester.pumpAndSettle();
      }, variant: desktop);

      testWidgets('is configured by the list under the pointer', (
        tester,
      ) async {
        Future<void> pumpLists({bool show = true, Widget? customLabel}) {
          return tester.pumpWidget(
            wrapApp(
              child: _TestLists(showRightLabel: show, rightLabel: customLabel),
            ),
          );
        }

        const customLabel = Text('Add to favorites');
        await pumpLists(customLabel: customLabel);
        var gesture = await dragToRight(
          tester,
          find.text('B'),
          const Offset(50, 80),
        );
        expect(find.byWidget(customLabel), findsOneWidget);
        expect(label, findsNothing);

        // The label is updated during the drag.
        await pumpLists();
        await tester.pump();
        expect(find.byWidget(customLabel), findsNothing);
        expect(label, findsOneWidget);
        await pumpLists(show: false, customLabel: customLabel);
        await tester.pump();
        expect(find.byWidget(customLabel), findsNothing);
        expect(label, findsNothing);
        await gesture.up();
        await tester.pumpAndSettle();

        // The other list still displays its own label.
        gesture = await _startDrag(
          tester,
          find.text('X'),
          by: const Offset(-250, 80),
        );
        expect(label, findsOneWidget);
        await gesture.up();
        await tester.pumpAndSettle();
      }, variant: desktop);
    });

    testWidgets('scrolls a narrower target near its edge', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        wrapApp(
          child: _TestLists(
            right: [for (var i = 0; i < 20; i++) 'R$i'],
            rightWidth: 100,
            rightController: controller,
          ),
        ),
      );
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('A')),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveBy(const Offset(10, 10));
      await tester.pump();
      await gesture.moveTo(const Offset(300, 295));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(controller.offset, greaterThan(100));
      await gesture.up();
      await tester.pumpAndSettle();
      expect(stateOf(tester).right.indexOf('A'), greaterThan(6));
      expect(tester.takeException(), isNull);
    }, variant: desktop);

    group('updating the lists between the press and the drag', () {
      Future<_TestListsState> longPressAndUpdate(
        WidgetTester tester,
        void Function(List<String> items) update,
      ) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final state = stateOf(tester);
        final gesture = await tester.startGesture(
          tester.getCenter(find.text('A')),
        );
        await tester.pump(const Duration(milliseconds: 100));
        state.rebuild(() => update(state.left));
        await tester.pump();
        await tester.pump(kLongPressTimeout);
        for (var i = 0; i < 10; i++) {
          await gesture.moveBy(const Offset(0, 11));
          await tester.pump(const Duration(milliseconds: 16));
        }
        await gesture.up();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        return state;
      }

      testWidgets('drags the pressed item', (tester) async {
        final state = await longPressAndUpdate(
          tester,
          (items) => items.insert(0, 'New'),
        );
        expect(state.left.first, 'New');
        expect(state.left.indexOf('A'), greaterThan(1));
      }, variant: mobile);

      testWidgets('drags nothing if the pressed item was removed', (
        tester,
      ) async {
        final state = await longPressAndUpdate(
          tester,
          (items) => items.removeAt(0),
        );
        expect(state.left, ['B', 'C', 'D']);
      }, variant: mobile);
    });

    for (final removesSource in [true, false]) {
      testWidgets('removing a list while it scrolls, source: $removesSource', (
        tester,
      ) async {
        final controller = ScrollController();
        addTearDown(controller.dispose);
        final items = [for (var i = 0; i < 20; i++) 'I$i'];
        await tester.pumpWidget(
          wrapApp(
            child: _TestLists(
              left: removesSource ? items : const ['A'],
              right: removesSource ? const ['X'] : items,
              leftController: removesSource ? controller : null,
              rightController: removesSource ? null : controller,
            ),
          ),
        );
        final state = stateOf(tester);
        final gesture = await tester.startGesture(
          tester.getCenter(find.text(state.left.first)),
          kind: PointerDeviceKind.mouse,
        );
        await gesture.moveBy(const Offset(0, 20));
        await tester.pump();
        await gesture.moveTo(Offset(removesSource ? 50 : 300, 295));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 15));
        }
        expect(controller.offset, greaterThan(0));

        state.rebuild(
          () =>
              removesSource ? state.showLeft = false : state.showRight = false,
        );
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 15));
        }
        await gesture.up();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(state.transfers, isEmpty);
      }, variant: desktop);
    }

    testWidgets('updating the list when the item finishes settling', (
      tester,
    ) async {
      await tester.pumpWidget(wrapApp(child: const _TestLists()));
      final state = stateOf(tester);
      final gesture = await _startDrag(
        tester,
        find.text('D'),
        by: const Offset(0, -110),
      );
      await gesture.up();
      await tester.pump(const Duration(milliseconds: 10));
      // The animation completes in the same frame the list is rebuilt.
      state.rebuild(() => state.left.removeAt(0));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(state.left, ['B', 'D', 'C']);
      expect(_opacityOf(tester, 'D'), 1.0);
    }, variant: desktop);

    group('updating the lists during a drag', () {
      testWidgets('tracks an item reordered in its list', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final state = stateOf(tester);
        final gesture = await _startDrag(tester, find.text('A'));
        state.rebuild(() => state.left.setAll(0, state.left.reversed.toList()));
        await tester.pumpAndSettle();
        expect(_opacityOf(tester, 'A'), 0.8);
        expect(_opacityOf(tester, 'D'), 0.5);

        await gesture.up();
        await tester.pumpAndSettle();
        expect(state.left, ['D', 'A', 'C', 'B']);
        expect(tester.takeException(), isNull);
      }, variant: desktop);

      testWidgets('tracks an item reordered while over another list', (
        tester,
      ) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final state = stateOf(tester);
        final gesture = await dragToRight(
          tester,
          find.text('A'),
          const Offset(50, 80),
        );
        state.rebuild(() => state.left.setAll(0, state.left.reversed.toList()));
        await tester.pumpAndSettle();
        await gesture.up();
        await tester.pumpAndSettle();
        expect(state.transfers, [(const ValueKey('left'), 3, 1)]);
        expect(state.left, ['D', 'C', 'B']);
        expect(state.right, ['X', 'A', 'Y', 'Z']);
      }, variant: desktop);

      testWidgets('keeps dragging when an item is added', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final state = stateOf(tester);
        final gesture = await dragToRight(
          tester,
          find.text('B'),
          const Offset(50, 80),
        );
        state.rebuild(() => state.left.insert(0, 'New'));
        await tester.pumpAndSettle();
        expect(find.text('B'), findsOneWidget);

        await gesture.up();
        await tester.pumpAndSettle();
        expect(state.left, ['New', 'A', 'C', 'D']);
        expect(state.right, ['X', 'B', 'Y', 'Z']);
      }, variant: desktop);

      testWidgets('cancels the drag when the item is replaced', (tester) async {
        await tester.pumpWidget(wrapApp(child: const _TestLists()));
        final state = stateOf(tester);
        final gesture = await dragToRight(
          tester,
          find.text('B'),
          const Offset(50, 10),
        );
        state.rebuild(() => state.left[1] = 'New');
        await tester.pumpAndSettle();
        expect(find.text('B'), findsNothing);
        expect(tester.getTopLeft(find.text('X')).dy, 0);

        await gesture.moveBy(const Offset(0, 20));
        await gesture.up();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(state.transfers, isEmpty);
        expect(state.left, ['A', 'New', 'C', 'D']);
        expect(_opacityOf(tester, 'A'), 1.0);
      }, variant: desktop);

      for (final isSettling in [false, true]) {
        testWidgets(
          'updates the position in the target, settling: $isSettling',
          (tester) async {
            await tester.pumpWidget(wrapApp(child: const _TestLists()));
            final state = stateOf(tester);
            final gesture = await dragToRight(
              tester,
              find.text('A'),
              const Offset(50, 180),
            );
            if (isSettling) {
              await gesture.up();
              await tester.pump(const Duration(milliseconds: 10));
            }
            state.rebuild(() => state.right.removeRange(0, 2));
            if (!isSettling) {
              await tester.pumpAndSettle();
              await gesture.up();
            }
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
            expect(state.right, ['Z', 'A']);
            expect(state.left, ['B', 'C', 'D']);
          },
          variant: desktop,
        );
      }
    });

    testWidgets('the other items ignore the pointer', (tester) async {
      final hovered = <String>{};
      await tester.pumpWidget(
        wrapApp(
          child: _TestLists(
            itemBuilder: (item) => HoverButton(
              onPressed: () {},
              builder: (context, states) {
                if (states.isHovered) hovered.add(item);
                return SizedBox.expand(child: Text(item));
              },
            ),
          ),
        ),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.text('A')),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveBy(const Offset(0, 5));
      await tester.pumpAndSettle();
      hovered.clear();

      for (var i = 0; i < 12; i++) {
        await gesture.moveBy(const Offset(0, 10));
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(hovered, isEmpty);

      for (var i = 0; i < 26; i++) {
        await gesture.moveBy(const Offset(10, 0));
        await tester.pump(const Duration(milliseconds: 16));
      }
      for (var i = 0; i < 12; i++) {
        await gesture.moveBy(const Offset(0, -10));
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(hovered, isEmpty);

      await gesture.up();
      await tester.pumpAndSettle();
      await gesture.moveTo(tester.getCenter(find.text('Z')));
      await tester.pumpAndSettle();
      expect(hovered, contains('Z'));
    }, variant: desktop);

    testWidgets('removing the source during a drag cancels it', (tester) async {
      await tester.pumpWidget(wrapApp(child: const _TestLists()));
      final state = stateOf(tester);
      final gesture = await dragToRight(
        tester,
        find.text('B'),
        const Offset(50, 10),
      );
      state.rebuild(() => state.showLeft = false);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('B'), findsNothing);
      expect(tester.getTopLeft(find.text('X')).dy, 0);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(state.transfers, isEmpty);
    }, variant: desktop);
  });
}
