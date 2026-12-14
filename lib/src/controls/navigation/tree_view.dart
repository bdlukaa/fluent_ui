import 'dart:collection';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

/// A callback that receives a notification that the selection state of
/// a TreeView has changed.
///
/// Used by [TreeView.onSelectionChanged]
typedef TreeViewSelectionChangedCallback =
    Future<void> Function(Iterable<TreeViewItem> selectedItems);

/// A callback that receives a notification that an item has been invoked.
///
/// Used by [TreeView.onItemInvoked]
typedef TreeViewItemInvoked =
    Future<void> Function(TreeViewItem item, TreeViewItemInvokeReason reason);

/// A callback that receives a notification that an item
/// received a secondary tap.
///
/// Used by [TreeView.onSecondaryTap]
typedef TreeViewItemOnSecondaryTap =
    void Function(TreeViewItem item, TapDownDetails details);

/// A callback that receives a notification that the expansion state of an
/// item has been toggled.
///
/// Used by [TreeView.onItemExpandToggle]
typedef TreeViewItemOnExpandToggle =
    Future<void> Function(TreeViewItem item, bool getsExpanded);

/// A callback that returns the gestures for a [TreeViewItem].
///
/// Used by [TreeView.gesturesBuilder]
typedef TreeViewItemGesturesCallback =
    Map<Type, GestureRecognizerFactory> Function(TreeViewItem item);

/// A builder that returns the expand/collapse icon of an expandable
/// [TreeViewItem].
///
/// Read [TreeViewItem.expanded] to show a different icon for each state.
///
/// Used by [TreeView.expandIconBuilder]
typedef TreeViewItemExpandIconBuilder =
    Widget Function(BuildContext context, TreeViewItem item);

const double _whiteSpace = 8;

/// Default loading indicator used by [TreeView]
const Widget kTreeViewLoadingIndicator = Padding(
  // Padding to make it the same width as the expand icon
  padding: EdgeInsetsDirectional.only(start: 6, end: 6),
  child: SizedBox(height: 12, width: 12, child: ProgressRing(strokeWidth: 3)),
);

/// The selection mode of a [TreeView].
///
/// See also:
///
///   * [TreeView], which uses this to determine the selection mode
///   * [TreeViewSelectionMode.none], which is used by default
///   * [TreeViewSelectionMode.single], which is used when only one item can be selected
///   * [TreeViewSelectionMode.multiple], which is used when multiple items can be selected
enum TreeViewSelectionMode {
  /// Selection is disabled
  none,

  /// When single selection is enabled, only a single item can be selected by
  /// once.
  single,

  /// When multiple selection is enabled, a checkbox is shown next to each tree
  /// view item, and selected items are highlighted. A user can select or
  /// de-select an item by using the checkbox; clicking the item still causes
  /// it to be invoked.
  ///
  /// Selecting or de-selecting a parent item will select or de-select all
  /// children under that item. If some, but not all, of the children under a
  /// parent item are selected, the checkbox for the parent node is shown in
  /// the indeterminate state
  ///
  /// ![TreeView with multiple selection enabled](https://docs.microsoft.com/en-us/windows/apps/design/controls/images/treeview-selection.png)
  multiple,
}

/// The reason that a [TreeViewItem] was invoked
enum TreeViewItemInvokeReason {
  /// The item was expanded/collapsed
  expandToggle,

  /// The item selection state was toggled
  selectionToggle,

  /// The item was pressed
  pressed,
}

/// An item displayed in a [TreeView] hierarchy.
///
/// Each [TreeViewItem] represents a node in the tree and can contain:
///
/// * [leading] - An optional widget displayed before the content (usually an icon)
/// * [content] - The main content of the item (usually text)
/// * [children] - Nested child items for hierarchical structure
///
/// {@tool snippet}
/// This example shows how to create tree view items:
///
/// ```dart
/// TreeViewItem(
///   content: Text('Documents'),
///   leading: Icon(FluentIcons.folder),
///   children: [
///     TreeViewItem(
///       content: Text('Report.docx'),
///       leading: Icon(FluentIcons.document),
///     ),
///   ],
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [TreeView], which renders a collection of [TreeViewItem]s
///  * <https://learn.microsoft.com/en-us/windows/apps/design/controls/tree-view>
class TreeViewItem with Diagnosticable {
  /// {@macro flutter.widgets.Widget.key}
  final Key? key;

  /// The item leading
  ///
  /// Usually an [Icon] widget
  final Widget? leading;

  /// The item content
  ///
  /// Usually a [Text] widget
  final Widget content;

  /// An optional/arbitrary value associated with the item.
  ///
  /// For example, a primary key of the row of data that this
  /// item is associated with.
  final dynamic value;

  /// The children of this item.
  ///
  /// This list is unmodifiable. To add, remove, or reorder children, use
  /// [TreeViewController.addItem], [TreeViewController.removeItem], or
  /// [TreeViewController.moveItem].
  List<TreeViewItem> get children => _unmodifiableChildren;
  late final UnmodifiableListView<TreeViewItem> _unmodifiableChildren =
      UnmodifiableListView(_children);
  final List<TreeViewItem> _children;

  /// Whether the item can be collapsable by user-input or not.
  ///
  /// Defaults to `true`
  final bool collapsable;

  TreeViewItem? _parent;

  /// Whether the item has any siblings (including itself) that are expandable
  bool _anyExpandableSiblings;

  /// [TreeViewItem] that owns the [children] collection that this node is part
  /// of.
  ///
  /// If null, this is the root node
  TreeViewItem? get parent => _parent;

  /// Whether the current item is expanded.
  ///
  /// It has no effect if [children] is empty.
  bool expanded;

  /// Whether the current item is selected.
  ///
  /// If [TreeView.selectionMode] is [TreeViewSelectionMode.none], this has no
  /// effect. If it's [TreeViewSelectionMode.single], this item is going to be
  /// the only selected item. If it's [TreeViewSelectionMode.multiple], this
  /// item is going to be one of the selected items
  bool? selected;

