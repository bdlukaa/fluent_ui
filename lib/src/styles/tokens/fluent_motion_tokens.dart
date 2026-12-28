import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';

/// Unified animation durations & easing curves across WinUI 3,
/// Fluent 2, and Fluent 1.
@immutable
class FluentMotionTokens with Diagnosticable {
  /// Creates a complete set of semantic motion tokens.
  const FluentMotionTokens({
    required this.ultraFast,
    required this.faster,
    required this.fast,
    required this.normal,
    required this.gentle,
    required this.slow,
    required this.slower,
    required this.ultraSlow,
    required this.accelerateMax,
    required this.accelerateMid,
    required this.accelerateMin,
    required this.decelerateMax,
    required this.decelerateMid,
    required this.decelerateMin,
    required this.easyEaseMax,
    required this.easyEase,
    required this.linear,
  });

  /// WinUI 3 animation timings (`83ms` faster, `167ms` fast, `250ms` normal,
  /// `ControlFastOutSlowIn` = `Cubic(0.0, 0.0, 0.0, 1.0)`).
  static const FluentMotionTokens winUI = FluentMotionTokens(
    ultraFast: Duration(milliseconds: 50),
    faster: Duration(milliseconds: 83),
    fast: Duration(milliseconds: 167),
    normal: Duration(milliseconds: 250),
    gentle: Duration(milliseconds: 250),
    slow: Duration(milliseconds: 300),
    slower: Duration(milliseconds: 400),
    ultraSlow: Duration(milliseconds: 500),
    accelerateMax: Cubic(0.9, 0.1, 1.0, 0.2),
    accelerateMid: Cubic(1.0, 0.0, 1.0, 1.0),
    accelerateMin: Cubic(0.8, 0.0, 0.78, 1.0),
    decelerateMax: Cubic(0.1, 0.9, 0.2, 1.0),
    decelerateMid: Cubic(0.0, 0.0, 0.0, 1.0),
    decelerateMin: Cubic(0.33, 0.0, 0.1, 1.0),
    easyEaseMax: Cubic(0.8, 0.0, 0.2, 1.0),
    easyEase: Cubic(0.0, 0.0, 0.0, 1.0),
    linear: Curves.linear,
  );

  /// Fluent 2 (Web / v9) animation durations & cubic-bezier curves.
  static const FluentMotionTokens fluentTwo = FluentMotionTokens(
    ultraFast: Duration(milliseconds: 50),
    faster: Duration(milliseconds: 100),
    fast: Duration(milliseconds: 150),
    normal: Duration(milliseconds: 200),
    gentle: Duration(milliseconds: 250),
    slow: Duration(milliseconds: 300),
    slower: Duration(milliseconds: 400),
    ultraSlow: Duration(milliseconds: 500),
    accelerateMax: Cubic(0.9, 0.1, 1.0, 0.2),
    accelerateMid: Cubic(1.0, 0.0, 1.0, 1.0),
    accelerateMin: Cubic(0.8, 0.0, 0.78, 1.0),
    decelerateMax: Cubic(0.1, 0.9, 0.2, 1.0),
    decelerateMid: Cubic(0.0, 0.0, 0.0, 1.0),
    decelerateMin: Cubic(0.33, 0.0, 0.1, 1.0),
    easyEaseMax: Cubic(0.8, 0.0, 0.2, 1.0),
    easyEase: Cubic(0.33, 0.0, 0.67, 1.0),
    linear: Curves.linear,
  );

  /// Fluent 1 (Fabric / v8) `AnimationStyles` & `MotionDurations` presets.
  static const FluentMotionTokens fluentOne = FluentMotionTokens(
    ultraFast: Duration(milliseconds: 50),
    faster: Duration(milliseconds: 100),
    fast: Duration(milliseconds: 167),
    normal: Duration(milliseconds: 200),
    gentle: Duration(milliseconds: 267),
    slow: Duration(milliseconds: 300),
    slower: Duration(milliseconds: 367),
    ultraSlow: Duration(milliseconds: 467),
    accelerateMax: Cubic(0.9, 0.1, 1.0, 0.2),
    accelerateMid: Cubic(1.0, 0.0, 1.0, 1.0),
    accelerateMin: Cubic(0.8, 0.0, 0.78, 1.0),
    decelerateMax: Cubic(0.1, 0.9, 0.2, 1.0),
    decelerateMid: Cubic(0.1, 0.9, 0.2, 1.0),
    decelerateMin: Cubic(0.33, 0.0, 0.1, 1.0),
    easyEaseMax: Cubic(0.8, 0.0, 0.2, 1.0),
    easyEase: Cubic(0.1, 0.25, 0.75, 0.9),
    linear: Curves.linear,
  );

  // ── Durations ───────────────────────────────────────────────────────────────
  final Duration ultraFast;
  final Duration faster;
  final Duration fast;
  final Duration normal;
  final Duration gentle;
  final Duration slow;
  final Duration slower;
  final Duration ultraSlow;

  // ── Easing Curves ───────────────────────────────────────────────────────────
  final Curve accelerateMax;
  final Curve accelerateMid;
  final Curve accelerateMin;
  final Curve decelerateMax;
  final Curve decelerateMid;
  final Curve decelerateMin;
  final Curve easyEaseMax;
  final Curve easyEase;
  final Curve linear;

