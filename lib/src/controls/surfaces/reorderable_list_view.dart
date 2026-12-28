import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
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

/// How fast a list scrolls when an item is dragged near its edges.
///
/// Matches the default of [SliverReorderableList].
const _kAutoScrollVelocityScalar = 50.0;

/// The distance between the pointer and the label displayed above it when an
/// item is dragged to another list.
const _kMoveLabelOffset = 10.0;

/// Signature for when an item is moved from a [ReorderableListView] to another.
///
/// `source` is the [Widget.key] of the list the item comes from. `oldIndex` is
/// the index of the item in that list, and `newIndex` is the index at which it
/// must be inserted in the list that receives it.
typedef ReorderableListItemReceivedCallback =
    void Function(Key? source, int oldIndex, int newIndex);

/// A Windows-styled list whose items can be reordered by the user.
///
/// While an item is dragged, it becomes translucent and the other items are
/// dimmed and scaled down, making room for the item at its new position.
///
/// Items can be reordered in the following ways:
///
///  * With a mouse, by dragging any part of the item.
///  * With touch or a stylus, by long-pressing the item before dragging it.
///  * With the keyboard, by pressing `Alt + Shift` and an arrow key along the
///    [scrollDirection] while the item, or any of its descendants, is focused.
///
/// Every item must have a unique [Widget.key]. The state of an item, including
/// its focus, is preserved when it is moved.
///
/// Dropping an item outside of the list leaves the item where it was. A drag can
/// also be canceled by pressing `Escape` or the right mouse button.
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
/// ## Moving items between lists
///
/// Lists with the same [group] can exchange items by dragging them from one
/// list to another. The list that receives the item calls its
/// [onItemReceived], which must update both lists.
///
/// While an item is over another list, a label next to the pointer indicates
/// that it is going to be moved. The list under the pointer configures it with
/// [showMoveLabel] and [moveLabel].
///
/// The keys of the items must be unique among all the lists of the [group]. A
/// list only accepts items over the area it occupies, so give a size to the
/// lists that can be empty.
///
/// {@tool snippet}
/// This example shows how to receive an item from another list:
///
/// ```dart
/// ReorderableListView.builder(
///   group: 'contacts',
///   itemCount: favorites.length,
///   onReorderItem: (oldIndex, newIndex) {
///     setState(() {
///       favorites.insert(newIndex, favorites.removeAt(oldIndex));
///     });
///   },
///   onItemReceived: (source, oldIndex, newIndex) {
///     setState(() {
///       favorites.insert(newIndex, contacts.removeAt(oldIndex));
///     });
///   },
///   itemBuilder: (context, index) {
///     return ListTile(
///       key: ValueKey(favorites[index]),
///       title: Text(favorites[index]),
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
///  * [ReorderableList], an unstyled list whose items can be reordered.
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
    this.onReorderCancel,
    this.group,
    this.onItemReceived,
    this.showMoveLabel = true,
    this.moveLabel,
    this.draggedItemColor,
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
    this.onReorderCancel,
    this.group,
    this.onItemReceived,
    this.showMoveLabel = true,
    this.moveLabel,
    this.draggedItemColor,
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

  /// Called with the new index of the dragged item when it is dropped in this
  /// list, even if its position did not change.
  ///
  /// Use [onReorderItem] to update the items.
  ///
  /// This is not called when the item is moved with the keyboard.
  ///
  /// See also:
  ///
  ///  * [onReorderCancel], called instead when the drag is canceled.
  ///  * [onItemReceived], called instead on the other list when the item is
  ///    moved to it.
  final ValueChanged<int>? onReorderEnd;

  /// Called when an item of this list was dragged, but not moved.
  ///
  /// This happens when the item is dropped outside of the lists that accept it,
  /// when the user cancels the drag with `Escape` or the right mouse button, and
  /// when the item is removed from this list while it is dragged.
  ///
  /// Like [onReorderEnd], this is called when the item is back in its place. It
  /// can be used to undo what was done in [onReorderStart].
  ///
  /// This is not called if this list is removed during the drag.
  final VoidCallback? onReorderCancel;

  /// Identifies the lists that can exchange items.
  ///
  /// Items can be dragged between the lists whose groups are equal. If null,
  /// the items can not leave this list, and it does not accept other items.
  ///
  /// See also:
  ///
  ///  * [onItemReceived], which must be set for the list to accept items.
  final Object? group;

  /// Called when an item of another list of the same [group] is dropped in this
  /// list.
  ///
  /// The item must be removed from the source list and inserted in this list,
  /// preferably in the same frame, so that its state is preserved.
  ///
  /// If null, this list does not accept items from other lists, but its items
  /// can still be moved to them.
  final ReorderableListItemReceivedCallback? onItemReceived;

  /// Whether to display a label next to the pointer while an item of another
  /// list is dragged over this list.
  ///
  /// Defaults to `true`.
  ///
  /// See also:
  ///
  ///  * [moveLabel], the content of the label.
  final bool showMoveLabel;

  /// The content of the label displayed next to the pointer while an item of
  /// another list is dragged over this list.
  ///
  /// Usually a [Text] that describes what happens if the item is dropped. If
  /// null, defaults to a localized "Move".
  ///
  /// The box around the label can be customized with a [TooltipTheme].
  ///
  /// See also:
  ///
  ///  * [showMoveLabel], which can be used to hide the label.
  final Widget? moveLabel;

  /// The color displayed behind an item of this list while it is dragged.
  ///
  /// It follows the [ListTile.shape] and the [ListTile.margin] of the item if it
  /// is a [ListTile]. Otherwise, it fills the whole item with the default shape
  /// of a tile.
  ///
  /// If null, defaults to [ResourceDictionary.subtleFillColorSecondary], which
  /// is the color of a hovered [ListTile]. Use a transparent color to remove it.
  final Color? draggedItemColor;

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
      ..add(DiagnosticsProperty('group', group, defaultValue: null))
      ..add(
        FlagProperty(
          'showMoveLabel',
          value: showMoveLabel,
          defaultValue: true,
          ifFalse: 'no move label',
        ),
      )
      ..add(
        FlagProperty(
          'buildDefaultDragHandles',
          value: buildDefaultDragHandles,
          defaultValue: true,
          ifFalse: 'no default drag handles',
        ),
      )
      ..add(
        ColorProperty('draggedItemColor', draggedItemColor, defaultValue: null),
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

class _ReorderableListViewState extends State<ReorderableListView>
    with TickerProviderStateMixin {
  final _sliverKey = GlobalKey<_ReorderableSliverState>();

  /// Shows the dragged item of this list above everything else.
  final _overlayController = OverlayPortalController(
    debugLabel: 'ReorderableListView',
  );

  /// The index of the item of this list being dragged, or null if there is
  /// none. Drives the visuals of the items.
  final _dragIndex = ValueNotifier<int?>(null);

  /// The space opened between the items for the dragged item, or null if no
  /// item is dragged over this list.
  final _gap = ValueNotifier<_Gap?>(null);

  /// Whether the items slide when [_gap] changes.
  ///
  /// This is false when the drag ends, because the items are already at the
  /// position in which they are going to be laid out.
  bool _animateGap = false;

  /// The visible items, by index.
  final _items = <int, _ReorderableItemState>{};

  /// The drag of an item of this list, or of an item over this list.
  _ReorderDrag? _drag;

  MultiDragGestureRecognizer? _recognizer;
  int? _recognizerPointer;

  EdgeDraggingAutoScroller? _autoScroller;

  @override
  void didUpdateWidget(ReorderableListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final drag = _drag;
    if (drag == null) return;

    if (drag.source == this) {
      final index = _indexOf(drag.itemKey, drag.index);
      if (index == null) {
        // The overlay can not be hidden while the tree is being built.
        WidgetsBinding.instance.addPostFrameCallback((_) => drag.cancel());
        return;
      }
      drag.updateIndex(index);
    }
    drag.markItemsUpdated();
  }

  @override
  void dispose() {
    _drag?._handleListDisposed(this);
    _stopAutoScroll();
    _recognizer?.dispose();
    _dragIndex.dispose();
    _gap.dispose();
    super.dispose();
  }

  RenderBox get _box => context.findRenderObject()! as RenderBox;

  ScrollableState get _scrollable => Scrollable.of(_sliverKey.currentContext!);

  AxisDirection get _axisDirection => _scrollable.axisDirection;

  /// Whether the item of [drag] can be dropped in this list.
  bool _accepts(_ReorderDrag drag) {
    return drag.source == this ||
        (widget.group != null &&
            widget.group == drag.source.widget.group &&
            widget.onItemReceived != null);
  }

  /// Identifies the item regardless of its index and, if this list belongs to
  /// a group, of its list.
  Key _contentKey(Key itemKey) =>
      _ItemContentKey(itemKey, widget.group ?? this);

  /// The index of the item identified by [itemKey], or null if there is none.
  ///
  /// The items are searched from the closest to the farthest from [hint], which
  /// is the last known index of the item. If the item was not moved, no other
  /// item is built.
  int? _indexOf(Key itemKey, int hint) {
    bool isAt(int index) =>
        index >= 0 &&
        index < widget.itemCount &&
        widget.itemBuilder(context, index).key == itemKey;

    if (isAt(hint)) return hint;
    final maxDistance = math.max(hint, widget.itemCount);
    for (var distance = 1; distance <= maxDistance; distance++) {
      if (isAt(hint - distance)) return hint - distance;
      if (isAt(hint + distance)) return hint + distance;
    }
    return null;
  }

  void _startItemDrag(
    int index,
    PointerDownEvent event,
    MultiDragGestureRecognizer recognizer,
  ) {
    final drag = _drag;
    // Drag handles can be nested. The innermost one, which is notified first,
    // handles the pointer.
    if (_recognizerPointer == event.pointer || drag != null) {
      recognizer.dispose();
      // The next drag starts from the updated list.
      if (drag != null && drag.isSettling) drag.scheduleCompletion();
      return;
    }

    final itemKey = _items[index]?.widget.child?.child.key;
    _recognizer?.dispose();
    _recognizerPointer = event.pointer;
    _recognizer = recognizer
      ..onStart = ((position) =>
          _handleDragStart(itemKey, event.pointer, position))
      ..addPointer(event);
  }

  Drag? _handleDragStart(Key? itemKey, int pointer, Offset position) {
    if (!mounted || _drag != null || itemKey == null) return null;
    // The items may have changed since the pointer was pressed.
    final item = _items.values
        .where((item) => item.widget.child?.child.key == itemKey)
        .firstOrNull;
    if (item == null) return null;

    final index = item.widget.index;
    final drag = _ReorderDrag(
      source: this,
      item: item,
      pointer: pointer,
      position: position,
    );
    _drag = drag;
    _dragIndex.value = index;
    _updateGap(drag, index);
    _overlayController.show();
    widget.onReorderStart?.call(index);
    return drag;
  }

  /// Opens a gap for [drag] at [index].
  void _updateGap(_ReorderDrag drag, int index) {
    final isEntering = _drag != drag;
    _animateGap = true;
    _drag = drag;
    _gap.value = (
      from: drag.source == this ? drag.index : null,
      to: index,
      extent: drag.extentAlong(widget.scrollDirection),
      isSettling: drag.isSettling,
    );
    // Makes room for the item at the end of the list.
    if (isEntering && drag.source != this) setState(() {});
  }

  /// Closes the gap opened for an item of another list.
  void _handleDragLeave() {
    _stopAutoScroll();
    setState(() {
      _animateGap = true;
      _drag = null;
      _gap.value = null;
    });
  }

  void _handleDragFinished() {
    _stopAutoScroll();
    if (_overlayController.isShowing) _overlayController.hide();
    setState(() {
      _animateGap = false;
      _drag = null;
      _gap.value = null;
      _dragIndex.value = null;
    });
  }

  void _stopAutoScroll() {
    _autoScroller?.stopAutoScroll();
    _autoScroller = null;
  }

  /// Scrolls the list if the item is dragged near its edges.
  void _autoScrollIfNecessary(_ReorderDrag drag) {
    final scrollable = _scrollable;
    if (_autoScroller?.scrollable != scrollable) {
      _stopAutoScroll();
      _autoScroller = EdgeDraggingAutoScroller(
        scrollable,
        velocityScalar: _kAutoScrollVelocityScalar,
        onScrollViewScrolled: () {
          if (_drag == drag && !drag.isSettling) drag.updateTarget();
        },
      );
    }

    // The item can be larger than this list if it comes from another one.
    final isVertical = widget.scrollDirection == Axis.vertical;
    final viewportExtent = isVertical ? _box.size.height : _box.size.width;
    final extent = clampDouble(
      drag.extentAlong(widget.scrollDirection),
      0,
      viewportExtent / 2,
    );
    _autoScroller!.startAutoScrollIfNecessary(
      Rect.fromCenter(
        center: drag.position,
        width: isVertical ? 0 : extent,
        height: isVertical ? extent : 0,
      ),
    );
  }

  /// The distance of the leading edge of [rect] along the scroll direction.
  double _leadingEdge(Rect rect) => switch (_axisDirection) {
    AxisDirection.down => rect.top,
    AxisDirection.up => -rect.bottom,
    AxisDirection.right => rect.left,
    AxisDirection.left => -rect.right,
  };

  /// The rect of an item relative to this list, regardless of the gap, or null
  /// if the item is not laid out.
  Rect? _itemRect(_ReorderableItemState? item) {
    final box = item?.context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;

    // Items that are kept alive have no position while they are off-screen.
    RenderObject child = box;
    var parent = child.parent;
    while (parent != null && parent is! RenderSliverMultiBoxAdaptor) {
      child = parent;
      parent = child.parent;
    }
    if (parent is! RenderSliverMultiBoxAdaptor ||
        !parent.paintsChild(child as RenderBox)) {
      return null;
    }
    return box.localToGlobal(Offset.zero, ancestor: _box) & box.size;
  }

  /// The items laid out in this list, except for the dragged one, as if the
  /// dragged item was removed.
  Iterable<({int index, double start, Rect rect})> _remainingItems(
    _ReorderDrag drag,
  ) sync* {
    final from = drag.source == this ? drag.index : null;
    final extent = drag.extentAlong(widget.scrollDirection);
    for (final index in _items.keys.toList()..sort()) {
      if (index == from || index >= widget.itemCount) continue;
      final rect = _itemRect(_items[index]);
      if (rect == null) continue;
      final isAfter = from != null && index > from;
      yield (
        index: isAfter ? index - 1 : index,
        start: _leadingEdge(rect) - (isAfter ? extent : 0),
        rect: rect,
      );
    }
  }

  double _extentOf(Rect rect) =>
      widget.scrollDirection == Axis.vertical ? rect.height : rect.width;

  /// The index in which [drag] would be inserted if it was dropped.
  int _insertionIndex(_ReorderDrag drag) {
    final topLeft = _box.globalToLocal(drag.topLeft);
    final leadingEdge = _leadingEdge(topLeft & drag.size);

    int? lastIndex;
    for (final (:index, :start, :rect) in _remainingItems(drag)) {
      if (start + _extentOf(rect) / 2 >= leadingEdge) return index;
      lastIndex = index;
    }
    if (lastIndex != null) return lastIndex + 1;
    return drag.source == this ? drag.index : 0;
  }

  /// The global position of the gap at [index], or null if it is not visible.
  Offset? _gapPosition(_ReorderDrag drag, int index) {
    final extent = drag.extentAlong(widget.scrollDirection);
    // The dragged item leaves its space empty, and so does the end of the list
    // it is dragged over.
    final placeholderIndex = drag.source == this
        ? drag.index
        : widget.itemCount;

    double? start;
    Rect? reference;
    if (index == placeholderIndex) {
      reference = _itemRect(_items[placeholderIndex]);
      if (reference != null) start = _leadingEdge(reference);
    }
    if (start == null) {
      for (final item in _remainingItems(drag)) {
        if (item.index == index) {
          start = item.start;
        } else if (item.index == index - 1) {
          start = item.start + _extentOf(item.rect);
        } else {
          continue;
        }
        reference = item.rect;
        break;
      }
    }
    if (start == null || reference == null) return null;

    return _box.localToGlobal(switch (_axisDirection) {
      AxisDirection.down => Offset(reference.left, start),
      AxisDirection.up => Offset(reference.left, -start - extent),
      AxisDirection.right => Offset(start, reference.top),
      AxisDirection.left => Offset(-start - extent, reference.top),
    });
  }

  Widget _buildItem(BuildContext context, int index) {
    if (index >= widget.itemCount) {
      return _ReorderableItem(list: this, index: index);
    }

    return _ReorderableItem(
      list: this,
      index: index,
      child: _buildContent(context, index),
    );
  }

  _ItemContent _buildContent(BuildContext context, int index) {
    final item = widget.itemBuilder(context, index);
    assert(
      item.key != null,
      'Every item of a ReorderableListView must have a key.',
    );

    return _ItemContent(
      key: _contentKey(item.key!),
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

  /// Builds the dragged item, and its label, in the overlay.
  ///
  /// The item is still a descendant of this list, so it keeps its inherited
  /// dependencies. The exception is the [Scrollable] of the list, because the
  /// item must outlive its slot, which is disposed when it is scrolled away.
  Widget _buildDraggedItem(BuildContext context) {
    final drag = _drag;
    if (drag == null || drag.index >= widget.itemCount) {
      return const SizedBox.shrink();
    }
    final content = _buildContent(context, drag.index);
    // The item was removed, and the drag is about to be canceled.
    if (content.child.key != drag.itemKey) return const SizedBox.shrink();

    final overlay = Overlay.of(context).context;
    return Positioned.fill(
      // Lets the pointer reach the lists behind the item.
      child: IgnorePointer(
        child: ListenableBuilder(
          listenable: drag,
          builder: (context, child) {
            final overlayBox = overlay.findRenderObject()! as RenderBox;
            final offset = overlayBox.globalToLocal(drag.visualPosition);
            final receiver = drag.receiver?.widget;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: offset.dx,
                  top: offset.dy,
                  width: drag.size.width,
                  height: drag.size.height,
                  child: child!,
                ),
                if (receiver != null && receiver.showMoveLabel)
                  Positioned.fill(
                    child: CustomSingleChildLayout(
                      delegate: _MoveLabelLayoutDelegate(
                        overlayBox.globalToLocal(drag.position),
                      ),
                      child: _MoveLabel(child: receiver.moveLabel),
                    ),
                  ),
              ],
            );
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              _DraggedItemBackground(
                item: content.child,
                color: widget.draggedItemColor,
              ),
              content,
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    assert(debugCheckHasDirectionality(context));
    assert(debugCheckHasOverlay(context));

    final drag = _drag;
    final hasTrailingGap = drag != null && drag.source != this;

    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: _buildDraggedItem,
      // Allows a drag to find the list under the pointer.
      child: MetaData(
        metaData: this,
        behavior: HitTestBehavior.translucent,
        child: CustomScrollView(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          controller: widget.controller,
          primary: widget.primary,
          physics: widget.physics,
          shrinkWrap: widget.shrinkWrap,
          slivers: [
            SliverPadding(
              padding: widget.padding ?? EdgeInsetsDirectional.zero,
              sliver: _ReorderableSliver(
                key: _sliverKey,
                list: this,
                itemCount: widget.itemCount + (hasTrailingGap ? 1 : 0),
                itemBuilder: _buildItem,
                onReorderItem: widget.onReorderItem,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The background of the dragged item.
///
/// The item does not react to the pointer while it is dragged, so it would lose
/// the background it had when it was hovered.
class _DraggedItemBackground extends StatelessWidget {
  const _DraggedItemBackground({required this.item, required this.color});

  final Widget item;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final (shape, margin) = switch (item) {
      ListTile(:final shape, :final margin) => (shape, margin),
      _ => (kDefaultListTileShape, null),
    };
    return Container(
      margin: margin,
      decoration: ShapeDecoration(
        shape: shape,
        color:
            color ?? FluentTheme.of(context).resources.subtleFillColorSecondary,
      ),
    );
  }
}

/// Places the [_MoveLabel] above the pointer, or below it if there is not enough
/// space, without leaving the overlay.
class _MoveLabelLayoutDelegate extends SingleChildLayoutDelegate {
  const _MoveLabelLayoutDelegate(this.pointer);

  final Offset pointer;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    return positionDependentBox(
      size: size,
      childSize: childSize,
      target: pointer,
      verticalOffset: _kMoveLabelOffset,
      preferBelow: false,
    );
  }

  @override
  bool shouldRelayout(_MoveLabelLayoutDelegate oldDelegate) =>
      pointer != oldDelegate.pointer;
}

/// Indicates that the dragged item is going to be moved to another list.
///
/// Like in WinUI, it is not displayed when the item is reordered in its list,
/// and it does not look exactly like a [Tooltip]: the text is larger, and the
/// box has a border instead of a shadow.
class _MoveLabel extends StatelessWidget {
  const _MoveLabel({this.child});

  /// The content of the label, or null to use the default one.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    // [TooltipTheme.of] would also include the defaults of [Tooltip].
    final style = theme.tooltipTheme.merge(
      context.dependOnInheritedWidgetOfExactType<TooltipTheme>()?.data,
    );

    var child = this.child;
    if (child == null) {
      assert(debugCheckHasFluentLocalizations(context));
      child = Text(FluentLocalizations.of(context).moveActionLabel);
    }

    return Container(
      constraints: BoxConstraints(
        minHeight: style.height ?? 0,
        maxWidth: style.maxWidth ?? double.infinity,
      ),
      decoration:
          style.decoration ??
          BoxDecoration(
            color: theme.menuColor,
            border: Border.all(
              color: theme.resources.controlStrokeColorSecondary,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(4)),
          ),
      padding:
          style.padding ??
          const EdgeInsetsDirectional.symmetric(horizontal: 8, vertical: 6),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: DefaultTextStyle.merge(
          style: theme.typography.body?.merge(style.textStyle),
          child: child,
        ),
      ),
    );
  }
}

/// The space opened in a list for the dragged item.
///
/// `from` is the index of the dragged item, or null if it belongs to another
/// list. `to` is the index the item would have if it was dropped. `isSettling`
/// is whether the item was already dropped, and is moving to the gap.
typedef _Gap = ({int? from, int to, double extent, bool isSettling});

/// The sliver that lays out the items.
///
/// Extending [SliverReorderableList] allows [ReorderableDragStartListener] and
/// [ReorderableDelayedDragStartListener] to be used as drag handles. The drag
/// itself is handled by [_ReorderDrag], because [SliverReorderableList] can
/// only move an item along its own axis.
class _ReorderableSliver extends SliverReorderableList {
  const _ReorderableSliver({
    required this.list,
    required super.itemBuilder,
    required super.itemCount,
    required super.onReorderItem,
    super.key,
  });

  final _ReorderableListViewState list;

  @override
  SliverReorderableListState createState() => _ReorderableSliverState();
}

class _ReorderableSliverState extends SliverReorderableListState {
  _ReorderableListViewState get _list => (widget as _ReorderableSliver).list;

  @override
  void startItemDragReorder({
    required int index,
    required PointerDownEvent event,
    required MultiDragGestureRecognizer recognizer,
  }) => _list._startItemDrag(index, event, recognizer);

  // The drags are canceled by the list, when needed.
  @override
  void cancelReorder() {}

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: widget.itemCount,
      itemBuilder: widget.itemBuilder,
    );
  }
}

/// The slot of an item in the list.
///
/// Slides the item to open a gap for the dragged item, and leaves an empty
/// space in the place of the dragged item, which is displayed in the overlay.
class _ReorderableItem extends StatefulWidget {
  const _ReorderableItem({required this.list, required this.index, this.child});

  final _ReorderableListViewState list;
  final int index;

  /// The content of the item, or null if this is the space at the end of a list
  /// that is about to receive an item.
  final _ItemContent? child;

  @override
  State<_ReorderableItem> createState() => _ReorderableItemState();
}

class _ReorderableItemState extends State<_ReorderableItem> {
  void _unregister(_ReorderableItem widget) {
    if (widget.list._items[widget.index] == this) {
      widget.list._items.remove(widget.index);
    }
  }

  @override
  void initState() {
    super.initState();
    widget.list._items[widget.index] = this;
  }

  @override
  void didUpdateWidget(_ReorderableItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) _unregister(oldWidget);
    widget.list._items[widget.index] = this;
  }

  @override
  void dispose() {
    _unregister(widget);
    super.dispose();
  }

  /// How much the item is shifted, in number of gaps.
  int _shift(_Gap gap) {
    final index = widget.index;
    return switch (gap.from) {
      null => index >= gap.to ? 1 : 0,
      final from when index < from && index >= gap.to => 1,
      final from when index > from && index <= gap.to => -1,
      _ => 0,
    };
  }

  @override
  Widget build(BuildContext context) {
    final list = widget.list;
    final isVertical = list.widget.scrollDirection == Axis.vertical;

    return ValueListenableBuilder<_Gap?>(
      valueListenable: list._gap,
      builder: (context, gap, _) {
        final child = widget.child;
        if (gap != null &&
            (child == null ||
                gap.from == widget.index ||
                list._drag?.contentKey == child.key)) {
          return SizedBox(
            width: isVertical ? null : gap.extent,
            height: isVertical ? gap.extent : null,
          );
        }
        if (child == null) return const SizedBox.shrink();

        final isReversed = axisDirectionIsReversed(list._axisDirection);
        final shift = gap == null ? 0.0 : _shift(gap) * gap.extent;
        return TweenAnimationBuilder<double>(
          tween: Tween(end: isReversed ? -shift : shift),
          duration: list._animateGap
              ? _kReorderAnimationDuration
              : Duration.zero,
          curve: FluentTheme.of(context).animationCurve,
          builder: (context, offset, child) => Transform.translate(
            offset: isVertical ? Offset(0, offset) : Offset(offset, 0),
            child: child,
          ),
          // Only the lists react to the pointer while an item is dragged.
          child: IgnorePointer(
            ignoring: gap != null && !gap.isSettling,
            child: child,
          ),
        );
      },
    );
  }
}

/// Identifies the content of an item regardless of its index.
///
/// This preserves the state of the item when it is moved in the list, to
/// another list of the same group, or to the overlay to be dragged.
@optionalTypeArgs
class _ItemContentKey extends GlobalObjectKey {
  const _ItemContentKey(this.itemKey, this.scope) : super(itemKey);

  final Key itemKey;

  /// The group in which [itemKey] is unique, or the list if it has no group.
  final Object scope;

  @override
  bool operator ==(Object other) {
    return other is _ItemContentKey &&
        other.itemKey == itemKey &&
        other.scope == scope;
  }

  @override
  int get hashCode => Object.hash(itemKey, scope);
}

/// The drag of an item, from the moment it is picked up until it settles at its
/// new position.
///
/// Notifies its listeners when [visualPosition] changes.
class _ReorderDrag extends ChangeNotifier implements Drag {
  _ReorderDrag({
    required this.source,
    required _ReorderableItemState item,
    required this.pointer,
    required this.position,
  }) : _index = item.widget.index,
       _insertIndex = item.widget.index,
       itemKey = item.widget.child!.child.key!,
       contentKey = item.widget.child!.key!,
       _target = source {
    final box = item.context.findRenderObject()! as RenderBox;
    size = box.size;
    _grabOffset = position - box.localToGlobal(Offset.zero);

    FocusManager.instance.addEarlyKeyEventHandler(_handleKeyEvent);
    GestureBinding.instance.pointerRouter.addRoute(
      pointer,
      _handlePointerEvent,
    );
  }

  /// The list the item belongs to.
  final _ReorderableListViewState source;

  /// The key given to the item by the user, which identifies it in [source].
  final Key itemKey;

  /// The key of the [_ItemContent] of the item.
  final Key contentKey;

  /// The index of the item in [source].
  int get index => _index;
  int _index;

  /// The pointer that drags the item.
  final int pointer;

  /// The global position of the pointer.
  Offset position;

  /// The size of the item.
  late final Size size;

  late final Offset _grabOffset;

  /// The list in which the item would be dropped, or null if it is outside of
  /// the lists that accept it.
  _ReorderableListViewState? _target;
  int _insertIndex;

  AnimationController? _settleController;
  Offset? _settlePosition;
  bool _itemsUpdated = false;
  bool _completionScheduled = false;
  bool _cancelable = true;
  bool _finished = false;

  /// The global position of the item, according to the pointer.
  Offset get topLeft => position - _grabOffset;

  /// The global position in which the item is displayed.
  Offset get visualPosition {
    final controller = _settleController;
    final settlePosition = _settlePosition;
    if (controller == null || settlePosition == null) return topLeft;
    final progress = FluentTheme.of(
      source.context,
    ).animationCurve.transform(controller.value);
    return Offset.lerp(topLeft, settlePosition, progress)!;
  }

  /// Whether the item was released and is moving to its final position.
  bool get isSettling => _settleController != null;

  /// The list that would receive the item if it was dropped, or null if the item
  /// would stay in [source].
  _ReorderableListViewState? get receiver =>
      isSettling || _target == source ? null : _target;

  double extentAlong(Axis axis) =>
      axis == Axis.vertical ? size.height : size.width;

  /// Cancels the drag with Escape, before the focused widgets handle the key.
  ///
  /// Otherwise, it would also close the dialog or the flyout of the list.
  KeyEventResult _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.escape) {
      return KeyEventResult.ignored;
    }
    _moveBack();
    return KeyEventResult.handled;
  }

  /// Cancels the drag with the right mouse button.
  ///
  /// The buttons pressed after the first one are reported as moves of the
  /// pointer. The barrel button of a stylus has the same value, but it can be
  /// pressed by accident while dragging.
  void _handlePointerEvent(PointerEvent event) {
    if (event is PointerMoveEvent &&
        event.kind == PointerDeviceKind.mouse &&
        event.buttons & kSecondaryMouseButton != 0) {
      _moveBack();
    }
  }

  void _stopListeningToCancel() {
    if (!_cancelable) return;
    _cancelable = false;
    FocusManager.instance.removeEarlyKeyEventHandler(_handleKeyEvent);
    GestureBinding.instance.pointerRouter.removeRoute(
      pointer,
      _handlePointerEvent,
    );
  }

  @override
  void update(DragUpdateDetails details) {
    if (_finished || isSettling) return;
    position += details.delta;
    notifyListeners();
    updateTarget();
  }

  /// Follows the item when it is moved in [source] by something else.
  void updateIndex(int index) {
    if (_finished || index == _index) return;
    _index = index;
    if (!isSettling) source._dragIndex.value = index;
    source._updateGap(this, _target == source ? _insertIndex : index);
  }

  /// Schedules an update of the gap, because the items of [source], or of the
  /// list under the pointer, may have changed.
  void markItemsUpdated() {
    if (_finished || _itemsUpdated) return;
    _itemsUpdated = true;
    // The position of the gap depends on the layout of the updated items.
    WidgetsBinding.instance.addPostFrameCallback((_) => _handleItemsUpdated());
  }

  void _handleItemsUpdated() {
    if (_finished || !_itemsUpdated) return;
    _itemsUpdated = false;
    if (!isSettling) {
      updateTarget();
      // The label may have changed.
      notifyListeners();
      return;
    }

    final target = _target;
    if (target != null) {
      _insertIndex = target._insertionIndex(this);
      target._updateGap(this, _insertIndex);
    }
    _updateSettlePosition();
    notifyListeners();
  }

  /// Finds the list under the pointer and opens a gap in it.
  void updateTarget() {
    // A list can still be scrolling when the drag finishes.
    if (_finished) return;

    final target = _findTarget();
    _setTarget(target);
    if (target == null) return;

    _insertIndex = target._insertionIndex(this);
    target
      .._updateGap(this, _insertIndex)
      .._autoScrollIfNecessary(this);
  }

  /// Sets the list in which the item would be dropped, and closes the gap in
  /// the previous one.
  void _setTarget(_ReorderableListViewState? target) {
    final previous = _target;
    if (previous == target) return;
    _target = target;
    notifyListeners();

    if (previous != null && previous.mounted) {
      if (previous == source) {
        previous
          .._stopAutoScroll()
          .._updateGap(this, index);
      } else {
        previous._handleDragLeave();
      }
    }
  }

  _ReorderableListViewState? _findTarget() {
    final result = HitTestResult();
    WidgetsBinding.instance.hitTestInView(
      result,
      position,
      View.of(source.context).viewId,
    );
    for (final entry in result.path) {
      if (entry.target case RenderMetaData(
        metaData: final _ReorderableListViewState list,
      ) when list.mounted && list._accepts(this)) {
        return list;
      }
    }
    return null;
  }

  void _updateSettlePosition() {
    _settlePosition = _target == null
        ? source._gapPosition(this, index)
        : _target!._gapPosition(this, _insertIndex);
  }

  @override
  void end(DragEndDetails details) {
    if (_finished || isSettling) return;

    // The list may have been scrolled since the pointer moved.
    updateTarget();
    _settle();
  }

  /// Cancels the drag, and moves the item back to where it was.
  void _moveBack() {
    if (_finished || isSettling) return;
    _setTarget(null);
    _settle();
  }

  /// Moves the released item to the gap, or back to where it was if it is
  /// outside of the lists.
  void _settle() {
    _stopListeningToCancel();
    final target = _target;
    (target ?? source)._stopAutoScroll();
    _updateSettlePosition();

    final controller = _settleController =
        AnimationController(
            vsync: source,
            duration: FluentTheme.of(source.context).fastAnimationDuration,
          )
          ..addListener(notifyListeners)
          ..addStatusListener((status) {
            if (status.isCompleted) scheduleCompletion();
          });
    if (_settlePosition == null || _settlePosition == topLeft) {
      scheduleCompletion();
      return;
    }

    source._dragIndex.value = null;
    source._updateGap(this, target == source ? _insertIndex : index);
    if (target != source) target?._updateGap(this, _insertIndex);
    controller.forward();
  }

  @override
  void cancel() {
    if (_finished) return;
    _finish();
    source.widget.onReorderCancel?.call();
  }

  /// Moves the item to its new position at the end of the frame.
  ///
  /// The items may have been updated, but not rebuilt yet. After the frame, the
  /// lists are guaranteed to match their items.
  void scheduleCompletion() {
    if (_finished || _completionScheduled) return;
    _completionScheduled = true;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) => _complete())
      ..ensureVisualUpdate();
  }

  void _complete() {
    if (_finished) return;
    _handleItemsUpdated();
    final target = _target;
    final sourceKey = source.widget.key;
    // Null if the item no longer exists.
    final index = source._indexOf(itemKey, _index);
    if (index == null ||
        target == null ||
        !target.mounted ||
        !target._accepts(this)) {
      return cancel();
    }

    _finish();
    if (target != source) {
      target.widget.onItemReceived?.call(sourceKey, index, _insertIndex);
      return;
    }
    if (_insertIndex != index) {
      source.widget.onReorderItem(index, _insertIndex);
    }
    source.widget.onReorderEnd?.call(_insertIndex);
  }

  void _finish() {
    if (_finished) return;
    dispose();
    for (final list in {source, ?_target}) {
      if (list.mounted) list._handleDragFinished();
    }
  }

  @override
  void dispose() {
    _finished = true;
    _stopListeningToCancel();
    _settleController?.dispose();
    super.dispose();
  }

  void _handleListDisposed(_ReorderableListViewState list) {
    if (_finished) return;
    if (list != source) {
      _target = null;
      // The label can not be hidden while the tree is being finalized.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_finished) notifyListeners();
      });
      return;
    }

    dispose();
    final target = _target;
    if (target == null || target == source) return;
    // The target can not be rebuilt while the tree is being finalized.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (target.mounted && target._drag == this) target._handleDragFinished();
    });
  }
}