  /// Called when this item is invoked
  ///
  /// This item is passed to the callback.
  ///
  /// This callback is executed __after__ the global
  /// [TreeView.onItemInvoked]-callback.
  final TreeViewItemInvoked? onInvoked;

  /// Called when this item's expansion state is toggled.
  ///
  /// This item and its future expand state are passed to the callback.
  ///
  /// This callback is executed __after__ the global
  /// [TreeView.onItemExpandToggle]-callback.
  final TreeViewItemOnExpandToggle? onExpandToggle;

  /// The gestures that this item will respond to.
  ///
  /// See also:
  ///
  ///   * [TreeView.gesturesBuilder], which builds gestures for each item
  final Map<Type, GestureRecognizerFactory> gestures;

  /// The background color of this item.
  ///
  /// See also:
  ///
  ///   * [ButtonThemeData.uncheckedInputColor], which is used by default
  final WidgetStateColor? backgroundColor;

  /// Whether this item is visible or not. Used to not lose the item state while
  /// it's not on the screen
  bool _visible = true;

  /// {@macro flutter.widgets.Focus.autofocus}
  final bool autofocus;

  /// {@macro flutter.widgets.Focus.focusNode}
  final FocusNode focusNode;

  /// Whether the node is focused by press
  bool _focusedByPress = false;

  /// {@macro fluent_ui.controls.inputs.HoverButton.semanticLabel}
  final String? semanticLabel;

  /// Whether the tree view item is loading
  bool loading = false;

  /// Widget to show when [loading]
  ///
  /// If null, [TreeView.loadingWidget] is used instead
  final Widget? loadingWidget;

  /// Whether this item children is loaded lazily
  final bool lazy;

  /// Creates a tree view item.
  TreeViewItem({
    required this.content,
    this.key,
    this.leading,
    this.value,
    List<TreeViewItem> children = const [],
    this.collapsable = true,
    bool? expanded,
    this.selected = false,
    this.onInvoked,
    this.onExpandToggle,
    this.gestures = const {},
    this.backgroundColor,
    this.autofocus = false,
    FocusNode? focusNode,
    this.semanticLabel,
    this.loadingWidget,
    this.lazy = false,
  }) : _children = List.of(children),
       expanded = expanded ?? children.isNotEmpty,
       _anyExpandableSiblings = false,
       focusNode = focusNode ?? FocusNode();

  /// Deep copy constructor that can be used to copy an item and all of
  /// its child items. Useful if you want to have multiple trees with the
  /// same items, but with different UX states (e.g., selection, visibility,
  /// etc.).
  ///
  /// The copy does not reuse [focusNode]: a [FocusNode] can only be attached
  /// to one row at a time, so each copy gets its own.
  factory TreeViewItem.from(TreeViewItem source) {
    final newItem = TreeViewItem(
      key: source.key,
      leading: source.leading,
      content: source.content,
      value: source.value,
      children: source.children.map(TreeViewItem.from).toList(),
      collapsable: source.collapsable,
      expanded: source.expanded,
      selected: source.selected,
      onInvoked: source.onInvoked,
      onExpandToggle: source.onExpandToggle,
      backgroundColor: source.backgroundColor,
      autofocus: source.autofocus,
      semanticLabel: source.semanticLabel,
      loadingWidget: source.loadingWidget,
      lazy: source.lazy,
    );
    for (final c in newItem.children) {
      c._parent = newItem;
    }
    return newItem;
  }

  /// Whether this node is expandable
  bool get isExpandable {
    return lazy || children.isNotEmpty;
  }

  /// Indicates how far from the root node this child node is.
  ///
  /// If this is the root node, the depth is 0
  int get depth {
    if (parent != null) {
      var count = 1;
      var currentParent = parent;
      while (currentParent?.parent != null) {
        count++;
        currentParent = currentParent?.parent;
      }

      return count;
    }

    return 0;
  }

  /// Gets the last parent in the tree, in decrescent order.
  ///
  /// If this is the root parent, [this] is returned
  TreeViewItem get lastParent {
    if (parent != null) {
      var currentParent = parent!;
      while (currentParent.parent != null) {
        if (currentParent.parent != null) currentParent = currentParent.parent!;
      }
      return currentParent;
    }
    return this;
  }

  /// Executes [callback] for every parent found in the tree
  void executeForAllParents(ValueChanged<TreeViewItem?> callback) {
    if (parent == null) return;
    var currentParent = parent;
    callback(currentParent);
    while (currentParent?.parent != null) {
      currentParent = currentParent?.parent;
      callback(currentParent);
    }
  }

  /// Changes the selection state for this item and all of its children
  /// to either all selected or all deselected. Also appropriately updates
  /// the selection state of this item's parents as required. This should not
  /// be used for an item that belongs to a [TreeView] in single selection
  /// mode. See also [TreeView.deselectParentWhenChildrenDeselected].
  void setSelectionStateForMultiSelectionMode(
    bool newSelectionState,
    bool deselectParentWhenChildrenDeselected,
  ) {
    selected = newSelectionState;
    children.executeForAll((item) {
      item.selected = newSelectionState;
    });
    executeForAllParents(
      (p) => p?.updateSelected(deselectParentWhenChildrenDeselected),
    );
  }

