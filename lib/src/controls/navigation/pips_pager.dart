import 'dart:async';
import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart';
import 'package:fluent_ui/src/controls/navigation/page_arrow.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The size of a pip along the axis of the pager.
const double _kPipMainExtent = 12;

/// The size of a pip across the axis of the pager.
const double _kPipCrossExtent = 24;

/// The size of the previous and next buttons.
const double _kButtonExtent = 24;

/// The shape of the background of the buttons and of the pips.
const ShapeBorder _kBackgroundShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(4)),
);

/// Determines when a navigation button of a [PipsPager] is visible.
///
/// Unless it is [collapsed], a button keeps its space while it is hidden, so
/// that the pips don't move.
///
/// See also:
///
///  * [PipsPager.previousButtonVisibility], for the previous button
///  * [PipsPager.nextButtonVisibility], for the next button
enum PipsPagerButtonVisibility {
  /// The button is visible, except when there is no page to navigate to.
  visible,

  /// The button is visible only when the mouse is over the pager, except when
  /// there is no page to navigate to.
  visibleOnPointerOver,

  /// The button is never visible and doesn't take any space.
  collapsed,
}

/// Displays the pages of a collection as dots, called pips, and lets the user
/// navigate to one of them.
///
/// Use a [PipsPager] when the pages don't need to be numbered, such as below a
/// [FlipView]. It takes little space even if there are many pages, because it
/// displays [maxVisiblePips] pips at most and scrolls to the selected one.
///
/// Set [previousButtonVisibility] and [nextButtonVisibility] to add buttons that
/// navigate to the previous and to the next page.
///
/// The pips are a single tab stop, which starts on the selected one. The arrow
/// keys move the focus between the visible pips and the buttons, and the enter
/// and space keys navigate to the focused pip.
///
/// ![PipsPager showcase](https://learn.microsoft.com/en-us/windows/apps/design/controls/images/pipspager-flipview-example.png)
///
/// {@tool snippet}
/// This example shows how to use a pager with a [FlipView]:
///
/// ```dart
/// final controller = PageController();
/// int index = 0;
///
/// Column(
///   children: [
///     Expanded(
///       child: FlipView(
///         controller: controller,
///         onPageChanged: (value) => setState(() => index = value),
///         children: photos,
///       ),
///     ),
///     PipsPager(
///       numberOfPages: photos.length,
///       selectedIndex: index,
///       onChanged: (value) => controller.animateToPage(
///         value,
///         duration: FluentTheme.of(context).slowAnimationDuration,
///         curve: FluentTheme.of(context).animationCurve,
///       ),
///     ),
///   ],
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [FlipView], which displays a collection one item at a time
///  * [PageView], which scrolls page by page
///  * <https://learn.microsoft.com/en-us/windows/apps/design/controls/pipspager>
class PipsPager extends StatefulWidget {
  /// Creates a pips pager.
  const PipsPager({
    required this.numberOfPages,
    required this.selectedIndex,
    required this.onChanged,
    super.key,
    this.maxVisiblePips = 5,
    this.direction = Axis.horizontal,
    this.previousButtonVisibility = PipsPagerButtonVisibility.collapsed,
    this.nextButtonVisibility = PipsPagerButtonVisibility.collapsed,
    this.wrap = false,
    this.normalPipStyle,
    this.selectedPipStyle,
    this.previousButtonStyle,
    this.nextButtonStyle,
    this.focusNode,
    this.autofocus = false,
  }) : assert(
         numberOfPages == null || numberOfPages >= 0,
         'The number of pages can not be negative',
       ),
       assert(selectedIndex >= 0, 'The selected index can not be negative'),
       assert(maxVisiblePips > 0, 'At least one pip must be visible');

  /// The number of pages in the collection, or null if it is not known yet.
  ///
  /// If null, the pager starts with [maxVisiblePips] pips and adds one each time
  /// the last one is selected, so that there is always a next page. This is
  /// useful when the pages are loaded on demand. Provide the number of pages as
  /// soon as the last one is known.
  final int? numberOfPages;

