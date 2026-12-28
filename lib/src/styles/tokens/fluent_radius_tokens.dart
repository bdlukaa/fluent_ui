import 'dart:ui' show lerpDouble;
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
/// Unified corner radius & border stroke width scale across WinUI 3,
/// Fluent 2, and Fluent 1.
@immutable
class FluentRadiusTokens with Diagnosticable {
/// Creates a complete set of semantic corner radius tokens (in logical pixels).
const FluentRadiusTokens({
required this.none,
required this.small,
required this.medium,
required this.large,
required this.xLarge,
required this.xxLarge,
required this.xxxLarge,
required this.xxxxLarge,
required this.xxxxxLarge,
required this.xxxxxxLarge,
required this.circular,
required this.control,
required this.overlay,
});
/// WinUI 3 corner radius scale (ControlCornerRadius = 4, OverlayCornerRadius = 8).
static const FluentRadiusTokens winUI = FluentRadiusTokens(
none: 0.0,
small: 2.0,
medium: 4.0,
large: 6.0,
xLarge: 8.0,
xxLarge: 12.0,
xxxLarge: 16.0,
xxxxLarge: 24.0,
xxxxxLarge: 32.0,
xxxxxxLarge: 40.0,
circular: 10000.0,
control: 4.0,
overlay: 8.0,
);
/// Fluent 2 (Web / v9) corner radius scale (borderRadiusNone -> Circular).
static const FluentRadiusTokens fluentTwo = FluentRadiusTokens(
none: 0.0,
small: 2.0,
medium: 4.0,
large: 6.0,
xLarge: 8.0,
xxLarge: 12.0,
xxxLarge: 16.0,
xxxxLarge: 24.0,
xxxxxLarge: 32.0,
xxxxxxLarge: 40.0,
circular: 10000.0,
control: 4.0,
overlay: 8.0,
);
/// Fluent 1 (Fabric / v8) crisp corner radius scale (roundedCorner2/4/6).
static const FluentRadiusTokens fluentOne = FluentRadiusTokens(
none: 0.0,
small: 2.0,
medium: 2.0,
large: 4.0,
xLarge: 6.0,
xxLarge: 6.0,
xxxLarge: 6.0,
xxxxLarge: 6.0,
xxxxxLarge: 6.0,
xxxxxxLarge: 6.0,
circular: 10000.0,
control: 2.0,
overlay: 4.0,
);
// ── Standard Stroke Widths (from Fluent 2 strokeWidths.ts & WinUI 3) ──────
/// 1px — Standard resting hairline border (strokeWidthThin).
static const double strokeWidthThin = 1.0;
/// 2px — Focused bottom accent bar / active indicator (strokeWidthThick).
static const double strokeWidthThick = 2.0;
/// 3px — Emphasized border (strokeWidthThicker).
static const double strokeWidthThicker = 3.0;
/// 4px — Heavy indicator border (strokeWidthThickest).
static const double strokeWidthThickest = 4.0;
/// 0px — Sharp corners (borderRadiusNone).
final double none;
/// 2px — Subtle rounding (borderRadiusSmall / roundedCorner2).
final double small;
/// 4px — Standard interactive controls (borderRadiusMedium / ControlCornerRadius).
final double medium;
/// 6px — Medium containers (borderRadiusLarge / roundedCorner6).
final double large;
/// 8px — Cards, flyouts, dialogs (borderRadiusXLarge / OverlayCornerRadius).
final double xLarge;
/// 12px — Large modals (borderRadius2XLarge).
final double xxLarge;
/// 16px — Expressive containers (borderRadius3XLarge).
final double xxxLarge;
/// 24px — Hero sheets (borderRadius4XLarge).
final double xxxxLarge;
/// 32px — Extra-large surfaces (borderRadius5XLarge).
final double xxxxxLarge;
/// 40px — Maximum rounded containers (borderRadius6XLarge).
final double xxxxxxLarge;
/// 10000px — Full pill / circular rounding (borderRadiusCircular).
final double circular;
/// Default radius applied to interactive form controls (Button, TextBox).
final double control;
/// Default radius applied to elevated surfaces (Card, Flyout, Dialog).
final double overlay;
/// Convenience [BorderRadius] for [control].
BorderRadius get controlBorderRadius => BorderRadius.circular(control);
/// Convenience [BorderRadius] for [overlay].
BorderRadius get overlayBorderRadius => BorderRadius.circular(overlay);
/// Returns a copy with the specified radius values replaced.
FluentRadiusTokens copyWith({
double? none,
double? small,
double? medium,
double? large,
double? xLarge,
double? xxLarge,
double? xxxLarge,
double? xxxxLarge,
double? xxxxxLarge,
double? xxxxxxLarge,
double? circular,
double? control,
double? overlay,
}) {
return FluentRadiusTokens(
none: none ?? this.none,
small: small ?? this.small,
medium: medium ?? this.medium,
large: large ?? this.large,
xLarge: xLarge ?? this.xLarge,
xxLarge: xxLarge ?? this.xxLarge,
xxxLarge: xxxLarge ?? this.xxxLarge,
xxxxLarge: xxxxLarge ?? this.xxxxLarge,
xxxxxLarge: xxxxxLarge ?? this.xxxxxLarge,
xxxxxxLarge: xxxxxxLarge ?? this.xxxxxxLarge,
circular: circular ?? this.circular,
control: control ?? this.control,
overlay: overlay ?? this.overlay,
);
}
/// Linearly interpolates between two [FluentRadiusTokens] instances.
static FluentRadiusTokens lerp(
FluentRadiusTokens a,
FluentRadiusTokens b,
double t,
) {
if (identical(a, b)) return a;
if (t == 0.0) return a;
if (t == 1.0) return b;
return FluentRadiusTokens(
none: lerpDouble(a.none, b.none, t)!,
small: lerpDouble(a.small, b.small, t)!,
medium: lerpDouble(a.medium, b.medium, t)!,
large: lerpDouble(a.large, b.large, t)!,
xLarge: lerpDouble(a.xLarge, b.xLarge, t)!,
xxLarge: lerpDouble(a.xxLarge, b.xxLarge, t)!,
xxxLarge: lerpDouble(a.xxxLarge, b.xxxLarge, t)!,
xxxxLarge: lerpDouble(a.xxxxLarge, b.xxxxLarge, t)!,
xxxxxLarge: lerpDouble(a.xxxxxLarge, b.xxxxxLarge, t)!,
xxxxxxLarge: lerpDouble(a.xxxxxxLarge, b.xxxxxxLarge, t)!,
circular: lerpDouble(a.circular, b.circular, t)!,
control: lerpDouble(a.control, b.control, t)!,
overlay: lerpDouble(a.overlay, b.overlay, t)!,
);
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
super.debugFillProperties(properties);
properties
..add(DoubleProperty('none', none))
..add(DoubleProperty('small', small))
..add(DoubleProperty('medium', medium))
..add(DoubleProperty('large', large))
..add(DoubleProperty('xLarge', xLarge))
..add(DoubleProperty('xxLarge', xxLarge))
..add(DoubleProperty('xxxLarge', xxxLarge))
..add(DoubleProperty('xxxxLarge', xxxxLarge))
..add(DoubleProperty('xxxxxLarge', xxxxxLarge))
..add(DoubleProperty('xxxxxxLarge', xxxxxxLarge))
..add(DoubleProperty('circular', circular))
..add(DoubleProperty('control', control))
..add(DoubleProperty('overlay', overlay));
}
@override
bool operator ==(Object other) {
if (identical(this, other)) return true;
return other is FluentRadiusTokens &&
other.none == none &&
other.small == small &&
other.medium == medium &&
other.large == large &&
other.xLarge == xLarge &&
other.xxLarge == xxLarge &&
other.xxxLarge == xxxLarge &&
other.xxxxLarge == xxxxLarge &&
other.xxxxxLarge == xxxxxLarge &&
other.xxxxxxLarge == xxxxxxLarge &&
other.circular == circular &&
other.control == control &&
other.overlay == overlay;
}
@override
int get hashCode => Object.hash(
none,
small,
medium,
large,
xLarge,
xxLarge,
xxxLarge,
xxxxLarge,
xxxxxLarge,
xxxxxxLarge,
circular,
control,
overlay,
);
}