  /// Updates [selected] based on the direct [children]s' state.
  /// [selected] will not be forced to false if
  /// `deselectParentWhenChildrenDeselected` is false and
  /// either there are no children or all children are deselected.
  ///
  /// Since this only updates the state based on direct children,
  /// you would normally only call this in a depth-first manner on
  /// all parents, for example:
  ///
  /// ```dart
  /// item.executeForAllParents((parent) => parent
  ///   ?.updateSelected(widget.deselectParentWhenChildrenDeselected))
  /// ```
  void updateSelected(bool deselectParentWhenChildrenDeselected) {
    var hasNull = false;
    var hasFalse = false;
    var hasTrue = false;

    for (final child in children) {
      if (child.selected == null) {
        hasNull = true;
      } else if (child.selected == false) {
        hasFalse = true;
      } else if (child.selected ?? false) {
        hasTrue = true;
      }
    }

    if (!deselectParentWhenChildrenDeselected &&
        (children.isEmpty || (!hasNull && hasFalse && !hasTrue))) {
      if (selected == null && children.isEmpty) {
        // should not be possible unless children were removed after the
        // selected was updated previously...
        selected = true;
      } else if (selected ?? false) {
        // we're now only in a partially selected state
        selected = null;
      }
    } else {
      selected = hasNull || (hasTrue && hasFalse) ? null : hasTrue;
    }
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        FlagProperty(
          'hasLeading',
          value: leading != null,
          ifFalse: 'no leading',
        ),
      )
      ..add(
        FlagProperty(
          'hasChildren',
          value: children.isNotEmpty,
          ifFalse: 'has children',
        ),
      )
      ..add(
        FlagProperty(
          'collapsable',
          value: collapsable,
          defaultValue: true,
          ifFalse: 'uncollapsable',
        ),
      )
      ..add(
        FlagProperty(
          'isRootNode',
          value: parent == null,
          ifFalse: 'has parent',
        ),
      )
      ..add(
        FlagProperty(
          'expanded',
          value: expanded,
          defaultValue: true,
          ifFalse: 'collapsed',
        ),
      )
      ..add(
        FlagProperty(
          'selected',
          value: selected,
          defaultValue: false,
          ifFalse: 'unselected',
        ),
      )
      ..add(
        FlagProperty(
          'loading',
          value: loading,
          defaultValue: false,
          ifFalse: 'not loading',
        ),
      );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TreeViewItem &&
        other.key == key &&
        other.leading == leading &&
        other.content == content &&
        other.value == value &&
        listEquals(other._children, _children) &&
        other.collapsable == collapsable &&
        other._anyExpandableSiblings == _anyExpandableSiblings &&
        other.selected == selected &&
        other.onInvoked == onInvoked &&
        other.onExpandToggle == onExpandToggle &&
        other.backgroundColor == backgroundColor &&
        other._visible == _visible &&
        other.autofocus == autofocus &&
        other.focusNode == focusNode &&
        other.semanticLabel == semanticLabel &&
        other.loading == loading &&
        other.loadingWidget == loadingWidget &&
        other.lazy == lazy;
  }

  @override
  int get hashCode {
    return key.hashCode ^
        leading.hashCode ^
        content.hashCode ^
        value.hashCode ^
        _children.hashCode ^
        collapsable.hashCode ^
        _anyExpandableSiblings.hashCode ^
        selected.hashCode ^
        onInvoked.hashCode ^
        onExpandToggle.hashCode ^
        backgroundColor.hashCode ^
        _visible.hashCode ^
        autofocus.hashCode ^
        focusNode.hashCode ^
        semanticLabel.hashCode ^
        loading.hashCode ^
        loadingWidget.hashCode ^
        lazy.hashCode;
  }
}

/// An extension on [List<TreeViewItem>] that adds methods to build the tree view.
extension TreeViewItemCollection on List<TreeViewItem> {
  /// Adds the [TreeViewItem.parent] property to the [TreeViewItem]s
  /// and calculates other internal properties.
  List<TreeViewItem> build({TreeViewItem? parent}) {
    if (isNotEmpty) {
      final list = <TreeViewItem>[];
      final anyExpandableSiblings = any((i) => i.isExpandable);
      for (final item in this) {
        item
          .._parent = parent
          .._anyExpandableSiblings = anyExpandableSiblings;
        if (parent != null) {
          item._visible = parent._visible;
        }
        if (item._visible) {
          list.add(item);
        }
        final itemAnyExpandableSiblings = item.children.any(
          (i) => i.isExpandable,
        );
        for (final child in item.children) {
          // only add the children when it's expanded and visible
          child
            .._visible = item.expanded && item._visible
            .._parent = item
            .._anyExpandableSiblings = itemAnyExpandableSiblings;
          if (child._visible) {
            list.add(child);
          }
          if (child.expanded) {
            list.addAll(child.children.build(parent: child));
          }
        }
      }
      return list;
    }

    return this;
  }

  /// Executes the [callback] for all items in the tree view and all their
  /// children, recursively.
  void executeForAll(ValueChanged<TreeViewItem> callback) {
    for (final child in this) {
      callback(child);
      child.children.executeForAll(callback);
    }
  }

  /// Returns an iteration of all items in the tree view and all their
  /// children, recursively, that satisfy the [t] predicate.
  Iterable<TreeViewItem> whereForAll(bool Function(TreeViewItem element) t) {
    var result = where(t);
    for (final child in this) {
      result = result.followedBy(child.children.whereForAll(t));
    }
    return result;
  }

  /// Returns an iteration of all selected items (optionally including items
  /// that are only partially selected).
  Iterable<TreeViewItem> selectedItems(bool includePartiallySelectedItems) {
    return whereForAll(
      (item) =>
          (item.selected ?? false) ||
          (includePartiallySelectedItems && item.selected == null),
    );
  }
}

/// A controller for a [TreeView].
///
/// A [TreeViewController] provides programmatic control over a [TreeView],
/// including managing items, selection, and expansion state.
///
/// This is similar to [ScrollController] or [TextEditingController] in Flutter.
///
/// {@tool snippet}
/// This example shows how to use a TreeViewController:
///
/// ```dart
/// final controller = TreeViewController(
///   items: [
///     TreeViewItem(content: Text('Item 1'), value: 'item1'),
///     TreeViewItem(content: Text('Item 2'), value: 'item2'),
///   ],
/// );
///
/// TreeView(controller: controller);
///
/// // Later, programmatically manipulate the tree:
/// controller.expandAll();
/// controller.addItem(TreeViewItem(content: Text('New'), value: 'new'));
/// controller.addItems([...], parent: someItem);
/// controller.moveItem(someItem, newParent: targetItem);
/// controller.selectItem(controller.items.first);
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [TreeView], which this controller manages
///  * [TreeViewItem], the data model for tree nodes
class TreeViewController with ChangeNotifier, Diagnosticable {
  /// Creates a [TreeViewController].
  ///
  /// If [items] is provided, the controller will manage those items.
  TreeViewController({List<TreeViewItem>? items}) : _items = items ?? [];