  /// The index of the current page.
  ///
  /// If it is greater than the index of the last page, the last page is
  /// selected.
  final int selectedIndex;

  /// Called with the index of the page that the user wants to navigate to.
  ///
  /// The pager doesn't change the selected page by itself. Rebuild it with a new
  /// [selectedIndex] when the page has changed.
  ///
  /// If null, the pager is disabled.
  final ValueChanged<int>? onChanged;

  /// The maximum number of pips that are visible at the same time.
  ///
  /// If there are more pages, the pager scrolls to keep the selected pip in the
  /// center.
  ///
  /// Defaults to 5.
  final int maxVisiblePips;

  /// The axis along which the pips are displayed.
  ///
  /// When [Axis.horizontal], the pips follow the ambient [Directionality].
  ///
  /// Defaults to [Axis.horizontal].
  final Axis direction;

  /// When the button that navigates to the previous page is visible.
  ///
  /// It is hidden on the first page, unless [wrap] is true.
  ///
  /// Defaults to [PipsPagerButtonVisibility.collapsed].
  final PipsPagerButtonVisibility previousButtonVisibility;

  /// When the button that navigates to the next page is visible.
  ///
  /// It is hidden on the last page, unless [wrap] is true.
  ///
  /// Defaults to [PipsPagerButtonVisibility.collapsed].
  final PipsPagerButtonVisibility nextButtonVisibility;

  /// Whether the previous button navigates from the first page to the last one,
  /// and the next button from the last page to the first one.
  ///
  /// This has no effect while [numberOfPages] is null, because the last page is
  /// not known.
  ///
  /// Defaults to false.
  final bool wrap;

  /// The style of the pips that are not selected.
  ///
  /// {@template fluent_ui.PipsPager.pipStyle}
  /// Only these properties are used:
  ///
  ///  * [ButtonStyle.foregroundColor], the color of the pip
  ///  * [ButtonStyle.iconSize], the size of the pip, up to 12
  ///  * [ButtonStyle.shape], the shape of the pip, which is a circle by default
  ///  * [ButtonStyle.backgroundColor], the color displayed behind the pip
  ///
  /// The properties that are null, or that resolve to null, keep the default
  /// look. The area that receives the clicks always has the same size.
  /// {@endtemplate}
  ///
  /// See also:
  ///
  ///  * [selectedPipStyle], the style of the selected pip
  final ButtonStyle? normalPipStyle;

  /// The style of the selected pip.
  ///
  /// It doesn't inherit from [normalPipStyle].
  ///
  /// {@macro fluent_ui.PipsPager.pipStyle}
  final ButtonStyle? selectedPipStyle;

  /// The style of the button that navigates to the previous page.
  ///
  /// {@template fluent_ui.PipsPager.buttonStyle}
  /// Only these properties are used:
  ///
  ///  * [ButtonStyle.foregroundColor], the color of the arrow
  ///  * [ButtonStyle.iconSize], the size of the arrow
  ///  * [ButtonStyle.backgroundColor], the color of the button
  ///  * [ButtonStyle.shape], the shape of the button
  ///
  /// The properties that are null, or that resolve to null, keep the default
  /// look.
  /// {@endtemplate}
  final ButtonStyle? previousButtonStyle;

  /// The style of the button that navigates to the next page.
  ///
  /// {@macro fluent_ui.PipsPager.buttonStyle}
  final ButtonStyle? nextButtonStyle;

  /// The focus node of the pips.
  ///
  /// The previous and next buttons have their own focus nodes.
  final FocusNode? focusNode;

  /// {@macro flutter.widgets.Focus.autofocus}
  final bool autofocus;

