import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The opacity of the item being dragged.
///
/// Matches `ListViewItemReorderThemeOpacity` in WinUI.
const _kDraggedItemOpacity = 0.8;

/// The opacity of the items that are not being dragged.
///
/// Matches `ListViewItemReorderTargetThemeOpacity` in WinUI.
const _kReorderTargetOpacity = 0.5;

/// The scale of the items that are not being dragged.
///
/// Matches `ListViewItemReorderTargetThemeScale` in WinUI.
const _kReorderTargetScale = 0.95;

/// The duration of the transition between the idle and the reordering visuals.
const _kReorderAnimationDuration = Duration(milliseconds: 240);

/// A Windows-styled list whose items can be reordered by the user.
///
/// While an item is dragged, it becomes translucent and the other items are
/// dimmed and scaled down, making room for the item at its new position.
///
/// Items can be reordered in the following ways:
///
///  * With a mouse, by dragging any part of the item.
///  * With touch, on mobile platforms, by long-pressing the item before
///    dragging it.
///  * With the keyboard, by pressing `Alt + Shift` and an arrow key along the
///    [scrollDirection] while the item, or any of its descendants, is focused.
///
/// Every item must have a unique [Widget.key]. The state of an item, including
/// its focus, is preserved when it is moved.
///
/// {@tool snippet}
/// This example shows a list of contacts that can be reordered:
///
/// ```dart
/// ReorderableListView.builder(
///   itemCount: contacts.length,
///   onReorderItem: (oldIndex, newIndex) {
///     setState(() {
///       final contact = contacts.removeAt(oldIndex);
///       contacts.insert(newIndex, contact);
///     });
///   },
///   itemBuilder: (context, index) {
///     final contact = contacts[index];
///     return ListTile(
///       key: ValueKey(contact),
///       title: Text(contact),
///       onPressed: () {},
///     );
///   },
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [ListTile], a Windows-styled tile usually used as an item of a list.
///  * [ReorderableList], the unstyled list this widget is built upon.
///  * <https://learn.microsoft.com/en-us/windows/apps/design/controls/listview-and-gridview>
class ReorderableListView extends StatefulWidget {
  /// Creates a Windows-styled reorderable list from a list of [children].
  ///
  /// Every child must have a key.
  ReorderableListView({
    required List<Widget> children,
    required this.onReorderItem,
    super.key,
    this.onReorderStart,
    this.onReorderEnd,
    this.buildDefaultDragHandles = true,
    this.padding,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.controller,
    this.primary,
    this.physics,
    this.shrinkWrap = false,
  }) : itemCount = children.length,
       itemBuilder = ((context, index) => children[index]);

  /// Creates a Windows-styled reorderable list whose items are built on demand.
  ///
  /// Every widget returned by [itemBuilder] must have a key.
  const ReorderableListView.builder({
    required this.itemBuilder,
    required this.itemCount,
    required this.onReorderItem,
    super.key,
    this.onReorderStart,
    this.onReorderEnd,
    this.buildDefaultDragHandles = true,
    this.padding,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.controller,
    this.primary,
    this.physics,
    this.shrinkWrap = false,
  }) : assert(itemCount >= 0, 'itemCount must not be negative');

  /// Called, as needed, to build the items of the list.
  ///
  /// The returned widgets must have a key.
  final IndexedWidgetBuilder itemBuilder;

  /// The number of items in the list.
  final int itemCount;

  /// Called when the user moves an item from `oldIndex` to `newIndex`.
  ///
  /// `newIndex` already takes the removal of the item at `oldIndex` into
  /// account, so the item can be removed and inserted without any adjustment.
  final ReorderCallback onReorderItem;

  /// Called with the index of the item when it starts being dragged.
  ///
  /// This is not called when the item is moved with the keyboard.
  final ValueChanged<int>? onReorderStart;

  /// Called when the dragged item is dropped.
  ///
  /// The index is the position in which the item is inserted, before the item
  /// is removed from its original position. Use [onReorderItem] to update the
  /// items.
  ///
  /// This is not called when the drag is canceled nor when the item is moved
  /// with the keyboard.
  final ValueChanged<int>? onReorderEnd;

  /// Whether the whole item can be used to drag it.
  ///
  /// If false, wrap a part of the item in a [ReorderableDragStartListener] or
  /// in a [ReorderableDelayedDragStartListener] to make it draggable. Moving
  /// the items with the keyboard is always available.
  ///
  /// Defaults to `true`.
  final bool buildDefaultDragHandles;

