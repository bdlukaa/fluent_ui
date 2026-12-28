import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';

/// Unified Mica, Acrylic, and translucent backdrop tokens across WinUI 3,
/// Fluent 2, and Fluent 1.
@immutable
class FluentBackdropTokens with Diagnosticable {
  /// Creates a complete set of semantic backdrop blur and opacity tokens.
  const FluentBackdropTokens({
    required this.micaBlurSigma,
    required this.micaTintOpacity,
    required this.micaLuminosityOpacity,
    required this.acrylicBlurSigma,
    required this.acrylicTintOpacity,
    required this.acrylicLuminosityOpacity,
    required this.acrylicBaseTintOpacity,
    required this.acrylicBaseLuminosityOpacity,
    required this.accentAcrylicTintOpacity,
    required this.accentAcrylicLuminosityOpacity,
    required this.thinAcrylicBlurSigma,
    required this.thinAcrylicTintOpacity,
    required this.noiseOpacity,
  });

  /// WinUI 3 Light mode Mica & Acrylic backdrop parameters
  /// (from `AcrylicBrush_themeresources.xaml` `[ResourceDictionary x:Key="Light"]`).
  static const FluentBackdropTokens winUI3Light = FluentBackdropTokens(
    micaBlurSigma: 40.0,
    micaTintOpacity: 0.50,
    micaLuminosityOpacity: 1.0,
    acrylicBlurSigma: 30.0,
    acrylicTintOpacity: 0.0,
    acrylicLuminosityOpacity: 0.85,
    acrylicBaseTintOpacity: 0.0,
    acrylicBaseLuminosityOpacity: 0.90,
    accentAcrylicTintOpacity: 0.80,
    accentAcrylicLuminosityOpacity: 0.90,
    thinAcrylicBlurSigma: 15.0,
    thinAcrylicTintOpacity: 0.50,
    noiseOpacity: 0.02,
  );

  /// WinUI 3 Dark mode Mica & Acrylic backdrop parameters
  /// (from `AcrylicBrush_themeresources.xaml` `[ResourceDictionary x:Key="Default"]`).
  static const FluentBackdropTokens winUI3Dark = FluentBackdropTokens(
    micaBlurSigma: 40.0,
    micaTintOpacity: 0.80,
    micaLuminosityOpacity: 1.0,
    acrylicBlurSigma: 30.0,
    acrylicTintOpacity: 0.15,
    acrylicLuminosityOpacity: 0.96,
    acrylicBaseTintOpacity: 0.50,
    acrylicBaseLuminosityOpacity: 0.96,
    accentAcrylicTintOpacity: 0.80,
    accentAcrylicLuminosityOpacity: 0.80,
    thinAcrylicBlurSigma: 15.0,
    thinAcrylicTintOpacity: 0.45,
    noiseOpacity: 0.02,
  );

  /// Fluent 2 (Web / v9) Light mode translucent surface & popover blur tokens.
  static const FluentBackdropTokens fluentTwoLight = FluentBackdropTokens(
    micaBlurSigma: 0.0,
    micaTintOpacity: 1.0,
    micaLuminosityOpacity: 1.0,
    acrylicBlurSigma: 20.0,
    acrylicTintOpacity: 0.50,
    acrylicLuminosityOpacity: 0.80,
    acrylicBaseTintOpacity: 0.50,
    acrylicBaseLuminosityOpacity: 0.80,
    accentAcrylicTintOpacity: 0.80,
    accentAcrylicLuminosityOpacity: 0.90,
    thinAcrylicBlurSigma: 12.0,
    thinAcrylicTintOpacity: 0.50,
    noiseOpacity: 0.0,
  );

  /// Fluent 2 (Web / v9) Dark mode translucent surface & popover blur tokens.
  static const FluentBackdropTokens fluentTwoDark = FluentBackdropTokens(
    micaBlurSigma: 0.0,
    micaTintOpacity: 1.0,
    micaLuminosityOpacity: 1.0,
    acrylicBlurSigma: 20.0,
    acrylicTintOpacity: 0.50,
    acrylicLuminosityOpacity: 0.70,
    acrylicBaseTintOpacity: 0.50,
    acrylicBaseLuminosityOpacity: 0.70,
    accentAcrylicTintOpacity: 0.80,
    accentAcrylicLuminosityOpacity: 0.80,
    thinAcrylicBlurSigma: 12.0,
    thinAcrylicTintOpacity: 0.50,
    noiseOpacity: 0.0,
  );

  /// Fluent 1 (Fabric / v8) Light mode translucent overlay tokens (`whiteTranslucent40`).
  static const FluentBackdropTokens fluentOneLight = FluentBackdropTokens(
    micaBlurSigma: 0.0,
    micaTintOpacity: 1.0,
    micaLuminosityOpacity: 1.0,
    acrylicBlurSigma: 0.0,
    acrylicTintOpacity: 0.40,
    acrylicLuminosityOpacity: 1.0,
    acrylicBaseTintOpacity: 0.40,
    acrylicBaseLuminosityOpacity: 1.0,
    accentAcrylicTintOpacity: 0.80,
    accentAcrylicLuminosityOpacity: 1.0,
    thinAcrylicBlurSigma: 0.0,
    thinAcrylicTintOpacity: 0.40,
    noiseOpacity: 0.0,
  );

