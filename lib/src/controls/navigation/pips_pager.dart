import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';

/// The size of a pip along the axis of the pager.
const double _kPipMainExtent = 12;

/// The size of a pip across the axis of the pager.
const double _kPipCrossExtent = 24;

/// Displays the pages of a collection as dots, called pips, and lets the user
/// navigate to one of them.
///
/// Use a [PipsPager] when the pages don't need to be numbered, such as below a
/// [FlipView]. It takes little space even if there are many pages, because it
/// displays [maxVisiblePips] pips at most and scrolls to the selected one.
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
    if (oldWidget.selectedIndex != widget.selectedIndex ||
        oldWidget.numberOfPages != widget.numberOfPages ||
        oldWidget.maxVisiblePips != widget.maxVisiblePips) {
      // The new pips must be laid out before it is possible to scroll to them.
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
    }
  }

  @override
  void dispose() {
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

  void _select(int index) {
    if (index != _selectedIndex) widget.onChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final isHorizontal = widget.direction == Axis.horizontal;
    final mainExtent = _visiblePips * _kPipMainExtent;

    return Flex(
      direction: widget.direction,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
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
      ],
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