  /// The amount of space by which to inset the items.
  final EdgeInsetsGeometry? padding;

  /// {@macro flutter.widgets.scroll_view.scrollDirection}
  final Axis scrollDirection;

  /// {@macro flutter.widgets.scroll_view.reverse}
  final bool reverse;

  /// {@macro flutter.widgets.scroll_view.controller}
  final ScrollController? controller;

  /// {@macro flutter.widgets.scroll_view.primary}
  final bool? primary;

  /// {@macro flutter.widgets.scroll_view.physics}
  final ScrollPhysics? physics;

  /// {@macro flutter.widgets.scroll_view.shrinkWrap}
  final bool shrinkWrap;

  @override
  State<ReorderableListView> createState() => _ReorderableListViewState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IntProperty('itemCount', itemCount))
      ..add(
        FlagProperty(
          'buildDefaultDragHandles',
          value: buildDefaultDragHandles,
          defaultValue: true,
          ifFalse: 'no default drag handles',
        ),
      )
      ..add(DiagnosticsProperty('padding', padding, defaultValue: null))
      ..add(
        EnumProperty<Axis>(
          'scrollDirection',
          scrollDirection,
          defaultValue: Axis.vertical,
        ),
      )
      ..add(
        FlagProperty(
          'reverse',
          value: reverse,
          defaultValue: false,
          ifTrue: 'reversed',
        ),
      )
      ..add(DiagnosticsProperty('controller', controller, defaultValue: null))
      ..add(DiagnosticsProperty('primary', primary, defaultValue: null))
      ..add(DiagnosticsProperty('physics', physics, defaultValue: null))
      ..add(
        FlagProperty(
          'shrinkWrap',
          value: shrinkWrap,
          defaultValue: false,
          ifTrue: 'shrink-wrapping',
        ),
      );
  }
}

class _ReorderableListViewState extends State<ReorderableListView> {
  /// The index of the item being dragged, or null if there is none.
  final _dragIndex = ValueNotifier<int?>(null);

  @override
  void dispose() {
    _dragIndex.dispose();
    super.dispose();
  }

  void _handleReorderStart(int index) {
    _dragIndex.value = index;
    widget.onReorderStart?.call(index);
  }

  void _handleReorderEnd(int index) {
    _dragIndex.value = null;
    widget.onReorderEnd?.call(index);
  }

  void _handleProxyRemoved() {
    if (mounted) _dragIndex.value = null;
  }

  Widget _buildItem(BuildContext context, int index) {
    final item = widget.itemBuilder(context, index);
    assert(
      item.key != null,
      'Every item of a ReorderableListView must have a key.',
    );

    return _ReorderableListViewItem(
      key: _ReorderableItemKey(item.key!, this),
      index: index,
      itemCount: widget.itemCount,
      dragIndex: _dragIndex,
      scrollDirection: widget.scrollDirection,
      reverse: widget.reverse,
      draggable: widget.buildDefaultDragHandles,
      onReorderItem: widget.onReorderItem,
      child: item,
    );
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    assert(debugCheckHasDirectionality(context));

    return ReorderableList(
      itemCount: widget.itemCount,
      itemBuilder: _buildItem,
      onReorderItem: widget.onReorderItem,
      onReorderStart: _handleReorderStart,
      onReorderEnd: _handleReorderEnd,
      proxyDecorator: (child, index, animation) {
        return _DragProxy(onRemoved: _handleProxyRemoved, child: child);
      },
      padding: widget.padding,
      scrollDirection: widget.scrollDirection,
      reverse: widget.reverse,
      controller: widget.controller,
      primary: widget.primary,
      physics: widget.physics,
      shrinkWrap: widget.shrinkWrap,
    );
  }
}

/// Identifies an item regardless of its index.
///
/// [ReorderableList] discards the state of an item when its index changes. A
/// global key preserves it, both when the item is moved in the list and when it
/// is moved to the overlay to be dragged.
@optionalTypeArgs
class _ReorderableItemKey extends GlobalObjectKey {
  const _ReorderableItemKey(this.itemKey, this.list) : super(itemKey);

  final Key itemKey;
  final _ReorderableListViewState list;

  @override
  bool operator ==(Object other) {
    return other is _ReorderableItemKey &&
        other.itemKey == itemKey &&
        other.list == list;
  }