  List<TreeViewItem> _items;
  TreeViewState? _state;

  /// The items managed by this controller.
  List<TreeViewItem> get items => _items;

  /// Sets the items managed by this controller and rebuilds the tree.
  set items(List<TreeViewItem> value) {
    _items = value;
    _rebuild();
  }

  /// Whether this controller is attached to a [TreeView].
  bool get isAttached => _state != null;

  /// Attaches this controller to a [TreeViewState].
  // ignore: use_setters_to_change_properties
  void _attach(TreeViewState state) {
    _state = state;
  }

  /// Detaches this controller from a [TreeViewState].
  void _detach() {
    _state = null;
  }

  /// Rebuilds the tree view by notifying listeners.
  ///
  /// When attached to a [TreeViewState], the listener mechanism
  /// triggers the state rebuild.
  void _rebuild() {
    notifyListeners();
  }

  /// Finds a [TreeViewItem] by its [value].
  ///
  /// Returns the first item whose [TreeViewItem.value] equals [value],
  /// or `null` if no such item exists. Searches recursively through all
  /// children.
  TreeViewItem? getItemFromValue(dynamic value) {
    return _findItemByValue(_items, value);
  }

  static TreeViewItem? _findItemByValue(
    List<TreeViewItem> items,
    dynamic value,
  ) {
    for (final item in items) {
      if (item.value == value) return item;
      final found = _findItemByValue(item._children, value);
      if (found != null) return found;
    }
    return null;
  }

  /// Adds [item] as a child of [parent].
  ///
  /// If [parent] is null, the item is added to the root level.
  /// If [index] is provided, the item is inserted at that position;
  /// otherwise, it's appended to the end.
  void addItem(TreeViewItem item, {TreeViewItem? parent, int? index}) {
    final target = parent?._children ?? _items;
    if (index != null) {
      target.insert(index, item);
    } else {
      target.add(item);
    }
    _rebuild();
  }

  /// Adds multiple [items] as children of [parent].
  ///
  /// If [parent] is null, items are added to the root level.
  /// This is more efficient than calling [addItem] multiple times
  /// because it only triggers a single rebuild.
  void addItems(List<TreeViewItem> items, {TreeViewItem? parent}) {
    final target = parent?._children ?? _items;
    target.addAll(items);
    _rebuild();
  }

  /// Removes [item] from the tree.
  ///
  /// Returns `true` if the item was found and removed, `false` otherwise.
  bool removeItem(TreeViewItem item) {
    final parent = item.parent;
    final removed = parent != null
        ? parent._children.remove(item)
        : _items.remove(item);
    if (removed) _rebuild();
    return removed;
  }

  /// Moves [item] to a new position in the tree.
  ///
  /// If [newParent] is provided, the item is moved as a child of that parent.
  /// If [newParent] is null, the item is moved to the root level.
  /// If [index] is provided, the item is inserted at that position;
  /// otherwise, it's appended to the end.
  ///
  /// Returns `true` if the item was successfully moved, `false` if the item
  /// could not be removed from its current position.
  bool moveItem(TreeViewItem item, {TreeViewItem? newParent, int? index}) {
    // Remove from old position
    final oldParent = item.parent;
    final removed = oldParent != null
        ? oldParent._children.remove(item)
        : _items.remove(item);
    if (!removed) return false;

    // Insert at new position
    final target = newParent?._children ?? _items;
    if (index != null && index <= target.length) {
      target.insert(index, item);
    } else {
      target.add(item);
    }
    _rebuild();
    return true;
  }

  /// Expands [item] if it has children.
  void expandItem(TreeViewItem item) {
    if (item.children.isNotEmpty || item.lazy) {
      item.expanded = true;
      _rebuild();
    }
  }

  /// Collapses [item].
  void collapseItem(TreeViewItem item) {
    item.expanded = false;
    _rebuild();
  }

  /// Expands all items in the tree recursively.
  void expandAll() {
    _items.executeForAll((item) {
      if (item.children.isNotEmpty || item.lazy) {
        item.expanded = true;
      }
    });
    _rebuild();
  }

  /// Collapses all items in the tree recursively.
  void collapseAll() {
    _items.executeForAll((item) {
      item.expanded = false;
    });
    _rebuild();
  }

  /// Selects [item].
  ///
  /// In single selection mode, this deselects all other items first.
  void selectItem(TreeViewItem item) {
    item.selected = true;
    _rebuild();
  }

  /// Deselects [item].
  void deselectItem(TreeViewItem item) {
    item.selected = false;
    _rebuild();
  }

  /// Selects all items in the tree recursively.
  void selectAll() {
    _items.executeForAll((item) {
      item.selected = true;
    });
    _rebuild();
  }

  /// Deselects all items in the tree recursively.
  void deselectAll() {
    _items.executeForAll((item) {
      item.selected = false;
    });
    _rebuild();
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IntProperty('itemCount', _items.length))
      ..add(
        FlagProperty(
          'isAttached',
          value: isAttached,
          ifTrue: 'attached',
          ifFalse: 'detached',
        ),
      )
      ..add(
        FlagProperty(
          'isAttachedStateMounted',
          value: _state?.mounted ?? false,
          ifTrue: 'attached state mounted',
          ifFalse: 'no mounted attached state',
        ),
      );
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }
}

