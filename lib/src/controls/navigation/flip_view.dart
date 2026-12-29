import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

/// How long the navigation buttons remain visible without any interaction.
const _kButtonsShowDuration = Duration(seconds: 3);

/// Displays a collection one item at a time and lets the user flip through it.
///
/// Use a [FlipView] for small or medium collections, up to 25 or so items, such
/// as the photos of an album or the pictures of a product. For larger
/// collections, prefer a [ListView] or a [GridView].
///
/// The [FlipView] expands to fill its parent, so it must be given a bounded
/// width and height.
///
/// ![FlipView showcase](https://learn.microsoft.com/en-us/windows/apps/design/controls/images/controls-flipview-horizonal.jpg)
///
/// {@tool snippet}
/// This example shows a basic flip view:
///
/// ```dart
/// SizedBox(
///   width: 400,
///   height: 270,
///   child: FlipView(
///     onPageChanged: (index) => debugPrint('Item $index'),
///     children: [
///       Image.asset('assets/cliff.jpg', fit: BoxFit.cover),
///       Image.asset('assets/grapes.jpg', fit: BoxFit.cover),
///       Image.asset('assets/sunset.jpg', fit: BoxFit.cover),
///     ],
///   ),
/// )
/// ```
/// {@end-tool}
///
/// ## Navigation buttons
///
/// Two buttons let the user flip to the previous and to the next item. They are
/// displayed when the mouse moves over the flip view or when it receives the
/// keyboard focus, and are hidden after three seconds without any interaction.
/// They are not displayed when the user interacts by touch, nor when there is
/// no item to flip to.
///
/// ## Controlling the displayed item
///
/// The [FlipView] keeps track of the displayed item by itself. Provide a
/// [controller] to choose the first item, or to flip from your own code:
///
/// ```dart
/// final controller = PageController(initialPage: 2);
///
/// FlipView(controller: controller, children: [...]);
///
/// controller.jumpToPage(0);
/// ```
///
/// See also:
///
///  * [FlipView.builder], which builds its items on demand
///  * [PageView], the widget used to lay out and scroll the items
///  * [TabView], to switch between documents or pages
///  * <https://learn.microsoft.com/en-us/windows/apps/design/controls/flipview>
class FlipView extends StatefulWidget {
  /// Creates a flip view that displays the given [children].
  FlipView({
    super.key,
    this.controller,
    this.onPageChanged,
    this.scrollDirection = Axis.horizontal,
    this.animate = true,
    this.backgroundColor,
    this.focusNode,
    this.autofocus = false,
    List<Widget> children = const <Widget>[],
  }) : itemCount = children.length,
       childrenDelegate = SliverChildListDelegate(children);

  /// Creates a flip view whose items are built on demand.
  ///
  /// [itemBuilder] is only called with indices greater than or equal to zero
  /// and less than [itemCount].
  ///
  /// Provide [findChildIndexCallback] to keep the state of the items when their
  /// order changes. See [SliverChildBuilderDelegate.findChildIndexCallback].
  FlipView.builder({
    required IndexedWidgetBuilder itemBuilder,
    required this.itemCount,
    super.key,
    this.controller,
    this.onPageChanged,
    this.scrollDirection = Axis.horizontal,
    this.animate = true,
    this.backgroundColor,
    this.focusNode,
    this.autofocus = false,
    ChildIndexGetter? findChildIndexCallback,
  }) : assert(itemCount >= 0, 'The item count can not be negative'),
       childrenDelegate = SliverChildBuilderDelegate(
         itemBuilder,
         childCount: itemCount,
         findChildIndexCallback: findChildIndexCallback,
       );

  /// The number of items in the flip view.
  final int itemCount;

  /// Provides the items of the flip view.
  final SliverChildDelegate childrenDelegate;

  /// Controls which item is displayed.
  ///
  /// If null, the flip view creates its own controller and displays the first
  /// item.
  final PageController? controller;

  /// Called with the index of the new item when the displayed item changes.
  ///
  /// This is called when more than half of the new item is visible, and when the
  /// displayed item is removed from the end of the collection.
  final ValueChanged<int>? onPageChanged;

  /// The axis along which the items are flipped.
  ///
  /// When [Axis.horizontal], the direction follows the ambient
  /// [Directionality].
  ///
  /// Defaults to [Axis.horizontal].
  final Axis scrollDirection;

  /// Whether to animate when the user flips to another item without a touch
  /// gesture.
  ///
  /// This doesn't affect the methods of the [controller].
  ///
  /// Defaults to true.
  final bool animate;

