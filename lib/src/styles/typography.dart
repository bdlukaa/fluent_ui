import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';

/// Defines the text styles used throughout a Fluent UI application.
///
/// [Typography] implements the Windows 11 Type Ramp, providing a consistent
/// text hierarchy for your UI. The type ramp establishes crucial relationships
/// between text styles on a page, helping users read content easily.
///
/// ## Type ramp
///
/// | Style       | Size | Line height | Weight   |
/// |:------------|-----:|------------:|:---------|
/// | [display]   | 68px | 92px        | Semibold |
/// | [titleLarge]| 40px | 52px        | Semibold |
/// | [title]     | 28px | 36px        | Semibold |
/// | [subtitle]  | 20px | 28px        | Semibold |
/// | [bodyLarge] | 18px | 24px        | Regular  |
/// | [bodyStrong]| 14px | 20px        | Semibold |
/// | [body]      | 14px | 20px        | Regular  |
/// | [caption]   | 12px | 16px        | Regular  |
///
/// {@tool snippet}
/// Access typography styles from the theme:
///
/// ```dart
/// Text(
///   'Title',
///   style: FluentTheme.of(context).typography.title,
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [FluentThemeData.typography], where this is configured
///  * <https://learn.microsoft.com/en-us/windows/apps/design/signature-experiences/typography>
class Typography with Diagnosticable {
  /// The style for the largest text on the screen (`68/92px`).
  final TextStyle? display;

  /// The style for hero display headers (`52/64px` — Fluent 2 `hero700`/`800`).
  final TextStyle? hero;

  /// The style for large titles (`40/52px` — Fluent 2 `largeTitle`).
  final TextStyle? titleLarge;

  /// The style for primary section titles (`32/40px` — Fluent 2 `title1`).
  final TextStyle? title1;

  /// The style for standard titles (`28/36px` — Fluent 2 `title2`).
  final TextStyle? title;

  /// The style for compact titles (`24/32px` — Fluent 2 `title3`).
  final TextStyle? title3;

  /// The style for subtitles (`20/28px` — Fluent 2 `subtitle1`).
  final TextStyle? subtitle;

  /// The style for compact subtitles (`16/22px` Semibold — Fluent 2 `subtitle2`).
  final TextStyle? subtitle2;

  /// The style for emphasized body text (`18/24px` WinUI 3; `16/22px` Fluent 2 `body2`).
  final TextStyle? bodyLarge;

  /// The style for bold body text (`14/20px` Semibold — Fluent 2 `body1Strong`).
  final TextStyle? bodyStrong;

  /// The default text style for body content (`14/20px` Regular — Fluent 2 `body1`).
  final TextStyle? body;

  /// The style for small, secondary text (`12/16px` — Fluent 2 `caption1`).
  final TextStyle? caption;

  /// The style for micro captions and badges (`10/14px` — Fluent 2 `caption2`).
  final TextStyle? caption2;

  /// Creates a new [Typography] instance with the given text styles.
  const Typography.raw({
    this.display,
    this.hero,
    this.titleLarge,
    this.title1,
    this.title,
    this.title3,
    this.subtitle,
    this.subtitle2,
    this.bodyLarge,
    this.bodyStrong,
    this.body,
    this.caption,
    this.caption2,
  });