/// A hierarchical list with expanding and collapsing nodes.
///
/// [TreeView] displays nested items in a tree structure, using indentation
/// and icons to show parent-child relationships. It's ideal for displaying
/// folder structures, organizational hierarchies, or any nested data.
///
/// Use a [TreeViewController] to programmatically control the tree:
///
/// ![TreeView Simple](https://learn.microsoft.com/en-us/windows/apps/design/controls/images/treeview-simple.png)
///
/// {@tool snippet}
/// This example shows a basic tree view with a controller:
///
/// ```dart
/// final controller = TreeViewController(
///   items: [
///     TreeViewItem(
///       content: Text('Folder 1'),
///       children: [
///         TreeViewItem(content: Text('File 1')),
///         TreeViewItem(content: Text('File 2')),
///       ],
///     ),
///     TreeViewItem(content: Text('Folder 2')),
///   ],
/// );
///
/// TreeView(controller: controller)
/// ```
/// {@end-tool}
///
/// ## Selection modes
///
/// * [TreeViewSelectionMode.none] - Selection is disabled
/// * [TreeViewSelectionMode.single] - Only one item can be selected
/// * [TreeViewSelectionMode.multiple] - Multiple items can be selected with checkboxes
///
/// ![TreeView with selection](https://learn.microsoft.com/en-us/windows/apps/design/controls/images/treeview-selection.png)
///
/// See also:
///
///  * [TreeViewItem], the data model for tree nodes
///  * [ListView], for non-hierarchical lists
///  * <https://learn.microsoft.com/en-us/windows/apps/design/controls/tree-view>
class TreeView extends StatefulWidget {
  /// Creates a tree view.
  ///
  /// [items] are provided directly for simple use cases. For programmatic
  /// control, provide a [controller] instead or in addition.
  const TreeView({
    this.items = const [],
    this.controller,
    super.key,
    this.selectionMode = TreeViewSelectionMode.none,
    this.onSelectionChanged,
    this.onItemInvoked,
    this.onItemExpandToggle,
    this.onSecondaryTap,
    this.gesturesBuilder,
    this.expandIconBuilder,
    this.loadingWidget = kTreeViewLoadingIndicator,
    this.shrinkWrap = true,
    this.scrollPrimary,
    this.scrollController,
    @Deprecated(
      'Use scrollCacheExtent instead. '
      'This feature was deprecated after v4.16.0',
    )
    this.cacheExtent,
    this.scrollCacheExtent,
    this.itemExtent,
    this.addRepaintBoundaries = true,
    this.usePrototypeItem = false,
    this.narrowSpacing = false,
    this.includePartiallySelectedItems = false,
    this.deselectParentWhenChildrenDeselected = true,
  });

  /// The items of the tree view.
  ///
  /// When a [controller] is provided, the controller's items take precedence.
  /// Items can be declared inline directly in the [TreeView] constructor.
  final List<TreeViewItem> items;

  /// An optional controller that manages the tree view's items and state.
  ///
  /// When provided, the controller's items take precedence over [items].
  /// The controller provides programmatic access to add, remove,
  /// expand, collapse, select, deselect, and move items.
  ///
  /// See also:
  ///
  ///  * [TreeViewController], which this parameter accepts
  final TreeViewController? controller;

  /// The current selection mode.
  ///
  /// [TreeViewSelectionMode.none] is used by default
  final TreeViewSelectionMode selectionMode;

  /// If [selectionMode] is [TreeViewSelectionMode.multiple], indicates if
  /// a parent will automatically be deselected when all of its children
  /// are deselected. If you disable this behavior, also consider if you
  /// want to set [includePartiallySelectedItems] to true.
  final bool deselectParentWhenChildrenDeselected;

  /// Called when an item is invoked
  ///
  /// The item invoked is passed to the callback.
  ///
  /// This callback is executed __before__ the item's own
  /// [TreeViewItem.onInvoked]-callback.
  final TreeViewItemInvoked? onItemInvoked;

  /// Called when an item's expand state is toggled.
  ///
  /// The item and its future expand state are passed to the callback.
  /// The callback is executed before the item's expand state actually changes.
  ///
  /// This callback is executed __before__ the item's own
  /// [TreeViewItem.onExpandToggle]-callback.
  final TreeViewItemOnExpandToggle? onItemExpandToggle;

  /// A tap with a secondary button has occurred.
  ///
  /// The item tapped and [TapDownDetails] are passed to the callback.
  final TreeViewItemOnSecondaryTap? onSecondaryTap;

  /// A callback that receives a notification that the gestures for an item
  ///
  /// This is called alongside [TreeViewItem.gestures]
  final TreeViewItemGesturesCallback? gesturesBuilder;

  /// Builds the expand/collapse icon of each expandable item.
  ///
  /// The returned widget replaces the default chevron. It is placed in the
  /// same hit area, so tapping it still toggles the item. An [IconTheme] with
  /// the default chevron's size and color is provided to it.
  ///
  /// It is not called while an item is loading; [loadingWidget] is shown
  /// instead.
  ///
  /// If null, a chevron that points down when the item is expanded is used.
  ///
  /// {@tool snippet}
  /// This example shows a folder icon that opens when the item is expanded:
  ///
  /// ```dart
  /// TreeView(
  ///   items: items,
  ///   expandIconBuilder: (context, item) => Icon(
  ///     item.expanded ? FluentIcons.open_folder_horizontal : FluentIcons.folder,
  ///     size: 16,
  ///   ),
  /// )
  /// ```
  /// {@end-tool}
  final TreeViewItemExpandIconBuilder? expandIconBuilder;

  /// Called when the selection changes. The items that are currently
  /// selected will be passed to the callback. This could be empty
  /// if nothing is now selected. If [TreeView.selectionMode] is
  /// [TreeViewSelectionMode.single] then it will contain exactly
  /// zero or one items.
  final TreeViewSelectionChangedCallback? onSelectionChanged;

  /// If true, will include items that are in an indeterminute (partially
  /// selected) state in the list of selected items in the
  /// [onSelectionChanged] callback.
  final bool includePartiallySelectedItems;

  /// A widget to be shown when a node is loading. Only used if
  /// [TreeViewItem.loadingWidget] is null.
  ///
  /// [kTreeViewLoadingIndicator] is used by default
  final Widget loadingWidget;