  /// The color displayed behind the items.
  ///
  /// It is visible when an item is transparent or doesn't fill the flip view.
  ///
  /// If null, [ResourceDictionary.solidBackgroundFillColorBase] is used.
  final Color? backgroundColor;

  /// {@macro flutter.widgets.Focus.focusNode}
  final FocusNode? focusNode;

  /// {@macro flutter.widgets.Focus.autofocus}
  final bool autofocus;

  @override
  State<FlipView> createState() => _FlipViewState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IntProperty('itemCount', itemCount))
      ..add(DiagnosticsProperty('controller', controller, defaultValue: null))
      ..add(
        EnumProperty<Axis>(
          'scrollDirection',
          scrollDirection,
          defaultValue: Axis.horizontal,
        ),
      )
      ..add(
        FlagProperty(
          'animate',
          value: animate,
          defaultValue: true,
          ifFalse: 'not animated',
        ),
      )
      ..add(
        ColorProperty('backgroundColor', backgroundColor, defaultValue: null),
      )
      ..add(DiagnosticsProperty('focusNode', focusNode, defaultValue: null))
      ..add(
        FlagProperty(
          'autofocus',
          value: autofocus,
          defaultValue: false,
          ifTrue: 'autofocus',
        ),
      )
      ..add(ObjectFlagProperty.has('onPageChanged', onPageChanged));
  }
}

class _FlipViewState extends State<FlipView> {
  late PageController _controller;

  /// The last index reported to [FlipView.onPageChanged].
  late int _index;

  /// The index the flip view is animating to, if the user pressed a button.
  ///
  /// Successive presses are relative to this index, because [_index] only
  /// changes when the animation is halfway through.
  int? _targetIndex;