  /// Returns a copy with the specified durations or curves replaced.
  FluentMotionTokens copyWith({
    Duration? ultraFast,
    Duration? faster,
    Duration? fast,
    Duration? normal,
    Duration? gentle,
    Duration? slow,
    Duration? slower,
    Duration? ultraSlow,
    Curve? accelerateMax,
    Curve? accelerateMid,
    Curve? accelerateMin,
    Curve? decelerateMax,
    Curve? decelerateMid,
    Curve? decelerateMin,
    Curve? easyEaseMax,
    Curve? easyEase,
    Curve? linear,
  }) {
    return FluentMotionTokens(
      ultraFast: ultraFast ?? this.ultraFast,
      faster: faster ?? this.faster,
      fast: fast ?? this.fast,
      normal: normal ?? this.normal,
      gentle: gentle ?? this.gentle,
      slow: slow ?? this.slow,
      slower: slower ?? this.slower,
      ultraSlow: ultraSlow ?? this.ultraSlow,
      accelerateMax: accelerateMax ?? this.accelerateMax,
      accelerateMid: accelerateMid ?? this.accelerateMid,
      accelerateMin: accelerateMin ?? this.accelerateMin,
      decelerateMax: decelerateMax ?? this.decelerateMax,
      decelerateMid: decelerateMid ?? this.decelerateMid,
      decelerateMin: decelerateMin ?? this.decelerateMin,
      easyEaseMax: easyEaseMax ?? this.easyEaseMax,
      easyEase: easyEase ?? this.easyEase,
      linear: linear ?? this.linear,
    );
  }

  /// Linearly interpolates between two [FluentMotionTokens] instances.
  static FluentMotionTokens lerp(
    FluentMotionTokens a,
    FluentMotionTokens b,
    double t,
  ) {
    if (identical(a, b)) return a;
    if (t == 0.0) return a;
    if (t == 1.0) return b;
    return FluentMotionTokens(
      ultraFast: _lerpDuration(a.ultraFast, b.ultraFast, t),
      faster: _lerpDuration(a.faster, b.faster, t),
      fast: _lerpDuration(a.fast, b.fast, t),
      normal: _lerpDuration(a.normal, b.normal, t),
      gentle: _lerpDuration(a.gentle, b.gentle, t),
      slow: _lerpDuration(a.slow, b.slow, t),
      slower: _lerpDuration(a.slower, b.slower, t),
      ultraSlow: _lerpDuration(a.ultraSlow, b.ultraSlow, t),
      accelerateMax: t < 0.5 ? a.accelerateMax : b.accelerateMax,
      accelerateMid: t < 0.5 ? a.accelerateMid : b.accelerateMid,
      accelerateMin: t < 0.5 ? a.accelerateMin : b.accelerateMin,
      decelerateMax: t < 0.5 ? a.decelerateMax : b.decelerateMax,
      decelerateMid: t < 0.5 ? a.decelerateMid : b.decelerateMid,
      decelerateMin: t < 0.5 ? a.decelerateMin : b.decelerateMin,
      easyEaseMax: t < 0.5 ? a.easyEaseMax : b.easyEaseMax,
      easyEase: t < 0.5 ? a.easyEase : b.easyEase,
      linear: t < 0.5 ? a.linear : b.linear,
    );
  }

  static Duration _lerpDuration(Duration a, Duration b, double t) {
    return Duration(
      microseconds:
          (a.inMicroseconds + (b.inMicroseconds - a.inMicroseconds) * t).round(),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<Duration>('ultraFast', ultraFast))
      ..add(DiagnosticsProperty<Duration>('faster', faster))
      ..add(DiagnosticsProperty<Duration>('fast', fast))
      ..add(DiagnosticsProperty<Duration>('normal', normal))
      ..add(DiagnosticsProperty<Duration>('gentle', gentle))
      ..add(DiagnosticsProperty<Duration>('slow', slow))
      ..add(DiagnosticsProperty<Duration>('slower', slower))
      ..add(DiagnosticsProperty<Duration>('ultraSlow', ultraSlow))
      ..add(DiagnosticsProperty<Curve>('accelerateMax', accelerateMax))
      ..add(DiagnosticsProperty<Curve>('accelerateMid', accelerateMid))
      ..add(DiagnosticsProperty<Curve>('accelerateMin', accelerateMin))
      ..add(DiagnosticsProperty<Curve>('decelerateMax', decelerateMax))
      ..add(DiagnosticsProperty<Curve>('decelerateMid', decelerateMid))
      ..add(DiagnosticsProperty<Curve>('decelerateMin', decelerateMin))
      ..add(DiagnosticsProperty<Curve>('easyEaseMax', easyEaseMax))
      ..add(DiagnosticsProperty<Curve>('easyEase', easyEase))
      ..add(DiagnosticsProperty<Curve>('linear', linear));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FluentMotionTokens &&
        other.ultraFast == ultraFast &&
        other.faster == faster &&
        other.fast == fast &&
        other.normal == normal &&
        other.gentle == gentle &&
        other.slow == slow &&
        other.slower == slower &&
        other.ultraSlow == ultraSlow &&
        other.accelerateMax == accelerateMax &&
        other.accelerateMid == accelerateMid &&
        other.accelerateMin == accelerateMin &&
        other.decelerateMax == decelerateMax &&
        other.decelerateMid == decelerateMid &&
        other.decelerateMin == decelerateMin &&
        other.easyEaseMax == easyEaseMax &&
        other.easyEase == easyEase &&
        other.linear == linear;
  }

  @override
  int get hashCode => Object.hash(
        ultraFast,
        faster,
        fast,
        normal,
        gentle,
        slow,
        slower,
        ultraSlow,
        accelerateMax,
        accelerateMid,
        accelerateMin,
        decelerateMax,
        decelerateMid,
        decelerateMin,
        easyEaseMax,
        easyEase,
        linear,
      );
}