  @override
  State<PipsPager> createState() => _PipsPagerState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IntProperty('numberOfPages', numberOfPages, ifNull: 'unknown'))
      ..add(IntProperty('selectedIndex', selectedIndex))
      ..add(IntProperty('maxVisiblePips', maxVisiblePips, defaultValue: 5))
      ..add(
        EnumProperty<Axis>(
          'direction',
          direction,
          defaultValue: Axis.horizontal,
        ),
      )
      ..add(
        EnumProperty<PipsPagerButtonVisibility>(
          'previousButtonVisibility',
          previousButtonVisibility,
          defaultValue: PipsPagerButtonVisibility.collapsed,
        ),
      )
      ..add(
        EnumProperty<PipsPagerButtonVisibility>(
          'nextButtonVisibility',
          nextButtonVisibility,
          defaultValue: PipsPagerButtonVisibility.collapsed,
        ),
      )
      ..add(FlagProperty('wrap', value: wrap, ifTrue: 'wraps'))
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'normalPipStyle',
          normalPipStyle,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'selectedPipStyle',
          selectedPipStyle,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'previousButtonStyle',
          previousButtonStyle,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'nextButtonStyle',
          nextButtonStyle,
          defaultValue: null,
        ),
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
      ..add(ObjectFlagProperty.has('onChanged', onChanged));
  }
}

