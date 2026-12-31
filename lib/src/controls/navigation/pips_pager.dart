import 'dart:async';
import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart';
import 'package:fluent_ui/src/controls/navigation/page_arrow.dart';
import 'package:flutter/foundation.dart';

/// The size of a pip along the axis of the pager.
const double _kPipMainExtent = 12;

/// The size of a pip across the axis of the pager.
const double _kPipCrossExtent = 24;

/// The size of the previous and next buttons.
const double _kButtonExtent = 24;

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
  }) : assert(numberOfPages >= 0, 'The number of pages can not be negative'),
       assert(selectedIndex >= 0, 'The selected index can not be negative'),
       assert(maxVisiblePips > 0, 'At least one pip must be visible');

  /// The number of pages in the collection.
  final int numberOfPages;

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
  /// Defaults to false.
  final bool wrap;

  @override
  State<PipsPager> createState() => _PipsPagerState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IntProperty('numberOfPages', numberOfPages))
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

  int get _visiblePips => math.min(widget.maxVisiblePips, widget.numberOfPages);

  int get _selectedIndex =>
      math.min(widget.selectedIndex, math.max(0, widget.numberOfPages - 1));

  /// The scroll offset that centers the selected pip when [visiblePips] pips are
  /// visible.
  ///
  /// The first and the last pips stay at the edges, and no pip is cut.
  double _offsetFor(int visiblePips) {
    final firstVisiblePip = (_selectedIndex - visiblePips ~/ 2).clamp(
      0,
      math.max(0, widget.numberOfPages - visiblePips),
    );
    return firstVisiblePip * _kPipMainExtent;
  }

  @override
  void initState() {
    super.initState();
    _controller = ScrollController(
      initialScrollOffset: _offsetFor(_visiblePips),
      keepScrollOffset: false,
    );
    _scrollAnimation = AnimationController(vsync: this)
      ..addListener(_handleScrollTick);
  }

  @override
  void didUpdateWidget(PipsPager oldWidget) {
    super.didUpdateWidget(oldWidget);
    final target = _targetIndex;
    if (target != null) {
      final distance = (widget.selectedIndex - target).abs();
      final oldDistance = (oldWidget.selectedIndex - target).abs();
      if (distance == 0 ||
          distance > oldDistance ||
          target >= widget.numberOfPages) {
        _targetTimer?.cancel();
        _targetIndex = null;
      }
    }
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
    _scrollAnimation.dispose();
    _controller.dispose();
    super.dispose();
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

    final position = _controller.position;
    final visiblePips =
        (position.viewportDimension + precisionErrorTolerance) ~/
        _kPipMainExtent;
    final offset = math.min(
      _offsetFor(math.max(1, visiblePips)),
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
    final lastPage = widget.numberOfPages - 1;
    if (lastPage < 1) return null;

    final target = (_targetIndex ?? _selectedIndex) + (isNext ? 1 : -1);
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
    widget.onChanged?.call(index);
  }

  bool _isVisible(PipsPagerButtonVisibility visibility, int? page) {
    if (page == null) return false;
    return switch (visibility) {
      PipsPagerButtonVisibility.visible => true,
      PipsPagerButtonVisibility.visibleOnPointerOver =>
        _isHovered && widget.onChanged != null,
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
      child: Flex(
        direction: widget.direction,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.previousButtonVisibility !=
              PipsPagerButtonVisibility.collapsed)
            _NavigationButton(
              isNext: false,
              axis: widget.direction,
              isVisible: _isVisible(
                widget.previousButtonVisibility,
                previousPage,
              ),
              onPressed: _navigateTo(previousPage),
            ),
          // The key keeps the scroll offset when the buttons are added or removed.
          Flexible(
            key: const ValueKey('pips'),
            child: SizedBox(
              width: isHorizontal ? mainExtent : _kPipCrossExtent,
              height: isHorizontal ? _kPipCrossExtent : mainExtent,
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
                    itemCount: widget.numberOfPages,
                    itemBuilder: (context, index) => _Pip(
                      isSelected: index == _selectedIndex,
                      onPressed: widget.onChanged == null
                          ? null
                          : () => _select(index),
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
              axis: widget.direction,
              isVisible: _isVisible(widget.nextButtonVisibility, nextPage),
              onPressed: _navigateTo(nextPage),
            ),
        ],
      ),
    );
  }
}

/// The button that navigates to the previous or to the next page.
class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.isNext,
    required this.axis,
    required this.isVisible,
    required this.onPressed,
  });

  final bool isNext;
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
          focusEnabled: false,
          onPressed: onPressed,
          builder: (context, states) => Center(
            child: PageArrow(isNext: isNext, axis: axis, states: states),
          ),
        ),
      ),
    );
  }
}

/// The dot that represents a page.
class _Pip extends StatelessWidget {
  const _Pip({required this.isSelected, required this.onPressed});

  final bool isSelected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final resources = FluentTheme.of(context).resources;

    return HoverButton(
      focusEnabled: false,
      onPressed: onPressed,
      builder: (context, states) {
        final isLarge = !states.isPressed && (isSelected || states.isHovered);

        return Center(
          child: SizedBox.square(
            dimension: isLarge ? 6 : 4,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: states.isDisabled
                    ? resources.controlStrongFillColorDisabled
                    : states.isPressed || states.isHovered
                    ? resources.textFillColorSecondary
                    : resources.controlStrongFillColorDefault,
              ),
            ),
          ),
        );
      },
    );
  }
}
