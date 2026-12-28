import 'dart:ui' show lerpDouble;
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Unified layout spacing & control padding scale across WinUI 3,
/// Fluent 2, and Fluent 1.
@immutable
class FluentSpacingTokens with Diagnosticable {
  /// Creates a complete set of semantic spacing tokens (in logical pixels).
  const FluentSpacingTokens({
    required this.none,
    required this.xxs,
    required this.xs,
    required this.sNudge,
    required this.s,
    required this.mNudge,
    required this.m,
    required this.l,
    required this.xl,
    required this.xxl,
    required this.xxxl,
    required this.textControlPadding,
  });

  /// WinUI 3 4px/8px layout grid & TextControlThemePadding (10, 5, 6, 6).
  static const FluentSpacingTokens winUI = FluentSpacingTokens(
    none: 0.0,
    xxs: 2.0,
    xs: 4.0,
    sNudge: 6.0,
    s: 8.0,
    mNudge: 10.0,
    m: 12.0,
    l: 16.0,
    xl: 20.0,
    xxl: 24.0,
    xxxl: 32.0,
    textControlPadding: EdgeInsets.fromLTRB(10.0, 5.0, 6.0, 6.0),
  );

  /// Fluent 2 (Web / v9) spacing ramp (none -> xxxl).
  static const FluentSpacingTokens fluentTwo = FluentSpacingTokens(
    none: 0.0,
    xxs: 2.0,
    xs: 4.0,
    sNudge: 6.0,
    s: 8.0,
    mNudge: 10.0,
    m: 12.0,
    l: 16.0,
    xl: 20.0,
    xxl: 24.0,
    xxxl: 32.0,
    textControlPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
  );

  /// Fluent 1 (Fabric / v8) spacing ramp (s2, s1, m, l1, l2).
  static const FluentSpacingTokens fluentOne = FluentSpacingTokens(
    none: 0.0,
    xxs: 2.0,
    xs: 4.0,
    sNudge: 6.0,
    s: 8.0,
    mNudge: 10.0,
    m: 12.0,
    l: 16.0,
    xl: 20.0,
    xxl: 24.0,
    xxxl: 32.0,
    textControlPadding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
  );

  /// 0px — Zero spacing (none).
  final double none;

  /// 2px — Micro spacing (xxs).
  final double xxs;

  /// 4px — Extra-small spacing (xs / Fluent 1 s2).
  final double xs;

  /// 6px — Small nudge spacing (sNudge).
  final double sNudge;

  /// 8px — Small spacing (s / Fluent 1 s1).
  final double s;

  /// 10px — Medium nudge spacing (mNudge).
  final double mNudge;

  /// 12px — Medium spacing (m).
  final double m;

  /// 16px — Large spacing (l / Fluent 1 m).
  final double l;

  /// 20px — Extra-large spacing (xl / Fluent 1 l1).
  final double xl;

  /// 24px — 2X-large spacing (xxl).
  final double xxl;

  /// 32px — 3X-large spacing (xxxl / Fluent 1 l2).
  final double xxxl;

  /// Default internal padding for text input controls (TextBox, ComboBox).
  final EdgeInsets textControlPadding;
  // ── Fluent 1 Legacy Aliases ─────────────────────────────────────────────────
  /// Fluent 1 s2 (4px).
  double get s2 => xs;

  /// Fluent 1 s1 (8px).
  double get s1 => s;

  /// Fluent 1 m (16px).
  double get mLegacy => l;

  /// Fluent 1 l1 (20px).
  double get l1 => xl;

  /// Fluent 1 l2 (32px).
  double get l2 => xxxl;

  /// Returns a copy with the specified spacing values replaced.
  FluentSpacingTokens copyWith({
    double? none,
    double? xxs,
    double? xs,
    double? sNudge,
    double? s,
    double? mNudge,
    double? m,
    double? l,
    double? xl,
    double? xxl,
    double? xxxl,
    EdgeInsets? textControlPadding,
  }) {
    return FluentSpacingTokens(
      none: none ?? this.none,
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sNudge: sNudge ?? this.sNudge,
      s: s ?? this.s,
      mNudge: mNudge ?? this.mNudge,
      m: m ?? this.m,
      l: l ?? this.l,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      xxxl: xxxl ?? this.xxxl,
      textControlPadding: textControlPadding ?? this.textControlPadding,
    );
  }

  /// Linearly interpolates between two [FluentSpacingTokens] instances.
  static FluentSpacingTokens lerp(
    FluentSpacingTokens a,
    FluentSpacingTokens b,
    double t,
  ) {
    if (identical(a, b)) return a;
    if (t == 0.0) return a;
    if (t == 1.0) return b;
    return FluentSpacingTokens(
      none: lerpDouble(a.none, b.none, t)!,
      xxs: lerpDouble(a.xxs, b.xxs, t)!,
      xs: lerpDouble(a.xs, b.xs, t)!,
      sNudge: lerpDouble(a.sNudge, b.sNudge, t)!,
      s: lerpDouble(a.s, b.s, t)!,
      mNudge: lerpDouble(a.mNudge, b.mNudge, t)!,
      m: lerpDouble(a.m, b.m, t)!,
      l: lerpDouble(a.l, b.l, t)!,
      xl: lerpDouble(a.xl, b.xl, t)!,
      xxl: lerpDouble(a.xxl, b.xxl, t)!,
      xxxl: lerpDouble(a.xxxl, b.xxxl, t)!,
      textControlPadding: EdgeInsets.lerp(
        a.textControlPadding,
        b.textControlPadding,
        t,
      )!,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DoubleProperty('none', none))
      ..add(DoubleProperty('xxs', xxs))
      ..add(DoubleProperty('xs', xs))
      ..add(DoubleProperty('sNudge', sNudge))
      ..add(DoubleProperty('s', s))
      ..add(DoubleProperty('mNudge', mNudge))
      ..add(DoubleProperty('m', m))
      ..add(DoubleProperty('l', l))
      ..add(DoubleProperty('xl', xl))
      ..add(DoubleProperty('xxl', xxl))
      ..add(DoubleProperty('xxxl', xxxl))
      ..add(DiagnosticsProperty('textControlPadding', textControlPadding));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FluentSpacingTokens &&
        other.none == none &&
        other.xxs == xxs &&
        other.xs == xs &&
        other.sNudge == sNudge &&
        other.s == s &&
        other.mNudge == mNudge &&
        other.m == m &&
        other.l == l &&
        other.xl == xl &&
        other.xxl == xxl &&
        other.xxxl == xxxl &&
        other.textControlPadding == textControlPadding;
  }

  @override
  int get hashCode => Object.hash(
    none,
    xxs,
    xs,
    sNudge,
    s,
    mNudge,
    m,
    l,
    xl,
    xxl,
    xxxl,
    textControlPadding,
  );
}
