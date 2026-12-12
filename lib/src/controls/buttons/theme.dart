import 'dart:ui' show lerpDouble;

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';

/// Defines the visual properties for a button widget.
///
/// Used to style buttons like [Button], [FilledButton], [HyperlinkButton],
/// and [IconButton].
class ButtonStyle with Diagnosticable {
  /// Creates a button style.
  const ButtonStyle({
    this.textStyle,
    this.backgroundColor,
    this.foregroundColor,
    this.shadowColor,
    this.elevation,
    this.padding,
    this.shape,
    this.iconSize,
  });

  /// The text style for the button's child text widgets.
  final WidgetStateProperty<TextStyle?>? textStyle;

  /// The background color of the button.
  final WidgetStateProperty<Color?>? backgroundColor;

  /// The foreground color of the button (text and icon color).
  final WidgetStateProperty<Color?>? foregroundColor;

  /// The shadow color for the button's elevation.
  final WidgetStateProperty<Color?>? shadowColor;

  /// The elevation of the button.
  final WidgetStateProperty<double?>? elevation;

  /// The padding inside the button.
  final WidgetStateProperty<EdgeInsetsGeometry?>? padding;

  /// The shape of the button.
  final WidgetStateProperty<ShapeBorder?>? shape;

  /// The size of icons within the button.
  final WidgetStateProperty<double?>? iconSize;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(ObjectFlagProperty.has('textStyle', textStyle))
      ..add(ObjectFlagProperty.has('backgroundColor', backgroundColor))
      ..add(ObjectFlagProperty.has('foregroundColor', foregroundColor))
      ..add(ObjectFlagProperty.has('shadowColor', shadowColor))
      ..add(ObjectFlagProperty.has('elevation', elevation))
      ..add(ObjectFlagProperty.has('padding', padding))
      ..add(ObjectFlagProperty.has('shape', shape))
      ..add(ObjectFlagProperty.has('iconSize', iconSize));
  }

  /// Merges this [ButtonStyle] with another, with the other taking precedence.
  ButtonStyle? merge(ButtonStyle? other) {
    if (other == null) return this;
    return ButtonStyle(
      textStyle: other.textStyle ?? textStyle,
      backgroundColor: other.backgroundColor ?? backgroundColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      shadowColor: other.shadowColor ?? shadowColor,
      elevation: other.elevation ?? elevation,
      padding: other.padding ?? padding,
      shape: other.shape ?? shape,
      iconSize: other.iconSize ?? iconSize,
    );
  }

  /// Linearly interpolates between two [ButtonStyle] objects.
  static ButtonStyle lerp(ButtonStyle? a, ButtonStyle? b, double t) {
    return ButtonStyle(
      textStyle: lerpWidgetStateProperty<TextStyle?>(
        a?.textStyle,
        b?.textStyle,
        t,
        TextStyle.lerp,
      ),
      backgroundColor: lerpWidgetStateProperty<Color?>(
        a?.backgroundColor,
        b?.backgroundColor,
        t,
        Color.lerp,
      ),
      foregroundColor: lerpWidgetStateProperty<Color?>(
        a?.foregroundColor,
        b?.foregroundColor,
        t,
        Color.lerp,
      ),
      shadowColor: lerpWidgetStateProperty<Color?>(
        a?.shadowColor,
        b?.shadowColor,
        t,
        Color.lerp,
      ),
      elevation: lerpWidgetStateProperty<double?>(
        a?.elevation,
        b?.elevation,
        t,
        lerpDouble,
      ),
      padding: lerpWidgetStateProperty<EdgeInsetsGeometry?>(
        a?.padding,
        b?.padding,
        t,
        EdgeInsetsGeometry.lerp,
      ),
      shape: lerpWidgetStateProperty<ShapeBorder?>(
        a?.shape,
        b?.shape,
        t,
        ShapeBorder.lerp,
      ),
      iconSize: lerpWidgetStateProperty<double?>(
        a?.iconSize,
        b?.iconSize,
        t,
        lerpDouble,
      ),
    );
  }

  /// Creates a copy of this [ButtonStyle] with the given fields replaced.
  ButtonStyle copyWith({
    WidgetStateProperty<TextStyle?>? textStyle,
    WidgetStateProperty<Color?>? backgroundColor,
    WidgetStateProperty<Color?>? foregroundColor,
    WidgetStateProperty<Color?>? shadowColor,
    WidgetStateProperty<double?>? elevation,
    WidgetStateProperty<EdgeInsetsGeometry?>? padding,
    WidgetStateProperty<ShapeBorder?>? shape,
    WidgetStateProperty<double?>? iconSize,
  }) {
    return ButtonStyle(
      textStyle: textStyle ?? this.textStyle,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      shadowColor: shadowColor ?? this.shadowColor,
      elevation: elevation ?? this.elevation,
      padding: padding ?? this.padding,
      shape: shape ?? this.shape,
      iconSize: iconSize ?? this.iconSize,
    );
  }
}

