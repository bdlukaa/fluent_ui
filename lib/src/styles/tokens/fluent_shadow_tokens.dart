import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Unified elevation shadow scale across WinUI 3, Fluent 2, and Fluent 1.
@immutable
class FluentShadowTokens with Diagnosticable {
  /// Creates a complete set of semantic elevation shadow tokens.
  const FluentShadowTokens({
    required this.elevation2,
    required this.elevation4,
    required this.elevation8,
    required this.elevation16,
    required this.elevation28,
    required this.elevation64,
  });

  /// WinUI 3 Light mode ThemeShadow elevation scale.
  static const FluentShadowTokens winUI3Light = FluentShadowTokens(
    elevation2: [
      BoxShadow(color: Color(0x14000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x1F000000), offset: Offset(0, 1), blurRadius: 2),
    ],
    elevation4: [
      BoxShadow(color: Color(0x14000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x24000000), offset: Offset(0, 2), blurRadius: 4),
    ],
    elevation8: [
      BoxShadow(color: Color(0x1A000000), offset: Offset(0, 0), blurRadius: 4),
      BoxShadow(color: Color(0x29000000), offset: Offset(0, 4), blurRadius: 8),
    ],
    elevation16: [
      BoxShadow(color: Color(0x1F000000), offset: Offset(0, 0), blurRadius: 6),
      BoxShadow(color: Color(0x2E000000), offset: Offset(0, 8), blurRadius: 16),
    ],
    elevation28: [
      BoxShadow(color: Color(0x24000000), offset: Offset(0, 0), blurRadius: 8),
      BoxShadow(
        color: Color(0x38000000),
        offset: Offset(0, 16),
        blurRadius: 32,
      ),
    ],
    elevation64: [
      BoxShadow(color: Color(0x29000000), offset: Offset(0, 0), blurRadius: 12),
      BoxShadow(
        color: Color(0x42000000),
        offset: Offset(0, 32),
        blurRadius: 64,
      ),
    ],
  );

  /// WinUI 3 Dark mode ThemeShadow elevation scale.
  static const FluentShadowTokens winUI3Dark = FluentShadowTokens(
    elevation2: [
      BoxShadow(color: Color(0x33000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x47000000), offset: Offset(0, 1), blurRadius: 2),
    ],
    elevation4: [
      BoxShadow(color: Color(0x38000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x52000000), offset: Offset(0, 2), blurRadius: 4),
    ],
    elevation8: [
      BoxShadow(color: Color(0x3D000000), offset: Offset(0, 0), blurRadius: 4),
      BoxShadow(color: Color(0x5C000000), offset: Offset(0, 4), blurRadius: 8),
    ],
    elevation16: [
      BoxShadow(color: Color(0x47000000), offset: Offset(0, 0), blurRadius: 6),
      BoxShadow(color: Color(0x66000000), offset: Offset(0, 8), blurRadius: 16),
    ],
    elevation28: [
      BoxShadow(color: Color(0x52000000), offset: Offset(0, 0), blurRadius: 8),
      BoxShadow(
        color: Color(0x70000000),
        offset: Offset(0, 16),
        blurRadius: 32,
      ),
    ],
    elevation64: [
      BoxShadow(color: Color(0x5C000000), offset: Offset(0, 0), blurRadius: 12),
      BoxShadow(
        color: Color(0x85000000),
        offset: Offset(0, 32),
        blurRadius: 64,
      ),
    ],
  );

  /// Fluent 2 Light mode shadow ramp (shadow2 -> shadow64).
  static const FluentShadowTokens fluentTwoLight = FluentShadowTokens(
    elevation2: [
      BoxShadow(color: Color(0x1F000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x24000000), offset: Offset(0, 1), blurRadius: 2),
    ],
    elevation4: [
      BoxShadow(color: Color(0x1F000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x24000000), offset: Offset(0, 2), blurRadius: 4),
    ],
    elevation8: [
      BoxShadow(color: Color(0x1F000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x24000000), offset: Offset(0, 4), blurRadius: 8),
    ],
    elevation16: [
      BoxShadow(color: Color(0x1F000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x24000000), offset: Offset(0, 8), blurRadius: 16),
    ],
    elevation28: [
      BoxShadow(color: Color(0x33000000), offset: Offset(0, 0), blurRadius: 8),
      BoxShadow(
        color: Color(0x3D000000),
        offset: Offset(0, 14),
        blurRadius: 28,
      ),
    ],
    elevation64: [
      BoxShadow(color: Color(0x33000000), offset: Offset(0, 0), blurRadius: 8),
      BoxShadow(
        color: Color(0x3D000000),
        offset: Offset(0, 32),
        blurRadius: 64,
      ),
    ],
  );

  /// Fluent 2 Dark mode shadow ramp (shadow2 -> shadow64).
  static const FluentShadowTokens fluentTwoDark = FluentShadowTokens(
    elevation2: [
      BoxShadow(color: Color(0x3D000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x47000000), offset: Offset(0, 1), blurRadius: 2),
    ],
    elevation4: [
      BoxShadow(color: Color(0x3D000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x47000000), offset: Offset(0, 2), blurRadius: 4),
    ],
    elevation8: [
      BoxShadow(color: Color(0x3D000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x47000000), offset: Offset(0, 4), blurRadius: 8),
    ],
    elevation16: [
      BoxShadow(color: Color(0x3D000000), offset: Offset(0, 0), blurRadius: 2),
      BoxShadow(color: Color(0x47000000), offset: Offset(0, 8), blurRadius: 16),
    ],
    elevation28: [
      BoxShadow(color: Color(0x66000000), offset: Offset(0, 0), blurRadius: 8),
      BoxShadow(
        color: Color(0x7A000000),
        offset: Offset(0, 14),
        blurRadius: 28,
      ),
    ],
    elevation64: [
      BoxShadow(color: Color(0x66000000), offset: Offset(0, 0), blurRadius: 8),
      BoxShadow(
        color: Color(0x7A000000),
        offset: Offset(0, 32),
        blurRadius: 64,
      ),
    ],
  );