  /// Fluent 1 (Fabric / v8) Dark mode translucent overlay tokens (`blackTranslucent40`).
  static const FluentBackdropTokens fluentOneDark = FluentBackdropTokens(
    micaBlurSigma: 0.0,
    micaTintOpacity: 1.0,
    micaLuminosityOpacity: 1.0,
    acrylicBlurSigma: 0.0,
    acrylicTintOpacity: 0.40,
    acrylicLuminosityOpacity: 1.0,
    acrylicBaseTintOpacity: 0.40,
    acrylicBaseLuminosityOpacity: 1.0,
    accentAcrylicTintOpacity: 0.80,
    accentAcrylicLuminosityOpacity: 1.0,
    thinAcrylicBlurSigma: 0.0,
    thinAcrylicTintOpacity: 0.40,
    noiseOpacity: 0.0,
  );

  /// Gaussian blur sigma for base window Mica materials (`40.0` on Windows 11).
  final double micaBlurSigma;

  /// Tint layer opacity for Mica surfaces.
  final double micaTintOpacity;

  /// Luminosity blend opacity for Mica surfaces.
  final double micaLuminosityOpacity;

  /// Gaussian blur sigma for Desktop / transient Acrylic surfaces (`30.0` in WinUI 3).
  final double acrylicBlurSigma;

  /// Tint layer opacity for default transient Acrylic surfaces (`AcrylicBackgroundFillColorDefaultBrush`).
  final double acrylicTintOpacity;

  /// Luminosity blend opacity for default transient Acrylic surfaces.
  final double acrylicLuminosityOpacity;

  /// Tint layer opacity for base Acrylic surfaces (`AcrylicBackgroundFillColorBaseBrush`).
  final double acrylicBaseTintOpacity;

  /// Luminosity blend opacity for base Acrylic surfaces.
  final double acrylicBaseLuminosityOpacity;

  /// Tint layer opacity for accent-tinted Acrylic surfaces (`AccentAcrylicBackgroundFillColorDefaultBrush`).
  final double accentAcrylicTintOpacity;

  /// Luminosity blend opacity for accent-tinted Acrylic surfaces.
  final double accentAcrylicLuminosityOpacity;

  /// Gaussian blur sigma for lightweight thin-acrylic card surfaces.
  final double thinAcrylicBlurSigma;

  /// Tint layer opacity for lightweight thin-acrylic card surfaces.
  final double thinAcrylicTintOpacity;

  /// Subtle procedural noise grain opacity layered over WinUI 3 Acrylic (`0.02`).
  final double noiseOpacity;

  /// Returns a copy with the specified backdrop parameters replaced.
  FluentBackdropTokens copyWith({
    double? micaBlurSigma,
    double? micaTintOpacity,
    double? micaLuminosityOpacity,
    double? acrylicBlurSigma,
    double? acrylicTintOpacity,
    double? acrylicLuminosityOpacity,
    double? acrylicBaseTintOpacity,
    double? acrylicBaseLuminosityOpacity,
    double? accentAcrylicTintOpacity,
    double? accentAcrylicLuminosityOpacity,
    double? thinAcrylicBlurSigma,
    double? thinAcrylicTintOpacity,
    double? noiseOpacity,
  }) {
    return FluentBackdropTokens(
      micaBlurSigma: micaBlurSigma ?? this.micaBlurSigma,
      micaTintOpacity: micaTintOpacity ?? this.micaTintOpacity,
      micaLuminosityOpacity:
          micaLuminosityOpacity ?? this.micaLuminosityOpacity,
      acrylicBlurSigma: acrylicBlurSigma ?? this.acrylicBlurSigma,
      acrylicTintOpacity: acrylicTintOpacity ?? this.acrylicTintOpacity,
      acrylicLuminosityOpacity:
          acrylicLuminosityOpacity ?? this.acrylicLuminosityOpacity,
      acrylicBaseTintOpacity:
          acrylicBaseTintOpacity ?? this.acrylicBaseTintOpacity,
      acrylicBaseLuminosityOpacity:
          acrylicBaseLuminosityOpacity ?? this.acrylicBaseLuminosityOpacity,
      accentAcrylicTintOpacity:
          accentAcrylicTintOpacity ?? this.accentAcrylicTintOpacity,
      accentAcrylicLuminosityOpacity:
          accentAcrylicLuminosityOpacity ?? this.accentAcrylicLuminosityOpacity,
      thinAcrylicBlurSigma: thinAcrylicBlurSigma ?? this.thinAcrylicBlurSigma,
      thinAcrylicTintOpacity:
          thinAcrylicTintOpacity ?? this.thinAcrylicTintOpacity,
      noiseOpacity: noiseOpacity ?? this.noiseOpacity,
    );
  }