/// An inherited widget that defines the configuration for
/// [Button]s in this widget's subtree.
///
/// Values specified here are used for [Button] properties that are not
/// given an explicit non-null value.
class ButtonTheme extends InheritedTheme {
  /// Creates a theme that controls how descendant [Button]s should look like.
  const ButtonTheme({required super.child, required this.data, super.key});

  /// The properties for descendant [Button] widgets.
  final ButtonThemeData data;

  /// Creates a theme that merges the nearest [ButtonTheme] with [data].
  static Widget merge({
    required ButtonThemeData data,
    required Widget child,
    Key? key,
  }) {
    return Builder(
      builder: (context) {
        return ButtonTheme(
          key: key,
          data: ButtonTheme.of(context).merge(data),
          child: child,
        );
      },
    );
  }

  /// Returns the closest [ButtonThemeData] which encloses the given context.
  ///
  /// Resolution order:
  /// 1. Global theme from [FluentThemeData.buttonTheme]
  /// 2. Local [ButtonTheme] ancestor
  ///
  /// Typical usage is as follows:
  ///
  /// ```dart
  /// ButtonThemeData theme = ButtonTheme.of(context);
  /// ```
  static ButtonThemeData of(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final theme = FluentTheme.of(context);
    final inheritedTheme = context
        .dependOnInheritedWidgetOfExactType<ButtonTheme>();
    return theme.buttonTheme.merge(inheritedTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return ButtonTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<ButtonThemeData>('data', data));
  }

  @override
  bool updateShouldNotify(ButtonTheme oldWidget) => data != oldWidget.data;
}

/// Theme data for button widgets.
///
/// This class defines the default styles for different button types in the
/// Fluent UI design system.
@immutable
class ButtonThemeData with Diagnosticable {
  /// The style for default [Button] widgets.
  final ButtonStyle? defaultButtonStyle;

  /// The style for [FilledButton] widgets.
  final ButtonStyle? filledButtonStyle;

  /// The style for [HyperlinkButton] widgets.
  final ButtonStyle? hyperlinkButtonStyle;

  /// The style for outlined button widgets.
  final ButtonStyle? outlinedButtonStyle;

  /// The style for [IconButton] widgets.
  ///
  /// Also used by small and tiny icon buttons when [smallIconButtonStyle] is
  /// null.
  final ButtonStyle? iconButtonStyle;

  /// The style for small and tiny [IconButton] widgets.
  ///
  /// An icon button is small when its [IconButton.iconButtonMode] is
  /// [IconButtonMode.small] or [IconButtonMode.tiny], or when it has no mode
  /// and a [SmallIconButton] is above it, such as the buttons inside a
  /// [TextBox] or a [PasswordBox].
  ///
  /// If null, [iconButtonStyle] is used.
  final ButtonStyle? smallIconButtonStyle;

  /// Creates button theme data with optional styles for each button type.
  const ButtonThemeData({
    this.defaultButtonStyle,
    this.filledButtonStyle,
    this.hyperlinkButtonStyle,
    this.outlinedButtonStyle,
    this.iconButtonStyle,
    this.smallIconButtonStyle,
  });

  /// Creates button theme data with the same style for all button types.
  const ButtonThemeData.all(ButtonStyle? style)
    : defaultButtonStyle = style,
      filledButtonStyle = style,
      hyperlinkButtonStyle = style,
      outlinedButtonStyle = style,
      iconButtonStyle = style,
      smallIconButtonStyle = style;

  /// Linearly interpolates between two [ButtonThemeData] objects.
  static ButtonThemeData lerp(
    ButtonThemeData? a,
    ButtonThemeData? b,
    double t,
  ) {
    return const ButtonThemeData();
  }