  bool _showButtons = false;
  bool _isHoveringButton = false;
  Timer? _hideButtonsTimer;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? PageController();
    _index = _controller.initialPage;
  }

  @override
  void didUpdateWidget(FlipView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (oldWidget.controller == null) _controller.dispose();
      _controller = widget.controller ?? PageController();
    }
    final targetIndex = _targetIndex;
    if (targetIndex != null && targetIndex >= widget.itemCount) {
      _targetIndex = null;
    }
  }

  @override
  void dispose() {
    _hideButtonsTimer?.cancel();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  bool _canFlip(_FlipDirection direction) {
    final index = _targetIndex ?? _index;
    return switch (direction) {
      _FlipDirection.previous => index > 0,
      _FlipDirection.next => index < widget.itemCount - 1,
    };
  }

  void _flip(_FlipDirection direction) {
    if (!_canFlip(direction)) return;

    final index = (_targetIndex ?? _index) + direction.offset;
    final theme = FluentTheme.of(context);
    final duration = theme.slowAnimationDuration;
    if (!widget.animate || duration == Duration.zero) {
      _controller.jumpToPage(index);
      return;
    }

    setState(() => _targetIndex = index);
    unawaited(
      _controller.animateToPage(
        index,
        duration: duration,
        curve: theme.animationCurve,
      ),
    );
  }

  /// Shows the navigation buttons, and hides them after a while.
  void _revealButtons() {
    _hideButtonsTimer?.cancel();
    _hideButtonsTimer = Timer(_kButtonsShowDuration, _hideButtons);
    if (!_showButtons) setState(() => _showButtons = true);
  }

  /// Hides the navigation buttons, unless the mouse is over one of them.
  void _hideButtons() {
    if (_isHoveringButton) return;
    _hideButtonsTimer?.cancel();
    if (_showButtons) setState(() => _showButtons = false);
  }

  void _handleButtonHover(bool isHovering) {
    _isHoveringButton = isHovering;
    if (mounted) _revealButtons();
  }

  void _handlePointerDown(PointerDownEvent event) {
    if (event.kind == PointerDeviceKind.touch) _hideButtons();
  }

  void _handleFocusChange(bool hasFocus) {
    if (hasFocus &&
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional) {
      _revealButtons();
    }
  }

  bool _handleScroll(ScrollNotification notification) {
    if (notification.depth != 0) return false;
    if (notification is ScrollUpdateNotification) {
      _reportPage(notification.metrics);
    } else if (notification is ScrollEndNotification && _targetIndex != null) {
      setState(() => _targetIndex = null);
    }
    return false;
  }

  /// Reports the page changes that happen without scrolling.
  ///
  /// When the last items are removed, the [PageView] moves to the new last item
  /// but doesn't call [PageView.onPageChanged].
  bool _handleMetricsChanged(ScrollMetricsNotification notification) {
    if (notification.depth == 0) _reportPage(notification.metrics);
    return false;
  }

  void _reportPage(ScrollMetrics metrics) {
    if (widget.itemCount == 0 || metrics.viewportDimension == 0) return;
    if (metrics is! PageMetrics) return;

    final index = metrics.page!.round();
    if (index == _index) return;
    setState(() => _index = index);
    widget.onPageChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);

    return Focus(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onFocusChange: _handleFocusChange,
      child: MouseRegion(
        onEnter: (_) => _revealButtons(),
        onHover: (_) => _revealButtons(),
        child: Listener(
          onPointerDown: _handlePointerDown,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: ColoredBox(
              color:
                  widget.backgroundColor ??
                  theme.resources.solidBackgroundFillColorBase,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  NotificationListener<ScrollMetricsNotification>(
                    onNotification: _handleMetricsChanged,
                    child: NotificationListener<ScrollNotification>(
                      onNotification: _handleScroll,
                      child: PageView.custom(
                        controller: _controller,
                        scrollDirection: widget.scrollDirection,
                        childrenDelegate: widget.childrenDelegate,
                      ),
                    ),
                  ),
                  for (final direction in _FlipDirection.values)
                    _FlipButton(
                      direction: direction,
                      axis: widget.scrollDirection,
                      isVisible: _showButtons && _canFlip(direction),
                      onPressed: () => _flip(direction),
                      onHoverChanged: _handleButtonHover,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _FlipDirection {
  previous(-1),
  next(1);

  const _FlipDirection(this.offset);

  /// The difference between the new index and the current one.
  final int offset;
}

/// The button that flips to the previous or to the next item.
class _FlipButton extends StatelessWidget {
  const _FlipButton({
    required this.direction,
    required this.axis,
    required this.isVisible,
    required this.onPressed,
    required this.onHoverChanged,
  });

  final _FlipDirection direction;
  final Axis axis;
  final bool isVisible;
  final VoidCallback onPressed;
  final ValueChanged<bool> onHoverChanged;

  AlignmentGeometry get _alignment => switch ((axis, direction)) {
    (Axis.horizontal, _FlipDirection.previous) =>
      AlignmentDirectional.centerStart,
    (Axis.horizontal, _FlipDirection.next) => AlignmentDirectional.centerEnd,
    (Axis.vertical, _FlipDirection.previous) => Alignment.topCenter,
    (Axis.vertical, _FlipDirection.next) => Alignment.bottomCenter,
  };

  Size get _size => switch (axis) {
    Axis.horizontal => const Size(16, 38),
    Axis.vertical => const Size(38, 16),
  };

  @override
  Widget build(BuildContext context) {
    // The button stays in the tree while it is hidden. If it was removed under
    // the mouse, the end of the hover would never be reported.
    return Offstage(
      offstage: !isVisible,
      child: Align(
        alignment: _alignment,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: SizedBox.fromSize(
            size: _size,
            child: ExcludeSemantics(
              child: HoverButton(
                focusEnabled: false,
                onPressed: onPressed,
                onPointerEnter: (_) => onHoverChanged(true),
                onPointerExit: (_) => onHoverChanged(false),
                builder: (context, states) => Acrylic(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: _FlipButtonArrow(
                      direction: direction,
                      axis: axis,
                      states: states,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FlipButtonArrow extends StatelessWidget {
  const _FlipButtonArrow({
    required this.direction,
    required this.axis,
    required this.states,
  });

  final _FlipDirection direction;
  final Axis axis;
  final Set<WidgetState> states;

  @override
  Widget build(BuildContext context) {
    final resources = FluentTheme.of(context).resources;
    final isNext = direction == _FlipDirection.next;
    final pointsRight =
        isNext == (Directionality.of(context) == TextDirection.ltr);

    final (icon, fallbackIcon) = switch (axis) {
      Axis.horizontal when pointsRight => (
        WindowsIcons.caret_right_solid8,
        FluentIcons.caret_right_solid8,
      ),
      Axis.horizontal => (
        WindowsIcons.caret_left_solid8,
        FluentIcons.caret_left_solid8,
      ),
      Axis.vertical when isNext => (
        WindowsIcons.caret_down_solid8,
        FluentIcons.caret_down_solid8,
      ),
      Axis.vertical => (
        WindowsIcons.caret_up_solid8,
        FluentIcons.caret_up_solid8,
      ),
    };

    return Transform.scale(
      scale: states.isPressed ? 0.875 : 1,
      child: WindowsIcon(
        icon,
        fallbackIcon: fallbackIcon,
        size: 8,
        color: states.isPressed || states.isHovered
            ? resources.textFillColorSecondary
            : resources.controlStrongFillColorDefault,
      ),
    );
  }
}