  /// {@macro flutter.widgets.scroll_view.shrinkWrap}
  final bool shrinkWrap;

  /// {@macro flutter.widgets.scroll_view.primary}
  final bool? scrollPrimary;

  /// {@macro flutter.widgets.scroll_view.controller}
  final ScrollController? scrollController;

  /// {@macro flutter.rendering.RenderViewportBase.cacheExtent}
  @Deprecated(
    'Use scrollCacheExtent instead. '
    'This feature was deprecated after v4.16.0',
  )
  final double? cacheExtent;

  /// {@macro flutter.rendering.RenderViewportBase.scrollCacheExtent}
  final ScrollCacheExtent? scrollCacheExtent;

  /// {@macro flutter.widgets.list_view.itemExtent}
  final double? itemExtent;

  /// Whether to wrap each child in a [RepaintBoundary].
  ///
  /// Typically, children in a scrolling container are wrapped in repaint
  /// boundaries so that they do not need to be repainted as the list scrolls.
  /// If the children are easy to repaint (e.g., solid color blocks or a short
  /// snippet of text), it might be more efficient to not add a repaint boundary
  /// and simply repaint the children during scrolling.
  ///
  /// Defaults to true.
  final bool addRepaintBoundaries;

  /// Whether or not to give the internal [ListView] a prototype item based on
  /// the first item in the tree view. Set this to true to allow the ListView to
  /// more efficiently calculate the maximum scrolling extent, and it will force
  /// the vertical size of each item to be the same size as the first item in
  /// the tree view.
  ///
  /// {@macro flutter.widgets.list_view.prototypeItem}
  ///
  /// Defaults to false.
  ///
  /// See also:
  ///
  ///  * [ListView.prototypeItem]
  final bool usePrototypeItem;

  /// Whether or not to have narrow spacing between the contents of each item.
  ///
  /// Defaults to `false`.
  final bool narrowSpacing;

  @override
  State<TreeView> createState() => TreeViewState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        EnumProperty(
          'selectionMode',
          selectionMode,
          defaultValue: TreeViewSelectionMode.none,
        ),
      )
      ..add(IterableProperty<TreeViewItem>('items', items))
      ..add(
        FlagProperty(
          'includePartiallySelectedItems',
          value: includePartiallySelectedItems,
          defaultValue: false,
          ifFalse: 'only fully selected items',
        ),
      )
      ..add(
        FlagProperty(
          'narrowSpacing',
          value: narrowSpacing,
          defaultValue: false,
          ifTrue: 'narrow spacing',
        ),
      )
      ..add(
        FlagProperty(
          'hasCustomExpandIconBuilder',
          value: expandIconBuilder != null,
          ifTrue: 'custom expand icon builder',
        ),
      )
      ..add(
        DiagnosticsProperty<TreeViewController>(
          'controller',
          controller,
          defaultValue: null,
        ),
      );
  }
}

class TreeViewState extends State<TreeView> with AutomaticKeepAliveClientMixin {
  late List<TreeViewItem> _items;

  /// The items currently managed by this tree view, either from [TreeView.items]
  /// or from [TreeView.controller].
  List<TreeViewItem> get _effectiveItems =>
      widget.controller?.items ?? widget.items;

  /// Performs a build of all the items in the tree view.
  ///
  /// This is useful when an item needs to be updated outside of the built-in
  /// callbacks.
  ///
  /// This operation is expensive and should be used with caution.
  void buildItems() {
    if (mounted) {
      setState(_buildItems);
    }
  }

  /// Builds all the items based on the items provided by the [widget]
  void _buildItems() {
    final effectiveItems = _effectiveItems;
    if (widget.selectionMode != TreeViewSelectionMode.single) {
      _items = effectiveItems.build();
      effectiveItems.executeForAll(
        (item) => item.executeForAllParents(
          (parent) => parent?.updateSelected(
            widget.deselectParentWhenChildrenDeselected,
          ),
        ),
      );
    } else {
      // make sure that at most only a single item is selected
      var foundSelected = 0;
      for (final item in effectiveItems) {
        final selected = item.selected;
        // the null "indeterminute" state is not allowed in single select mode
        if (selected == null) {
          item.selected = false;
        } else if (selected) {
          foundSelected++;
          if (foundSelected >= 2) {
            item.selected = false;
          }
        }
      }
      _items = effectiveItems.build();
    }
  }

  void _onControllerChanged() {
    if (mounted) {
      setState(_buildItems);
    }
  }