/// The content of an item, with its drag handle, its keyboard shortcuts, its
/// semantics actions and its reordering visuals.
class _ItemContent extends StatefulWidget {
  const _ItemContent({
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
  State<_ItemContent> createState() => _ItemContentState();
}

class _ItemContentState extends State<_ItemContent> {
  void _moveBy(int offset) => _moveTo(widget.index + offset);

  void _moveTo(int newIndex) {
    if (widget.dragIndex.value != null ||
        newIndex == widget.index ||
        newIndex < 0 ||
        newIndex >= widget.itemCount) {
      return;
    }

    final isForward = newIndex > widget.index;
    widget.onReorderItem(widget.index, newIndex);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final theme = FluentTheme.of(context);
      Scrollable.ensureVisible(
        context,
        duration: theme.fastAnimationDuration,
        curve: theme.animationCurve,
        alignmentPolicy: isForward
            ? ScrollPositionAlignmentPolicy.keepVisibleAtEnd
            : ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      );
    });
  }

  void _handlePointerDown(PointerDownEvent event) {
    // The devices that scroll the list by dragging must long-press the item.
    final recognizer = switch (event.kind) {
      PointerDeviceKind.mouse || PointerDeviceKind.trackpad =>
        ImmediateMultiDragGestureRecognizer(debugOwner: this),
      _ => DelayedMultiDragGestureRecognizer(debugOwner: this),
    }..gestureSettings = MediaQuery.maybeGestureSettingsOf(context);

    final list = SliverReorderableList.maybeOf(context);
    if (list == null) {
      recognizer.dispose();
      return;
    }
    list.startItemDragReorder(
      index: widget.index,
      event: event,
      recognizer: recognizer,
    );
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

  Map<CustomSemanticsAction, VoidCallback> _semanticsActions(
    BuildContext context,
  ) {
    final localizations = WidgetsLocalizations.of(context);
    final isLtr = Directionality.of(context) == TextDirection.ltr;
    final (before, after) = switch (widget.scrollDirection) {
      Axis.vertical => (
        localizations.reorderItemUp,
        localizations.reorderItemDown,
      ),
      Axis.horizontal when isLtr => (
        localizations.reorderItemLeft,
        localizations.reorderItemRight,
      ),
      Axis.horizontal => (
        localizations.reorderItemRight,
        localizations.reorderItemLeft,
      ),
    };
    return {
      if (widget.index > 0) ...{
        CustomSemanticsAction(label: localizations.reorderItemToStart): () =>
            _moveTo(0),
        CustomSemanticsAction(label: before): () => _moveBy(-1),
      },
      if (widget.index < widget.itemCount - 1) ...{
        CustomSemanticsAction(label: after): () => _moveBy(1),
        CustomSemanticsAction(label: localizations.reorderItemToEnd): () =>
            _moveTo(widget.itemCount - 1),
      },
    };
  }

  @override
  Widget build(BuildContext context) {
    final curve = FluentTheme.of(context).animationCurve;

    final Widget shortcuts = CallbackShortcuts(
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

    final Widget item = Semantics(
      container: true,
      customSemanticsActions: _semanticsActions(context),
      child: shortcuts,
    );

    return Listener(
      onPointerDown: widget.draggable ? _handlePointerDown : null,
      child: item,
    );
  }
}
