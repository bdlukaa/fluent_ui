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
}) async {
  final gesture = await tester.startGesture(
    tester.getCenter(finder),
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
    expect(events, ['start 0', 'end 2']);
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
}