class _PipsPagerState extends State<PipsPager>
    with SingleTickerProviderStateMixin {
  late final ScrollController _controller;

  /// Drives the scroll to the selected pip.
  ///
  /// [ScrollController.animateTo] is not used because the pips would ignore the
  /// pointer, and lose the clicks, until the end of the animation.
  late final AnimationController _scrollAnimation;
  final _scrollTween = Tween<double>(begin: 0, end: 0);

  double? _viewportExtent;
  bool _isHovered = false;

  /// The page the user asked for, until [PipsPager.selectedIndex] reaches it.
  ///
  /// Successive clicks on the buttons are relative to this page, because the
  /// index may only change when the animation of the pages is halfway through.
  int? _targetIndex;

  /// Forgets [_targetIndex] if the page doesn't change.
  Timer? _targetTimer;

  final _previousFocusNode = FocusNode(debugLabel: 'PipsPager previous button');
  final _nextFocusNode = FocusNode(debugLabel: 'PipsPager next button');
  FocusNode? _internalFocusNode;
  FocusNode get _pipsFocusNode =>
      widget.focusNode ??
      (_internalFocusNode ??= FocusNode(debugLabel: 'PipsPager pips'));

  /// The pip that the arrow keys move from when the pips are focused.
  ///
  /// The pips share a focus node, because a pip that is scrolled out of view is
  /// removed from the tree and would lose the focus.
  int _focusedIndex = 0;
  bool _showFocusedPip = false;

  /// Whether the pager was focused with the keyboard.
  bool _isFocused = false;

  /// The number of pips, including the ones that are scrolled out of view.
  ///
  /// If the number of pages is unknown, it only increases. There is always a pip
  /// after the selected one.
  int _pipCount = 0;

  int get _visiblePips => math.min(widget.maxVisiblePips, _pipCount);

  int get _selectedIndex =>
      math.min(widget.selectedIndex, math.max(0, _pipCount - 1));

  /// The number of pips that fit in the pager, once it has been laid out.
  int get _fittingPips {
    if (_visiblePips == 0 || !_controller.hasClients) return _visiblePips;
    final extent = _controller.position.viewportDimension;
    final fittingPips = (extent + precisionErrorTolerance) ~/ _kPipMainExtent;
    return fittingPips.clamp(1, _visiblePips);
  }

  /// The first visible pip when the selected one is centered and [visiblePips]
  /// pips are visible.
  ///
  /// The first and the last pips stay at the edges, and no pip is cut.
  int _firstPipOf(int visiblePips) => (_selectedIndex - visiblePips ~/ 2).clamp(
    0,
    math.max(0, _pipCount - visiblePips),
  );

  @override
  void initState() {
    super.initState();
    _updatePipCount();
    _controller = ScrollController(
      initialScrollOffset: _firstPipOf(_visiblePips) * _kPipMainExtent,
      keepScrollOffset: false,
    );
    _scrollAnimation = AnimationController(vsync: this)
      ..addListener(_handleScrollTick);
  }

  @override
  void didUpdateWidget(PipsPager oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updatePipCount();
    if (oldWidget.focusNode == null && widget.focusNode != null) {
      _internalFocusNode?.dispose();
      _internalFocusNode = null;
    }
    final target = _targetIndex;
    final numberOfPages = widget.numberOfPages;
    if (target != null) {
      final distance = (widget.selectedIndex - target).abs();
      final oldDistance = (oldWidget.selectedIndex - target).abs();
      if (distance == 0 ||
          distance > oldDistance ||
          (numberOfPages != null && target >= numberOfPages)) {
        _targetTimer?.cancel();
        _targetIndex = null;
      }
    }
    _releaseHiddenButtons();
    if (oldWidget.selectedIndex != widget.selectedIndex ||
        oldWidget.numberOfPages != widget.numberOfPages ||
        oldWidget.maxVisiblePips != widget.maxVisiblePips) {
      // The new pips must be laid out before it is possible to scroll to them.
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
    }
  }

  @override
  void dispose() {
    _targetTimer?.cancel();
    _previousFocusNode.dispose();
    _nextFocusNode.dispose();
    _internalFocusNode?.dispose();
    _scrollAnimation.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _updatePipCount() {
    _pipCount =
        widget.numberOfPages ??
        [
          _pipCount,
          widget.maxVisiblePips,
          widget.selectedIndex + 2,
        ].reduce(math.max);
  }

  void _handleScrollTick() {
    if (_controller.hasClients) {
      _controller.jumpTo(_scrollTween.transform(_scrollAnimation.value));
    }
  }

  /// Scrolls to the selected pip again when the space available for the pager
  /// has changed, because fewer pips may be visible than requested.
  bool _handleMetricsChanged(ScrollMetricsNotification notification) {
    final viewportExtent = notification.metrics.viewportDimension;
    if (viewportExtent != _viewportExtent) {
      _viewportExtent = viewportExtent;
      _scrollToSelected(animate: false);
    }
    return false;
  }

  void _scrollToSelected({bool animate = true}) {
    if (!mounted || !_controller.hasClients) return;
    _scrollAnimation.stop();

    _keepFocusedPipVisible();

    final position = _controller.position;
    final offset = math.min(
      _firstPipOf(_fittingPips) * _kPipMainExtent,
      position.maxScrollExtent,
    );
    if (offset == position.pixels) return;

    if (!animate) {
      _controller.jumpTo(offset);
      return;
    }

    final theme = FluentTheme.of(context);
    _scrollTween
      ..begin = position.pixels
      ..end = offset;
    _scrollAnimation
      ..duration = theme.mediumAnimationDuration
      ..value = 0
      ..animateTo(1, curve: theme.animationCurve);
  }

  /// The page that the previous or the next button navigates to, or null if
  /// there is none.
  int? _targetOf({required bool isNext}) {
    final target = (_targetIndex ?? _selectedIndex) + (isNext ? 1 : -1);
    final numberOfPages = widget.numberOfPages;
    if (numberOfPages == null) return target < 0 ? null : target;

    final lastPage = numberOfPages - 1;
    if (lastPage < 1) return null;
    if (target >= 0 && target <= lastPage) return target;
    if (!widget.wrap) return null;
    return isNext ? 0 : lastPage;
  }

  void _select(int index) {
    if (index == (_targetIndex ?? _selectedIndex)) return;

    setState(() => _targetIndex = index);
    _targetTimer?.cancel();
    _targetTimer = Timer(
      FluentTheme.of(context).slowAnimationDuration,
      () => setState(() => _targetIndex = null),
    );
    _releaseHiddenButtons();
    widget.onChanged?.call(index);
  }

  void _handlePipPressed(int index) {
    setState(() => _focusedIndex = index);
    _select(index);
  }

  /// Moves the focus to the pips when the focused button is hidden, because
  /// there is no more page to navigate to.
  void _releaseHiddenButtons() {
    if ((_previousFocusNode.hasFocus && _targetOf(isNext: false) == null) ||
        (_nextFocusNode.hasFocus && _targetOf(isNext: true) == null)) {
      _pipsFocusNode.requestFocus();
    }
  }

  void _keepFocusedPipVisible() {
    if (_visiblePips == 0) return;
    final firstPip = _firstPipOf(_fittingPips);
    final index = _focusedIndex.clamp(firstPip, firstPip + _fittingPips - 1);
    if (index != _focusedIndex) setState(() => _focusedIndex = index);
  }

  void _handleFocusChange(bool hasFocus) {
    final isFocused =
        hasFocus &&
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional;
    if (isFocused != _isFocused) setState(() => _isFocused = isFocused);
  }

  void _handlePipsFocusChange(bool hasFocus) {
    if (!hasFocus) return;
    setState(() => _focusedIndex = _targetIndex ?? _selectedIndex);
    _keepFocusedPipVisible();
  }

  /// Returns whether [key] moves the focus to the next pip, or null if it
  /// doesn't move the focus.
  bool? _isNextKey(LogicalKeyboardKey key) {
    final isMirrored =
        widget.direction == Axis.horizontal &&
        Directionality.of(context) == TextDirection.rtl;
    return switch (key) {
      LogicalKeyboardKey.arrowUp => false,
      LogicalKeyboardKey.arrowDown => true,
      LogicalKeyboardKey.arrowLeft => isMirrored,
      LogicalKeyboardKey.arrowRight => !isMirrored,
      _ => null,
    };
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    final isNext = _isNextKey(event.logicalKey);
    if (isNext == null) return KeyEventResult.ignored;

    _moveFocus(isNext: isNext);
    return KeyEventResult.handled;
  }

  /// Moves the focus to the next or to the previous pip.
  ///
  /// As in WinUI, the pager doesn't scroll until a pip is selected. The focus
  /// moves to the button when there is no more visible pip.
  void _moveFocus({required bool isNext}) {
    if (!_pipsFocusNode.hasFocus) {
      final isLeavingButton = isNext
          ? _previousFocusNode.hasFocus
          : _nextFocusNode.hasFocus;
      if (isLeavingButton) _pipsFocusNode.requestFocus();
      return;
    }

    final firstPip = _firstPipOf(_fittingPips);
    final index = _focusedIndex + (isNext ? 1 : -1);
    if (index >= firstPip && index < firstPip + _fittingPips) {
      setState(() => _focusedIndex = index);
      return;
    }

    final hasButton =
        _targetOf(isNext: isNext) != null &&
        (isNext
                ? widget.nextButtonVisibility
                : widget.previousButtonVisibility) !=
            PipsPagerButtonVisibility.collapsed;
    if (hasButton) {
      (isNext ? _nextFocusNode : _previousFocusNode).requestFocus();
    }
  }

  bool _isVisible(PipsPagerButtonVisibility visibility, int? page) {
    if (page == null) return false;
    return switch (visibility) {
      PipsPagerButtonVisibility.visible => true,
      PipsPagerButtonVisibility.visibleOnPointerOver =>
        (_isHovered || _isFocused) && widget.onChanged != null,
      PipsPagerButtonVisibility.collapsed => false,
    };
  }

  VoidCallback? _navigateTo(int? page) =>
      page == null || widget.onChanged == null ? null : () => _select(page);

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final isHorizontal = widget.direction == Axis.horizontal;
    final mainExtent = _visiblePips * _kPipMainExtent;

    final previousPage = _targetOf(isNext: false);
    final nextPage = _targetOf(isNext: true);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        includeSemantics: false,
        onFocusChange: _handleFocusChange,
        onKeyEvent: _handleKeyEvent,
        child: Flex(
          direction: widget.direction,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.previousButtonVisibility !=
                PipsPagerButtonVisibility.collapsed)
              _NavigationButton(
                isNext: false,
                focusNode: _previousFocusNode,
                style: widget.previousButtonStyle,
                axis: widget.direction,
                isVisible: _isVisible(
                  widget.previousButtonVisibility,
                  previousPage,
                ),
                onPressed: _navigateTo(previousPage),
              ),
            // The key keeps the scroll offset when the buttons are added or
            // removed.
            Flexible(
              key: const ValueKey('pips'),
              child: SizedBox(
                width: isHorizontal ? mainExtent : _kPipCrossExtent,
                height: isHorizontal ? _kPipCrossExtent : mainExtent,
                child: FocusableActionDetector(
                  focusNode: _pipsFocusNode,
                  autofocus: widget.autofocus,
                  enabled: widget.onChanged != null && _pipCount > 0,
                  actions: {
                    ActivateIntent: CallbackAction<ActivateIntent>(
                      onInvoke: (_) => _select(_focusedIndex),
                    ),
                    ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
                      onInvoke: (_) => _select(_focusedIndex),
                    ),
                  },
                  onFocusChange: _handlePipsFocusChange,
                  onShowFocusHighlight: (value) =>
                      setState(() => _showFocusedPip = value),
                  child: ScrollConfiguration(
                    behavior: ScrollConfiguration.of(
                      context,
                    ).copyWith(scrollbars: false),
                    child: NotificationListener<ScrollMetricsNotification>(
                      onNotification: _handleMetricsChanged,
                      child: ListView.builder(
                        controller: _controller,
                        scrollDirection: widget.direction,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemExtent: _kPipMainExtent,
                        itemCount: _pipCount,
                        itemBuilder: (context, index) => _Pip(
                          isSelected: index == _selectedIndex,
                          isFocused: _showFocusedPip && index == _focusedIndex,
                          style: index == _selectedIndex
                              ? widget.selectedPipStyle
                              : widget.normalPipStyle,
                          onPressed: widget.onChanged == null
                              ? null
                              : () => _handlePipPressed(index),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (widget.nextButtonVisibility !=
                PipsPagerButtonVisibility.collapsed)
              _NavigationButton(
                isNext: true,
                focusNode: _nextFocusNode,
                style: widget.nextButtonStyle,
                axis: widget.direction,
                isVisible: _isVisible(widget.nextButtonVisibility, nextPage),
                onPressed: _navigateTo(nextPage),
              ),
          ],
        ),
      ),
    );
  }
}

/// The button that navigates to the previous or to the next page.
class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.isNext,
    required this.focusNode,
    required this.style,
    required this.axis,
    required this.isVisible,
    required this.onPressed,
  });

  final bool isNext;
  final FocusNode focusNode;
  final ButtonStyle? style;
  final Axis axis;
  final bool isVisible;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isVisible ? 1 : 0,
      child: SizedBox.square(
        dimension: _kButtonExtent,
        child: HoverButton(
          focusNode: focusNode,
          onPressed: onPressed,
          builder: (context, states) => FocusBorder(
            focused: states.isFocused,
            renderOutside: false,
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: style?.backgroundColor?.resolve(states),
                shape: style?.shape?.resolve(states) ?? _kBackgroundShape,
              ),
              child: Center(
                child: PageArrow(
                  isNext: isNext,
                  axis: axis,
                  states: states,
                  style: style,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The dot that represents a page.
class _Pip extends StatelessWidget {
  const _Pip({
    required this.isSelected,
    required this.isFocused,
    required this.style,
    required this.onPressed,
  });

  final bool isSelected;
  final bool isFocused;
  final ButtonStyle? style;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final resources = FluentTheme.of(context).resources;

    return HoverButton(
      focusEnabled: false,
      onPressed: onPressed,
      builder: (context, buttonStates) {
        final states = {
          ...buttonStates,
          if (isSelected) WidgetState.selected,
          if (isFocused) WidgetState.focused,
        };
        final isLarge = !states.isPressed && (isSelected || states.isHovered);
        final size = style?.iconSize?.resolve(states) ?? (isLarge ? 6 : 4);
        final color =
            style?.foregroundColor?.resolve(states) ??
            (states.isDisabled
                ? resources.controlStrongFillColorDisabled
                : states.isPressed || states.isHovered
                ? resources.textFillColorSecondary
                : resources.controlStrongFillColorDefault);

        return FocusBorder(
          focused: isFocused,
          renderOutside: false,
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: style?.backgroundColor?.resolve(states),
              shape: _kBackgroundShape,
            ),
            child: Center(
              child: SizedBox.square(
                dimension: math.min(size, _kPipMainExtent),
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: color,
                    shape:
                        style?.shape?.resolve(states) ?? const CircleBorder(),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