  /// Fluent 1 (Fabric / v8) Depths elevation scale (depth4 -> depth64).
  static const FluentShadowTokens fluentOne = FluentShadowTokens(
    elevation2: [],
    elevation4: [
      BoxShadow(
        color: Color(0x22000000),
        offset: Offset(0, 1.6),
        blurRadius: 3.6,
      ),
      BoxShadow(
        color: Color(0x1C000000),
        offset: Offset(0, 0.3),
        blurRadius: 0.9,
      ),
    ],
    elevation8: [
      BoxShadow(
        color: Color(0x22000000),
        offset: Offset(0, 3.2),
        blurRadius: 7.2,
      ),
      BoxShadow(
        color: Color(0x1C000000),
        offset: Offset(0, 0.6),
        blurRadius: 1.8,
      ),
    ],
    elevation16: [
      BoxShadow(
        color: Color(0x22000000),
        offset: Offset(0, 6.4),
        blurRadius: 14.4,
      ),
      BoxShadow(
        color: Color(0x1C000000),
        offset: Offset(0, 1.2),
        blurRadius: 3.6,
      ),
    ],
    elevation28: [
      BoxShadow(
        color: Color(0x2B000000),
        offset: Offset(0, 12.8),
        blurRadius: 28.8,
      ),
      BoxShadow(
        color: Color(0x24000000),
        offset: Offset(0, 2.4),
        blurRadius: 7.2,
      ),
    ],
    elevation64: [
      BoxShadow(
        color: Color(0x38000000),
        offset: Offset(0, 25.6),
        blurRadius: 57.6,
      ),
      BoxShadow(
        color: Color(0x2E000000),
        offset: Offset(0, 4.8),
        blurRadius: 14.4,
      ),
    ],
  );

    /// Subtle resting surface elevation (`2dp`).
  final List<BoxShadow> elevation2;

  /// Card and subtle container elevation (`4dp`).
  final List<BoxShadow> elevation4;

  /// Elevated card, command bar, and hover elevation (`8dp`).
  final List<BoxShadow> elevation8;

  /// Flyout, menu, and teaching tip elevation (`16dp`).
  final List<BoxShadow> elevation16;

  /// Popover and floating panel elevation (`28dp`).
  final List<BoxShadow> elevation28;

  /// Modal dialog and top-level overlay elevation (`64dp`).
  final List<BoxShadow> elevation64;

  /// Returns a copy with the specified shadow lists replaced.
  FluentShadowTokens copyWith({
    List<BoxShadow>? elevation2,
    List<BoxShadow>? elevation4,
    List<BoxShadow>? elevation8,
    List<BoxShadow>? elevation16,
    List<BoxShadow>? elevation28,
    List<BoxShadow>? elevation64,
  }) {
    return FluentShadowTokens(
      elevation2: elevation2 ?? this.elevation2,
      elevation4: elevation4 ?? this.elevation4,
      elevation8: elevation8 ?? this.elevation8,
      elevation16: elevation16 ?? this.elevation16,
      elevation28: elevation28 ?? this.elevation28,
      elevation64: elevation64 ?? this.elevation64,
    );
  }

  /// Linearly interpolates between two [FluentShadowTokens] instances.
  static FluentShadowTokens lerp(
    FluentShadowTokens a,
    FluentShadowTokens b,
    double t,
  ) {
    if (identical(a, b)) return a;
    if (t == 0.0) return a;
    if (t == 1.0) return b;
    return FluentShadowTokens(
      elevation2:
          BoxShadow.lerpList(a.elevation2, b.elevation2, t) ?? const <BoxShadow>[],
      elevation4:
          BoxShadow.lerpList(a.elevation4, b.elevation4, t) ?? const <BoxShadow>[],
      elevation8:
          BoxShadow.lerpList(a.elevation8, b.elevation8, t) ?? const <BoxShadow>[],
      elevation16:
          BoxShadow.lerpList(a.elevation16, b.elevation16, t) ?? const <BoxShadow>[],
      elevation28:
          BoxShadow.lerpList(a.elevation28, b.elevation28, t) ?? const <BoxShadow>[],
      elevation64:
          BoxShadow.lerpList(a.elevation64, b.elevation64, t) ?? const <BoxShadow>[],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IterableProperty<BoxShadow>('elevation2', elevation2))
      ..add(IterableProperty<BoxShadow>('elevation4', elevation4))
      ..add(IterableProperty<BoxShadow>('elevation8', elevation8))
      ..add(IterableProperty<BoxShadow>('elevation16', elevation16))
      ..add(IterableProperty<BoxShadow>('elevation28', elevation28))
      ..add(IterableProperty<BoxShadow>('elevation64', elevation64));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FluentShadowTokens &&
        listEquals(other.elevation2, elevation2) &&
        listEquals(other.elevation4, elevation4) &&
        listEquals(other.elevation8, elevation8) &&
        listEquals(other.elevation16, elevation16) &&
        listEquals(other.elevation28, elevation28) &&
        listEquals(other.elevation64, elevation64);
  }

  @override
  int get hashCode => Object.hash(
    Object.hashAll(elevation2),
    Object.hashAll(elevation4),
    Object.hashAll(elevation8),
    Object.hashAll(elevation16),
    Object.hashAll(elevation28),
    Object.hashAll(elevation64),
  );
}