  /// Creates a typography with the default WinUI 3 values.
  ///
  /// The text color is determined by [brightness] or [color]:
  ///
  /// * If [color] is provided, it's used directly
  /// * If [brightness] is light, a near-black color is used
  /// * If [brightness] is dark, white is used
  ///
  /// The sizes and line heights follow the Windows 11 type ramp as defined in
  /// the [Microsoft Design documentation](https://learn.microsoft.com/en-us/windows/apps/design/signature-experiences/typography#type-ramp).
  factory Typography.fromBrightness({Brightness? brightness, Color? color}) {
    assert(
      brightness != null || color != null,
      'Either brightness or color must be provided',
    );
    color ??= brightness == Brightness.light
        ? const Color(0xE4000000)
        : Colors.white;
    return Typography.raw(
      display: TextStyle(
        fontSize: 68,
        height: 92 / 68,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      hero: TextStyle(
        fontSize: 52,
        height: 64 / 52,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontSize: 40,
        height: 52 / 40,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title1: TextStyle(
        fontSize: 32,
        height: 40 / 32,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title: TextStyle(
        fontSize: 28,
        height: 36 / 28,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title3: TextStyle(
        fontSize: 24,
        height: 32 / 24,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      subtitle: TextStyle(
        fontSize: 20,
        height: 28 / 20,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      subtitle2: TextStyle(
        fontSize: 16,
        height: 22 / 16,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        fontSize: 18,
        height: 24 / 18,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      bodyStrong: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      body: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      caption: TextStyle(
        fontSize: 12,
        height: 16 / 12,
        color: color,
        fontWeight: FontWeight.w300,
      ),
      caption2: TextStyle(
        fontSize: 10,
        height: 14 / 10,
        color: color,
        fontWeight: FontWeight.w400,
      ),
    );
  }

    /// Creates a typography with the WinUI 3 (Windows 11) type ramp values.
  factory Typography.winUI3({Brightness? brightness, Color? color}) {
    return Typography.fromBrightness(brightness: brightness, color: color);
  }

  /// Creates a typography with the Fluent 2 (Web / v9) type ramp values
  /// (`body2` = `16/22px`, `caption1` = `12/16px` Regular `w400`).
  factory Typography.fluent2({Brightness? brightness, Color? color}) {
    assert(
      brightness != null || color != null,
      'Either brightness or color must be provided',
    );
    color ??= brightness == Brightness.light
        ? const Color(0xFF242424)
        : Colors.white;
    return Typography.raw(
      display: TextStyle(
        fontSize: 68,
        height: 92 / 68,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      hero: TextStyle(
        fontSize: 52,
        height: 64 / 52,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontSize: 40,
        height: 52 / 40,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title1: TextStyle(
        fontSize: 32,
        height: 40 / 32,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title: TextStyle(
        fontSize: 28,
        height: 36 / 28,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title3: TextStyle(
        fontSize: 24,
        height: 32 / 24,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      subtitle: TextStyle(
        fontSize: 20,
        height: 28 / 20,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      subtitle2: TextStyle(
        fontSize: 16,
        height: 22 / 16,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 22 / 16,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      bodyStrong: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      body: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      caption: TextStyle(
        fontSize: 12,
        height: 16 / 12,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      caption2: TextStyle(
        fontSize: 10,
        height: 14 / 10,
        color: color,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  /// Creates a typography with the Fluent 1 (Fabric / v8) classic type ramp
  /// (`display` = `42/52px`, `titleLarge` = `28/36px`, `title` = `20/28px`,
  /// `subtitle` = `16/22px`, `body` = `14/20px`, `caption` = `12/16px`).
  factory Typography.fluent1({Brightness? brightness, Color? color}) {
    assert(
      brightness != null || color != null,
      'Either brightness or color must be provided',
    );
    color ??= brightness == Brightness.light
        ? const Color(0xFF323130)
        : const Color(0xFFF3F2F1);
    return Typography.raw(
      display: TextStyle(
        fontSize: 42,
        height: 52 / 42,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      hero: TextStyle(
        fontSize: 32,
        height: 40 / 32,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontSize: 28,
        height: 36 / 28,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title1: TextStyle(
        fontSize: 24,
        height: 32 / 24,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title: TextStyle(
        fontSize: 20,
        height: 28 / 20,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      title3: TextStyle(
        fontSize: 18,
        height: 24 / 18,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      subtitle: TextStyle(
        fontSize: 16,
        height: 22 / 16,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      subtitle2: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 22 / 16,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      bodyStrong: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w600,
      ),
      body: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      caption: TextStyle(
        fontSize: 12,
        height: 16 / 12,
        color: color,
        fontWeight: FontWeight.w400,
      ),
      caption2: TextStyle(
        fontSize: 10,
        height: 14 / 10,
        color: color,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  /// Linearly interpolates between two [Typography] objects.
  ///
  /// {@template fluent_ui.lerp.t}
  /// The [t] argument represents position on the timeline, with 0.0 meaning
  /// that the interpolation has not started, returning [a], and 1.0 meaning
  /// that the interpolation has finished, returning [b].
  /// {@endtemplate}
  static Typography lerp(Typography? a, Typography? b, double t) {
    return Typography.raw(
      display: TextStyle.lerp(a?.display, b?.display, t),
      titleLarge: TextStyle.lerp(a?.titleLarge, b?.titleLarge, t),
      title: TextStyle.lerp(a?.title, b?.title, t),
      subtitle: TextStyle.lerp(a?.subtitle, b?.subtitle, t),
      bodyLarge: TextStyle.lerp(a?.bodyLarge, b?.bodyLarge, t),
      bodyStrong: TextStyle.lerp(a?.bodyStrong, b?.bodyStrong, t),
      body: TextStyle.lerp(a?.body, b?.body, t),
      caption: TextStyle.lerp(a?.caption, b?.caption, t),
    );
  }

  /// Copy this with a new [typography]
  Typography merge(Typography? typography) {
    if (typography == null) return this;
    return Typography.raw(
      display: typography.display ?? display,
      titleLarge: typography.titleLarge ?? titleLarge,
      title: typography.title ?? title,
      subtitle: typography.subtitle ?? subtitle,
      bodyLarge: typography.bodyLarge ?? bodyLarge,
      bodyStrong: typography.bodyStrong ?? bodyStrong,
      body: typography.body ?? body,
      caption: typography.caption ?? caption,
    );
  }

  /// Returns a new [Typography] with transformations applied to all text styles.
  ///
  /// This method is useful for applying uniform changes like font family
  /// or text decorations across all typography styles.
  Typography apply({
    String? fontFamily,
    double fontSizeFactor = 1.0,
    double fontSizeDelta = 0.0,
    Color? displayColor,
    TextDecoration? decoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
  }) {
    return Typography.raw(
      display: display?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      titleLarge: titleLarge?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      title: title?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      subtitle: subtitle?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      bodyLarge: bodyLarge?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      bodyStrong: bodyStrong?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      body: body?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      caption: caption?.apply(
        color: displayColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontFamily: fontFamily,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<TextStyle>('display', display))
      ..add(DiagnosticsProperty<TextStyle>('titleLarge', titleLarge))
      ..add(DiagnosticsProperty<TextStyle>('title', title))
      ..add(DiagnosticsProperty<TextStyle>('subtitle', subtitle))
      ..add(DiagnosticsProperty<TextStyle>('bodyLarge', bodyLarge))
      ..add(DiagnosticsProperty<TextStyle>('bodyStrong', bodyStrong))
      ..add(DiagnosticsProperty<TextStyle>('body', body))
      ..add(DiagnosticsProperty<TextStyle>('caption', caption));
  }
}