  @override
  void initState() {
    super.initState();
    _buildItems();
    widget.controller?._attach(this);
    widget.controller?.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(TreeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_onControllerChanged);
      oldWidget.controller?._detach();
      widget.controller?._attach(this);
      widget.controller?.addListener(_onControllerChanged);
    }
    if (widget.items != oldWidget.items ||
        widget.controller != oldWidget.controller) {
      _buildItems();
    }
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onControllerChanged);
    widget.controller?._detach();
    _items.clear();
    super.dispose();
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('visibleItemCount', _items.length));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    assert(debugCheckHasDirectionality(context));
    assert(debugCheckHasFluentTheme(context));

    return FocusScope(
      child: FocusTraversalGroup(
        policy: WidgetOrderTraversalPolicy(),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 28),
          child: ListView.builder(
            // If shrinkWrap is true, then we default to not using the primary
            // scroll controller (should not normally need any controller in
            // this case).
            primary: widget.scrollPrimary ?? (widget.shrinkWrap ? false : null),
            controller: widget.scrollController,
            shrinkWrap: widget.shrinkWrap,
            scrollCacheExtent:
                widget.scrollCacheExtent ??
                (widget.cacheExtent != null
                    ? ScrollCacheExtent.pixels(widget.cacheExtent!)
                    : null),
            itemExtent: widget.itemExtent,
            addRepaintBoundaries: widget.addRepaintBoundaries,
            prototypeItem: widget.usePrototypeItem && _items.isNotEmpty
                ? _TreeViewItem(
                    item: _items.first,
                    selectionMode: widget.selectionMode,
                    narrowSpacing: widget.narrowSpacing,
                    gestures: const {},
                    onInvoked: (_) {},
                    onSelect: () {},
                    onSecondaryTap: (details) {},
                    onExpandToggle: () {},
                    loadingWidgetFallback: widget.loadingWidget,
                    expandIconBuilder: widget.expandIconBuilder,
                  )
                : null,
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];

              return _TreeViewItem(
                key: item.key ?? ValueKey<TreeViewItem>(item),
                item: item,
                selectionMode: widget.selectionMode,
                narrowSpacing: widget.narrowSpacing,
                onSecondaryTap: (details) {
                  widget.onSecondaryTap?.call(item, details);
                },
                gestures: {
                  ...item.gestures,
                  if (widget.gesturesBuilder != null)
                    ...widget.gesturesBuilder!(item),
                },
                onSelect: () async {
                  final onSelectionChanged = widget.onSelectionChanged;
                  switch (widget.selectionMode) {
                    case TreeViewSelectionMode.single:
                      setState(() {
                        _items.executeForAll((item) {
                          item.selected = false;
                        });
                        item.selected = true;
                      });
                      if (onSelectionChanged != null) {
                        await onSelectionChanged([item]);
                      }
                    case TreeViewSelectionMode.multiple:
                      setState(() {
                        final newSelectionState =
                            item.selected == null || item.selected == false;
                        item.setSelectionStateForMultiSelectionMode(
                          newSelectionState,
                          widget.deselectParentWhenChildrenDeselected,
                        );
                      });
                      if (onSelectionChanged != null) {
                        final selectedItems = _effectiveItems.selectedItems(
                          widget.includePartiallySelectedItems,
                        );
                        await onSelectionChanged(selectedItems);
                      }
                    default:
                      break;
                  }
                },
                onExpandToggle: () async {
                  await _invokeItem(
                    item,
                    TreeViewItemInvokeReason.expandToggle,
                  );

                  if (item.collapsable) {
                    if (item.lazy) {
                      // Triggers a loading indicator.
                      setState(() => item.loading = true);
                    }

                    await Future.wait([
                      if (widget.onItemExpandToggle != null)
                        widget.onItemExpandToggle!(item, !item.expanded),
                      if (item.onExpandToggle != null)
                        item.onExpandToggle!(item, !item.expanded),
                    ]);

                    // Remove the loading indicator.
                    // Toggle the expand icon.
                    setState(() {
                      item
                        ..loading = false
                        ..expanded = !item.expanded;
                      _buildItems();
                    });
                  }
                },
                onInvoked: (reason) => _invokeItem(item, reason),
                loadingWidgetFallback: widget.loadingWidget,
                expandIconBuilder: widget.expandIconBuilder,
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _invokeItem(
    TreeViewItem item,
    TreeViewItemInvokeReason reason,
  ) async {
    if (widget.onItemInvoked == null && item.onInvoked == null) return;

    await Future.wait([
      if (widget.onItemInvoked != null) widget.onItemInvoked!(item, reason),
      if (item.onInvoked != null) item.onInvoked!(item, reason),
    ]);

    _buildItems();
  }

  /// Toggles the [item] expanded state
  void toggleItem(TreeViewItem item) {
    setState(() {
      item.expanded = !item.expanded;
      _buildItems();
    });
  }

  @override
  bool get wantKeepAlive => true;
}

class _TreeViewItem extends StatelessWidget {
  const _TreeViewItem({
    required this.item,
    required this.selectionMode,
    required this.onSelect,
    required this.onSecondaryTap,
    required this.gestures,
    required this.onExpandToggle,
    required this.onInvoked,
    required this.loadingWidgetFallback,
    required this.narrowSpacing,
    this.expandIconBuilder,
    super.key,
  });

  final TreeViewItem item;
  final TreeViewSelectionMode selectionMode;
  final VoidCallback onSelect;
  final GestureTapDownCallback onSecondaryTap;
  final Map<Type, GestureRecognizerFactory> gestures;
  final VoidCallback onExpandToggle;
  final void Function(TreeViewItemInvokeReason reason) onInvoked;
  final Widget loadingWidgetFallback;
  final bool narrowSpacing;
  final TreeViewItemExpandIconBuilder? expandIconBuilder;

  /// Moves focus to [item] for a press and drops the cached traversal order of
  /// its scope. A node that lost its attachment has no scope and cannot take
  /// focus, so it reports no focus change that would clear
  /// [TreeViewItem._focusedByPress]; the flag is set only when focus can move.
  void _focusOnPress(BuildContext context) {
    final scope = item.focusNode.nearestScope;
    if (scope == null || !item.focusNode.canRequestFocus) return;
    item._focusedByPress = true;
    item.focusNode.requestFocus();
    FocusTraversalGroup.of(context).invalidateScopeData(scope);
  }

  void _onCheckboxInvoked() {
    onSelect();
    onInvoked(TreeViewItemInvokeReason.selectionToggle);
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    assert(debugCheckHasDirectionality(context));

    if (!item._visible) return const SizedBox.shrink();

    final theme = FluentTheme.of(context);
    final selected = item.selected ?? false;
    final direction = Directionality.of(context);

    return GestureDetector(
      onSecondaryTapDown: onSecondaryTap,
      child: HoverButton(
        hitTestBehavior: HitTestBehavior.translucent,
        gestures: gestures,
        shortcuts: item.isExpandable
            ? {
                const SingleActivator(
                  LogicalKeyboardKey.arrowLeft,
                ): VoidCallbackIntent(() {
                  if (item.expanded) {
                    // if the item is expanded, close it
                    onExpandToggle();
                  } else if (item.parent != null) {
                    // if the item is already closed and has a parent
                    // focus the parent
                    item.parent!.focusNode.requestFocus();
                  }
                }),
                const SingleActivator(
                  LogicalKeyboardKey.arrowRight,
                ): VoidCallbackIntent(() {
                  if (item.expanded) {
                    // if the item is already expanded, focus its first child
                    FocusScope.of(context).nextFocus();
                  } else {
                    // expand the item
                    onExpandToggle();
                  }
                }),
              }
            : {
                const SingleActivator(
                  LogicalKeyboardKey.arrowLeft,
                ): VoidCallbackIntent(() {
                  if (item.parent != null) {
                    // if the item has a parent, focus the parent
                    item.parent!.focusNode.requestFocus();
                  }
                }),
              },
        onPressed: selectionMode == TreeViewSelectionMode.single
            ? () {
                _focusOnPress(context);
                onSelect();
                onInvoked(TreeViewItemInvokeReason.pressed);
              }
            : () {
                _focusOnPress(context);
                onInvoked(TreeViewItemInvokeReason.pressed);
              },
        onFocusTap: _onCheckboxInvoked,
        onFocusChange: selectionMode == TreeViewSelectionMode.single
            ? (focused) {
                if (focused && !item._focusedByPress) {
                  onSelect();
                }
                if (!focused) item._focusedByPress = false;
              }
            : (focused) {
                if (!focused) item._focusedByPress = false;
              },
        autofocus: item.autofocus,
        focusNode: item.focusNode,
        semanticLabel: item.semanticLabel,
        margin: const EdgeInsetsDirectional.symmetric(
          vertical: 2,
          horizontal: 4,
        ),
        builder: (context, states) {
          final itemForegroundColor = WidgetStateExtension.forStates<Color>(
            states,
            disabled: theme.resources.textFillColorDisabled,
            pressed: theme.resources.textFillColorSecondary,
            none: theme.resources.textFillColorPrimary,
          );

          return FocusBorder(
            focused: states.isFocused && !item._focusedByPress,
            child: Stack(
              children: [
                // Indentation and selection indicator for single selection mode.
                Container(
                  constraints: BoxConstraints(
                    minHeight: clampDouble(
                      (selectionMode == TreeViewSelectionMode.multiple
                              ? 28.0
                              : 26.0) +
                          theme.visualDensity.baseSizeAdjustment.dy,
                      0,
                      double.infinity,
                    ),
                  ),
                  padding: EdgeInsetsDirectional.only(
                    start: selectionMode == TreeViewSelectionMode.multiple
                        ? !narrowSpacing
                              ? item.depth * _whiteSpace * 3
                              // The extra 4 pixels are added as the checkbox's
                              // width is not a multiple of 8.
                              : item.depth * (_whiteSpace * 2 + 4)
                        : !narrowSpacing
                        ? item.depth * _whiteSpace * 2
                        : item.depth * _whiteSpace,
                  ),
                  decoration: BoxDecoration(
                    color:
                        item.backgroundColor?.resolve(states) ??
                        ButtonThemeData.uncheckedInputColor(
                          theme,
                          [
                                TreeViewSelectionMode.multiple,
                                TreeViewSelectionMode.none,
                              ].contains(selectionMode)
                              ? states
                              : selected &&
                                    (states.isPressed ||
                                        states.isNone ||
                                        (states.isFocused && !states.isHovered))
                              ? {WidgetState.hovered}
                              : selected && states.isHovered
                              ? {WidgetState.pressed}
                              : states,
                          transparentWhenNone: true,
                        ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      // Checkbox for multi selection mode
                      if (selectionMode == TreeViewSelectionMode.multiple)
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: 8,
                            end: narrowSpacing ? 0.0 : _whiteSpace,
                          ),
                          child: ExcludeFocus(
                            child: Checkbox(
                              checked: item.selected,
                              onChanged: (value) => _onCheckboxInvoked(),
                            ),
                          ),
                        ),

                      // Expand icon with hitbox
                      if (item.isExpandable)
                        if (item.loading)
                          item.loadingWidget ?? loadingWidgetFallback
                        else
                          GestureDetector(
                            behavior: HitTestBehavior.deferToChild,
                            onTap: onExpandToggle,
                            child: Container(
                              // The hitbox for the chevron is three times the
                              // chevron's (max) width.
                              width: 24,
                              // The hitbox fills the available height.
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: switch (expandIconBuilder) {
                                final builder? => IconTheme.merge(
                                  data: IconThemeData(
                                    size: 8,
                                    color: itemForegroundColor,
                                  ),
                                  child: builder(context, item),
                                ),
                                null => Icon(
                                  item.expanded
                                      ? FluentIcons.chevron_down
                                      : direction == TextDirection.ltr
                                      ? FluentIcons.chevron_right
                                      : FluentIcons.chevron_left,
                                  size: 8,
                                  color: itemForegroundColor,
                                ),
                              },
                            ),
                          )
                      else
                        // Add padding to make all items of the same depth level
                        // have the same indentation, regardless whether or not
                        // they are expandable.
                        const Padding(
                          padding: EdgeInsetsDirectional.only(start: 24),
                        ),

                      // Leading icon
                      if (item.leading != null)
                        Container(
                          margin: EdgeInsetsDirectional.only(
                            start: narrowSpacing ? 0 : _whiteSpace,
                            end: narrowSpacing ? _whiteSpace : 2 * _whiteSpace,
                          ),
                          width: 20,
                          child: IconTheme.merge(
                            data: IconThemeData(
                              size: 20,
                              color: itemForegroundColor,
                            ),
                            child: item.leading!,
                          ),
                        )
                      else if (!narrowSpacing)
                        const SizedBox(width: _whiteSpace),

                      // Item content
                      Expanded(
                        child: DefaultTextStyle.merge(
                          style: TextStyle(
                            fontSize: 12,
                            color: itemForegroundColor,
                          ),
                          child: item.content,
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected && selectionMode == TreeViewSelectionMode.single)
                  PositionedDirectional(
                    top: 6,
                    bottom: 6,
                    start: 0,
                    child: Container(
                      width: 3,
                      decoration: BoxDecoration(
                        color: theme.accentColor.defaultBrushFor(
                          theme.brightness,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