  /// Linearly interpolates between two [FluentBackdropTokens] instances.
  static FluentBackdropTokens lerp(
    FluentBackdropTokens a,
    FluentBackdropTokens b,
    double t,
  ) {
    if (identical(a, b)) return a;
    if (t == 0.0) return a;
    if (t == 1.0) return b;
    return FluentBackdropTokens(
      micaBlurSigma: lerpDouble(a.micaBlurSigma, b.micaBlurSigma, t)!,
      micaTintOpacity: lerpDouble(a.micaTintOpacity, b.micaTintOpacity, t)!,
      micaLuminosityOpacity: lerpDouble(
        a.micaLuminosityOpacity,
        b.micaLuminosityOpacity,
        t,
      )!,
      acrylicBlurSigma: lerpDouble(a.acrylicBlurSigma, b.acrylicBlurSigma, t)!,
      acrylicTintOpacity: lerpDouble(
        a.acrylicTintOpacity,
        b.acrylicTintOpacity,
        t,
      )!,
      acrylicLuminosityOpacity: lerpDouble(
        a.acrylicLuminosityOpacity,
        b.acrylicLuminosityOpacity,
        t,
      )!,
      acrylicBaseTintOpacity: lerpDouble(
        a.acrylicBaseTintOpacity,
        b.acrylicBaseTintOpacity,
        t,
      )!,
      acrylicBaseLuminosityOpacity: lerpDouble(
        a.acrylicBaseLuminosityOpacity,
        b.acrylicBaseLuminosityOpacity,
        t,
      )!,
      accentAcrylicTintOpacity: lerpDouble(
        a.accentAcrylicTintOpacity,
        b.accentAcrylicTintOpacity,
        t,
      )!,
      accentAcrylicLuminosityOpacity: lerpDouble(
        a.accentAcrylicLuminosityOpacity,
        b.accentAcrylicLuminosityOpacity,
        t,
      )!,
      thinAcrylicBlurSigma: lerpDouble(
        a.thinAcrylicBlurSigma,
        b.thinAcrylicBlurSigma,
        t,
      )!,
      thinAcrylicTintOpacity: lerpDouble(
        a.thinAcrylicTintOpacity,
        b.thinAcrylicTintOpacity,
        t,
      )!,
      noiseOpacity: lerpDouble(a.noiseOpacity, b.noiseOpacity, t)!,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DoubleProperty('micaBlurSigma', micaBlurSigma))
      ..add(DoubleProperty('micaTintOpacity', micaTintOpacity))
      ..add(DoubleProperty('micaLuminosityOpacity', micaLuminosityOpacity))
      ..add(DoubleProperty('acrylicBlurSigma', acrylicBlurSigma))
      ..add(DoubleProperty('acrylicTintOpacity', acrylicTintOpacity))
      ..add(
        DoubleProperty('acrylicLuminosityOpacity', acrylicLuminosityOpacity),
      )
      ..add(DoubleProperty('acrylicBaseTintOpacity', acrylicBaseTintOpacity))
      ..add(
        DoubleProperty(
          'acrylicBaseLuminosityOpacity',
          acrylicBaseLuminosityOpacity,
        ),
      )
      ..add(
        DoubleProperty('accentAcrylicTintOpacity', accentAcrylicTintOpacity),
      )
      ..add(
        DoubleProperty(
          'accentAcrylicLuminosityOpacity',
          accentAcrylicLuminosityOpacity,
        ),
      )
      ..add(DoubleProperty('thinAcrylicBlurSigma', thinAcrylicBlurSigma))
      ..add(DoubleProperty('thinAcrylicTintOpacity', thinAcrylicTintOpacity))
      ..add(DoubleProperty('noiseOpacity', noiseOpacity));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FluentBackdropTokens &&
        other.micaBlurSigma == micaBlurSigma &&
        other.micaTintOpacity == micaTintOpacity &&
        other.micaLuminosityOpacity == micaLuminosityOpacity &&
        other.acrylicBlurSigma == acrylicBlurSigma &&
        other.acrylicTintOpacity == acrylicTintOpacity &&
        other.acrylicLuminosityOpacity == acrylicLuminosityOpacity &&
        other.acrylicBaseTintOpacity == acrylicBaseTintOpacity &&
        other.acrylicBaseLuminosityOpacity == acrylicBaseLuminosityOpacity &&
        other.accentAcrylicTintOpacity == accentAcrylicTintOpacity &&
        other.accentAcrylicLuminosityOpacity ==
            accentAcrylicLuminosityOpacity &&
        other.thinAcrylicBlurSigma == thinAcrylicBlurSigma &&
        other.thinAcrylicTintOpacity == thinAcrylicTintOpacity &&
        other.noiseOpacity == noiseOpacity;
  }

  @override
  int get hashCode => Object.hash(
    micaBlurSigma,
    micaTintOpacity,
    micaLuminosityOpacity,
    acrylicBlurSigma,
    acrylicTintOpacity,
    acrylicLuminosityOpacity,
    acrylicBaseTintOpacity,
    acrylicBaseLuminosityOpacity,
    accentAcrylicTintOpacity,
    accentAcrylicLuminosityOpacity,
    thinAcrylicBlurSigma,
    thinAcrylicTintOpacity,
    noiseOpacity,
  );
}