  /// Merges this [ButtonThemeData] with another, with the other taking
  /// precedence.
  ButtonThemeData merge(ButtonThemeData? style) {
    if (style == null) return this;
    return ButtonThemeData(
      outlinedButtonStyle: style.outlinedButtonStyle ?? outlinedButtonStyle,
      filledButtonStyle: style.filledButtonStyle ?? filledButtonStyle,
      hyperlinkButtonStyle: style.hyperlinkButtonStyle ?? hyperlinkButtonStyle,
      defaultButtonStyle: style.defaultButtonStyle ?? defaultButtonStyle,
      iconButtonStyle: style.iconButtonStyle ?? iconButtonStyle,
      smallIconButtonStyle: style.smallIconButtonStyle ?? smallIconButtonStyle,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'outlinedButtonStyle',
          outlinedButtonStyle,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'filledButtonStyle',
          filledButtonStyle,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'hyperlinkButtonStyle',
          hyperlinkButtonStyle,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'defaultButtonStyle',
          defaultButtonStyle,
        ),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>('iconButtonStyle', iconButtonStyle),
      )
      ..add(
        DiagnosticsProperty<ButtonStyle>(
          'smallIconButtonStyle',
          smallIconButtonStyle,
        ),
      );
  }

  /// Defines the default color used by [Button]s using the current brightness
  /// and state.
  static Color buttonColor(
    BuildContext context,
    Set<WidgetState> states, {
    bool transparentWhenNone = false,
  }) {
    final res = FluentTheme.of(context).resources;
    if (states.isPressed) {
      return res.controlFillColorTertiary;
    } else if (states.isHovered) {
      return res.controlFillColorSecondary;
    } else if (states.isDisabled) {
      return res.controlFillColorDisabled;
    }
    return transparentWhenNone
        ? res.subtleFillColorTransparent
        : res.controlFillColorDefault;
  }

  /// Defines the default foregournd color used by [Button]s using the current brightness
  /// and state.
  static Color buttonForegroundColor(
    BuildContext context,
    Set<WidgetState> states,
  ) {
    final res = FluentTheme.of(context).resources;
    if (states.isPressed) {
      return res.textFillColorSecondary;
    } else if (states.isDisabled) {
      return res.textFillColorDisabled;
    }
    return res.textFillColorPrimary;
  }

  /// Returns the default shape border for buttons based on the current state.
  ///
  /// At rest and on hover, this matches the WinUI `ControlElevationBorderBrush`:
  /// the border is [ResourceDictionary.controlStrokeColorDefault], with a
  /// [ResourceDictionary.controlStrokeColorSecondary] edge that fades out over
  /// 3 pixels. The edge is at the bottom in light theme and at the top in dark
  /// theme. When pressed or disabled, the border is
  /// [ResourceDictionary.controlStrokeColorDefault].
  static ShapeBorder shapeBorder(
    BuildContext context,
    Set<WidgetState> states,
  ) {
    final theme = FluentTheme.of(context);
    if (states.isPressed || states.isDisabled) {
      return RoundedRectangleBorder(
        side: BorderSide(color: theme.resources.controlStrokeColorDefault),
        borderRadius: BorderRadius.circular(4),
      );
    } else {
      return RoundedRectangleGradientBorder(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.resources.controlStrokeColorSecondary,
            theme.resources.controlStrokeColorDefault,
          ],
          stops: const [0.33, 1.0],
          transform: _ElevationBorderTransform(
            fromBottom: theme.brightness == Brightness.light,
          ),
        ),
      );
    }
  }

  /// Defines the default color used for inputs when checked, such as checkbox,
  /// radio button and toggle switch. It's based on the current style and the
  /// current state.
  static Color checkedInputColor(
    FluentThemeData theme,
    Set<WidgetState> states,
  ) {
    return FilledButton.backgroundColor(theme, states);
  }

  /// Defines the default color used for unchecked inputs, such as checkbox,
  /// radio button and toggle switch, based on the current state.
  static Color uncheckedInputColor(
    FluentThemeData theme,
    Set<WidgetState> states, {
    bool transparentWhenNone = false,
    bool transparentWhenDisabled = false,
  }) {
    final res = theme.resources;
    if (states.isDisabled) {
      if (transparentWhenDisabled) return res.subtleFillColorTransparent;
      return res.controlAltFillColorDisabled;
    }
    if (states.isPressed) return res.subtleFillColorTertiary;
    if (states.isHovered) return res.subtleFillColorSecondary;
    return transparentWhenNone
        ? res.subtleFillColorTransparent
        : res.controlAltFillColorSecondary;
  }
}

/// Fits a top-to-bottom [LinearGradient] into the 3 pixels at one edge of the
/// painted rectangle, like the WinUI `ControlElevationBorderBrush`, which is a
/// `LinearGradientBrush` from (0, 0) to (0, 3) with `MappingMode="Absolute"`.
///
/// If [fromBottom] is true, the gradient is flipped vertically so that it
/// starts at the bottom edge, as in the light theme brush.
class _ElevationBorderTransform extends GradientTransform {
  const _ElevationBorderTransform({required this.fromBottom});

  /// The height of the gradient, in logical pixels.
  static const double extent = 3;

  /// Whether the gradient starts at the bottom edge instead of the top edge.
  final bool fromBottom;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    if (bounds.height <= 0) return null;
    final scale = extent / bounds.height;
    return Matrix4.identity()
      ..translateByDouble(0, fromBottom ? bounds.bottom : bounds.top, 0, 1)
      ..scaleByDouble(1, fromBottom ? -scale : scale, 1, 1)
      ..translateByDouble(0, -bounds.top, 0, 1);
  }

  @override
  bool operator ==(Object other) =>
      other is _ElevationBorderTransform && other.fromBottom == fromBottom;

  @override
  int get hashCode => fromBottom.hashCode;
}
