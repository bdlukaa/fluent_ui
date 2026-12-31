import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';

/// How long the navigation buttons remain visible without any interaction.
const _kButtonsShowDuration = Duration(seconds: 3);

/// How long the mouse wheel must be still before it can flip again.
///
/// This prevents a single flick from flipping through several items.
const _kWheelPauseDuration = Duration(milliseconds: 200);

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
/// ## Keyboard, mouse wheel and trackpad
///
/// When the flip view is focused, the arrow keys, `Page Up` and `Page Down` flip
/// to the previous or to the next item, and `Home` and `End` display the first
/// or the last item.
///
/// The mouse wheel flips one item at a time, and so does scrolling up or down
/// with a trackpad. When there is no item left to flip to, they scroll the page
/// that contains the flip view.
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
       childrenDelegate = SliverChildListDelegate([
         for (final child in children) _FlipViewItem.wrap(child),
       ]);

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
         (context, index) => _FlipViewItem.wrap(itemBuilder(context, index)),
         childCount: itemCount,
         findChildIndexCallback: findChildIndexCallback == null
             ? null
             : (key) => findChildIndexCallback(
                 key is _FlipViewItemKey ? key.value : key,
               ),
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

  /// The index the flip view is animating to, if the user flipped the item.
  ///
  /// Successive flips are relative to this index, because [_index] only changes
  /// when the animation is halfway through.
  int? _targetIndex;

  bool _showButtons = false;
  bool _isHoveringButton = false;
  Timer? _hideButtonsTimer;

  FocusNode? _internalFocusNode;
  FocusNode get _focusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  /// Whether the focus was received from a click or a touch.
  ///
  /// The focus border is not displayed in this case.
  bool _isPointerFocused = false;
  bool _showFocusBorder = false;

  /// Whether a flip view inside of an item already received the pointer.
  bool _isPointerClaimed = false;

  /// Active while the mouse wheel is considered to be still turning.
  Timer? _wheelTimer;
  _FlipDirection? _lastWheelDirection;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusNodeChanged);
    _controller = widget.controller ?? PageController();
    _index = _controller.initialPage;
  }

  @override
  void didUpdateWidget(FlipView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _handleFocusNodeChanged,
      );
      if (oldWidget.focusNode == null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _focusNode.addListener(_handleFocusNodeChanged);
    }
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
    _wheelTimer?.cancel();
    _focusNode.removeListener(_handleFocusNodeChanged);
    _internalFocusNode?.dispose();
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
    if (_canFlip(direction)) {
      _flipTo((_targetIndex ?? _index) + direction.offset);
    }
  }

  /// Displays the item at [index].
  ///
  /// As in WinUI, only the flips to an adjacent item are animated.
  void _flipTo(int index) {
    final currentIndex = _targetIndex ?? _index;
    if (index == currentIndex) return;

    final theme = FluentTheme.of(context);
    final duration = theme.slowAnimationDuration;
    final isAdjacent = (index - currentIndex).abs() == 1;
    if (!widget.animate || !isAdjacent || duration == Duration.zero) {
      setState(() => _targetIndex = null);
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

  /// Returns the index that [key] flips to, if any.
  int? _indexForKey(LogicalKeyboardKey key) {
    final index = _targetIndex ?? _index;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return switch (key) {
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => widget.itemCount - 1,
      LogicalKeyboardKey.arrowUp || LogicalKeyboardKey.pageUp => index - 1,
      LogicalKeyboardKey.arrowDown || LogicalKeyboardKey.pageDown => index + 1,
      LogicalKeyboardKey.arrowLeft => isRtl ? index + 1 : index - 1,
      LogicalKeyboardKey.arrowRight => isRtl ? index - 1 : index + 1,
      _ => null,
    };
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent || widget.itemCount == 0) {
      return KeyEventResult.ignored;
    }
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    final index = _indexForKey(event.logicalKey);
    if (index == null || _isEditingText) return KeyEventResult.ignored;

    // The focused widget may be removed with the item that contains it.
    _focusNode.requestFocus();
    _isPointerFocused = false;
    _flipTo(index.clamp(0, widget.itemCount - 1));
    _updateFocusBorder();
    _revealButtons();
    return KeyEventResult.handled;
  }

  /// Whether a text field inside of an item is focused.
  ///
  /// Its shortcuts are defined at the root of the app, so the flip view receives
  /// the keys first.
  bool get _isEditingText {
    final context = FocusManager.instance.primaryFocus?.context;
    return context?.findAncestorStateOfType<EditableTextState>() != null;
  }

  _FlipDirection? _wheelDirection(PointerScrollEvent event) {
    final Offset(:dx, :dy) = event.scrollDelta;
    final double delta;
    if (widget.scrollDirection == Axis.vertical || dy.abs() >= dx.abs()) {
      delta = dy;
    } else {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      delta = isRtl ? -dx : dx;
    }
    if (delta == 0) return null;
    return delta > 0 ? _FlipDirection.next : _FlipDirection.previous;
  }

  bool get _isScrolling => _controller.positions.any(
    (position) => position.isScrollingNotifier.value,
  );

  bool _isWheelTurning(_FlipDirection direction) {
    return (_wheelTimer?.isActive ?? false) && direction == _lastWheelDirection;
  }

  /// Claims the wheel events before the [PageView], which would scroll freely.
  ///
  /// The events are left to the ancestors if there is no item to flip to.
  void _handlePointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final direction = _wheelDirection(event);
    if (direction == null) return;

    if (_canFlip(direction) ||
        _isWheelTurning(direction) ||
        _targetIndex != null) {
      GestureBinding.instance.pointerSignalResolver.register(
        event,
        (_) => _handleWheel(event, direction),
      );
    }
  }

  void _handleWheel(PointerScrollEvent event, _FlipDirection direction) {
    event.respond(allowPlatformDefault: false);
    if (HardwareKeyboard.instance.isControlPressed) return;

    if (!_isWheelTurning(direction)) {
      if (!_canFlip(direction)) return;
      _lastWheelDirection = direction;
      _flipFromScroll(direction);
    }
    _wheelTimer?.cancel();
    _wheelTimer = Timer(_kWheelPauseDuration, () {});
  }

  void _flipFromScroll(_FlipDirection direction) {
    if (_focusNode.hasFocus) _requestPointerFocus();
    _flip(direction);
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

    context.findAncestorStateOfType<_FlipViewState>()?._isPointerClaimed = true;
    if (_isPointerClaimed) {
      _isPointerClaimed = false;
      return;
    }

    // Let the widgets of the item keep the focus.
    if (_focusNode.hasFocus && !_focusNode.hasPrimaryFocus) return;
    _requestPointerFocus();
  }

  void _requestPointerFocus() {
    _isPointerFocused = true;
    _focusNode.requestFocus();
    _updateFocusBorder();
  }

  void _handleButtonPressed(_FlipDirection direction) {
    _requestPointerFocus();
    _flip(direction);
  }

  void _handleFocusChange(bool hasFocus) {
    if (hasFocus && _isKeyboardHighlighted) _revealButtons();
  }

  bool get _isKeyboardHighlighted =>
      FocusManager.instance.highlightMode == FocusHighlightMode.traditional;

  void _handleFocusNodeChanged() {
    if (!_focusNode.hasPrimaryFocus) _isPointerFocused = false;
    _updateFocusBorder();
  }

  void _updateFocusBorder() {
    final showFocusBorder =
        _focusNode.hasPrimaryFocus &&
        !_isPointerFocused &&
        _isKeyboardHighlighted;
    if (showFocusBorder != _showFocusBorder) {
      setState(() => _showFocusBorder = showFocusBorder);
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
      focusNode: _focusNode,
      autofocus: widget.autofocus,
      onFocusChange: _handleFocusChange,
      onKeyEvent: _handleKeyEvent,
      child: MouseRegion(
        onEnter: (_) => _revealButtons(),
        onHover: (_) => _revealButtons(),
        child: Listener(
          onPointerDown: _handlePointerDown,
          onPointerSignal: _handlePointerSignal,
          child: FocusBorder(
            focused: _showFocusBorder,
            renderOutside: false,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: ColoredBox(
                color:
                    widget.backgroundColor ??
                    theme.resources.solidBackgroundFillColorBase,
                child: RawGestureDetector(
                  excludeFromSemantics: true,
                  gestures: {
                    if (widget.scrollDirection == Axis.horizontal)
                      _TrackpadFlipRecognizer:
                          GestureRecognizerFactoryWithHandlers<
                            _TrackpadFlipRecognizer
                          >(
                            _TrackpadFlipRecognizer.new,
                            (recognizer) => recognizer
                              ..canFlip = _canFlip
                              ..onFlip = _flipFromScroll,
                          ),
                  },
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
                      // The items don't receive the pointer while they move.
                      Listener(
                        behavior: HitTestBehavior.translucent,
                        onPointerSignal: (event) {
                          if (_isScrolling) _handlePointerSignal(event);
                        },
                        child: const SizedBox.expand(),
                      ),
                      for (final direction in _FlipDirection.values)
                        _FlipButton(
                          direction: direction,
                          axis: widget.scrollDirection,
                          isVisible: _showButtons && _canFlip(direction),
                          onPressed: () => _handleButtonPressed(direction),
                          onHoverChanged: _handleButtonHover,
                        ),
                    ],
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

/// Flips a horizontal [FlipView] when the user scrolls vertically on a trackpad.
///
/// Flutter reports the scrolls of a trackpad as drags, and not as wheel events.
/// The [PageView] only recognizes the ones along its own axis.
class _TrackpadFlipRecognizer extends VerticalDragGestureRecognizer {
  _TrackpadFlipRecognizer()
    : super(supportedDevices: const {PointerDeviceKind.trackpad}) {
    onStart = (_) => onFlip?.call(_direction);
  }

  bool Function(_FlipDirection direction)? canFlip;
  ValueChanged<_FlipDirection>? onFlip;

  _FlipDirection get _direction =>
      globalDistanceMoved < 0 ? _FlipDirection.next : _FlipDirection.previous;

  /// Leaves the gesture to the ancestors if there is no item to flip to.
  @override
  bool hasSufficientGlobalDistanceToAccept(
    PointerDeviceKind pointerDeviceKind,
    double? deviceTouchSlop,
  ) {
    return super.hasSufficientGlobalDistanceToAccept(
          pointerDeviceKind,
          deviceTouchSlop,
        ) &&
        (canFlip?.call(_direction) ?? false);
  }
}

/// Identifies a [_FlipViewItem] from the key of the item it contains.
class _FlipViewItemKey extends ValueKey<Key> {
  const _FlipViewItemKey(super.value);
}

/// Sends the wheel events that no widget of the item used to the [FlipView].
///
/// This must be below the [PageView] in the tree, because the deepest widget is
/// the first one that can claim a wheel event.
class _FlipViewItem extends StatelessWidget {
  const _FlipViewItem({required this.child, super.key});

  factory _FlipViewItem.wrap(Widget child) {
    final key = child.key;
    return _FlipViewItem(
      key: key == null ? null : _FlipViewItemKey(key),
      child: child,
    );
  }

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerSignal: (event) => context
          .findAncestorStateOfType<_FlipViewState>()
          ?._handlePointerSignal(event),
      child: child,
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
                  luminosityAlpha: FluentTheme.of(
                    context,
                  ).acrylicLuminosityOpacity,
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

    return Transform.scale(
      scale: states.isPressed ? 0.875 : 1,
      child: IconTheme.merge(
        data: IconThemeData(
          size: 8,
          color: states.isPressed || states.isHovered
              ? resources.textFillColorSecondary
              : resources.controlStrongFillColorDefault,
        ),
        child: switch (axis) {
          Axis.horizontal when pointsRight => const WindowsIcon(
            WindowsIcons.caret_right_solid8,
            fallbackIcon: FluentIcons.caret_right_solid8,
          ),
          Axis.horizontal => const WindowsIcon(
            WindowsIcons.caret_left_solid8,
            fallbackIcon: FluentIcons.caret_left_solid8,
          ),
          Axis.vertical when isNext => const WindowsIcon(
            WindowsIcons.caret_down_solid8,
            fallbackIcon: FluentIcons.caret_down_solid8,
          ),
          Axis.vertical => const WindowsIcon(
            WindowsIcons.caret_up_solid8,
            fallbackIcon: FluentIcons.caret_up_solid8,
          ),
        },
      ),
    );
  }
}