  @override
  int get hashCode => Object.hash(itemKey, list);
}

/// Wraps the dragged item and reports when it leaves the overlay.
///
/// [ReorderableList.onReorderEnd] is not called when the drag is canceled, but
/// the dragged item is always removed from the overlay.
class _DragProxy extends StatefulWidget {
  const _DragProxy({required this.onRemoved, required this.child});

  final VoidCallback onRemoved;
  final Widget child;

  @override
  State<_DragProxy> createState() => _DragProxyState();
}

class _DragProxyState extends State<_DragProxy> {
  @override
  void dispose() {
    final onRemoved = widget.onRemoved;
    // The items can not be rebuilt while the tree is being finalized.
    WidgetsBinding.instance.addPostFrameCallback((_) => onRemoved());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// An item of a [ReorderableListView], with its drag handle, its keyboard
/// shortcuts and its reordering visuals.
class _ReorderableListViewItem extends StatefulWidget {
  const _ReorderableListViewItem({
    required this.index,
    required this.itemCount,
    required this.dragIndex,
    required this.scrollDirection,
    required this.reverse,
    required this.draggable,
    required this.onReorderItem,
    required this.child,
    super.key,
  });

  final int index;
  final int itemCount;
  final ValueListenable<int?> dragIndex;
  final Axis scrollDirection;
  final bool reverse;
  final bool draggable;
  final ReorderCallback onReorderItem;
  final Widget child;

  @override
  State<_ReorderableListViewItem> createState() =>
      _ReorderableListViewItemState();
}

class _ReorderableListViewItemState extends State<_ReorderableListViewItem> {
  void _moveBy(int offset) {
    final newIndex = widget.index + offset;
    if (widget.dragIndex.value != null ||
        newIndex < 0 ||
        newIndex >= widget.itemCount) {
      return;
    }

    widget.onReorderItem(widget.index, newIndex);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final theme = FluentTheme.of(context);
      Scrollable.ensureVisible(
        context,
        duration: theme.fastAnimationDuration,
        curve: theme.animationCurve,
        alignmentPolicy: offset > 0
            ? ScrollPositionAlignmentPolicy.keepVisibleAtEnd
            : ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      );
    });
  }

  Map<ShortcutActivator, VoidCallback> _shortcuts(BuildContext context) {
    final (backwardKey, forwardKey) = switch (widget.scrollDirection) {
      Axis.vertical => (
        LogicalKeyboardKey.arrowUp,
        LogicalKeyboardKey.arrowDown,
      ),
      Axis.horizontal => (
        LogicalKeyboardKey.arrowLeft,
        LogicalKeyboardKey.arrowRight,
      ),
    };
    final isRtl =
        widget.scrollDirection == Axis.horizontal &&
        Directionality.of(context) == TextDirection.rtl;
    final step = isRtl != widget.reverse ? -1 : 1;

    return {
      SingleActivator(backwardKey, alt: true, shift: true): () =>
          _moveBy(-step),
      SingleActivator(forwardKey, alt: true, shift: true): () => _moveBy(step),
    };
  }

  @override
  Widget build(BuildContext context) {
    final curve = FluentTheme.of(context).animationCurve;

    final Widget item = CallbackShortcuts(
      bindings: _shortcuts(context),
      child: ValueListenableBuilder<int?>(
        valueListenable: widget.dragIndex,
        builder: (context, dragIndex, child) {
          final (opacity, scale) = switch (dragIndex) {
            null => (1.0, 1.0),
            final index when index == widget.index => (
              _kDraggedItemOpacity,
              1.0,
            ),
            _ => (_kReorderTargetOpacity, _kReorderTargetScale),
          };
          return AnimatedOpacity(
            opacity: opacity,
            duration: _kReorderAnimationDuration,
            curve: curve,
            child: AnimatedScale(
              scale: scale,
              duration: _kReorderAnimationDuration,
              curve: curve,
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );

    return switch (defaultTargetPlatform) {
      TargetPlatform.android ||
      TargetPlatform.iOS ||
      TargetPlatform.fuchsia => ReorderableDelayedDragStartListener(
        index: widget.index,
        enabled: widget.draggable,
        child: item,
      ),
      TargetPlatform.linux ||
      TargetPlatform.macOS ||
      TargetPlatform.windows => ReorderableDragStartListener(
        index: widget.index,
        enabled: widget.draggable,
        child: item,
      ),
    };
  }
}
