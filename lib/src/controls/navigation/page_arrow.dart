import 'package:fluent_ui/fluent_ui.dart';

/// The arrow of the buttons that navigate to the previous or to the next page
/// of a [FlipView] or a [PipsPager].
///
/// This widget is not exported by the library.
class PageArrow extends StatelessWidget {
  /// Creates the arrow of a navigation button.
  const PageArrow({
    required this.isNext,
    required this.axis,
    required this.states,
    super.key,
    this.style,
  });

  /// Whether the arrow points to the next page, or to the previous one.
  final bool isNext;

  /// The axis along which the pages are laid out.
  ///
  /// When [Axis.horizontal], the arrow follows the ambient [Directionality].
  final Axis axis;

  /// The states of the button.
  final Set<WidgetState> states;

  /// Customizes the color and the size of the arrow.
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final resources = FluentTheme.of(context).resources;
    final pointsRight =
        isNext == (Directionality.of(context) == TextDirection.ltr);

    return Transform.scale(
      scale: states.isPressed ? 0.875 : 1,
      child: IconTheme.merge(
        data: IconThemeData(
          size: style?.iconSize?.resolve(states) ?? 8,
          color:
              style?.foregroundColor?.resolve(states) ??
              (states.isDisabled
                  ? resources.controlStrongFillColorDisabled
                  : states.isPressed || states.isHovered
                  ? resources.textFillColorSecondary
                  : resources.controlStrongFillColorDefault),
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
