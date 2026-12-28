// ignore_for_file: unused_element
import 'dart:math' as math;
import 'dart:ui' show Color;

/// Pure-Dart perceptual OKLCH neutral tinting utility.
///
/// Never invoked on default themes (neutralTintAmount <= 0.0). When a user
/// specifies neutralTintAmount > 0.0, this class shifts neutral surfaces and
/// borders toward [tintColor]'s perceptual hue while locking OKLab lightness
/// (L) and alpha (a) so WCAG contrast ratios remain intact.
abstract final class _NeutralRampGenerator {
  /// Maximum OKLCH chroma injected into neutral surfaces at amount == 1.0.
  /// Kept subtle (0.036) so surfaces remain unmistakably neutral while
  /// carrying a refined warm or cool cast (similar to Material 3 Expressive).
  static const double _maxNeutralChroma = 0.036;

  /// Tints a single neutral [base] color toward [tintColor] by [amount] (0.0
  /// to 1.0).
  ///
  /// Preserves [base]'s alpha channel (a) and perceptual lightness (L).
  /// Pure black (L <= 0.001) and pure white (L >= 0.999) stay anchored so
  /// extreme ink/canvas contrast is never muddied.
  static Color tintNeutral(
    Color base, {
    required Color tintColor,
    required double amount,
  }) {
    final clampedAmount = amount.clamp(0.0, 1.0);
    if (clampedAmount <= 0.0) return base;
    final baseLab = _srgbToOklab(base);
    if (baseLab.l <= 0.001 || baseLab.l >= 0.999) return base;
    final tintLab = _srgbToOklab(tintColor);
    final tintChroma = math.sqrt(tintLab.a * tintLab.a + tintLab.b * tintLab.b);
    if (tintChroma <= 1e-5) return base;
    // Attenuate chroma near pure black/white extremes to prevent gamut clipping
    // while keeping mid-tone surfaces richly tinted.
    final lightnessEnvelope = math.sin(baseLab.l * math.pi);
    final targetChroma =
        clampedAmount * _maxNeutralChroma * (0.35 + 0.65 * lightnessEnvelope);
    final hueRadians = math.atan2(tintLab.b, tintLab.a);
    final newA = targetChroma * math.cos(hueRadians);
    final newB = targetChroma * math.sin(hueRadians);
    return _oklabToSrgb(
      _Oklab(l: baseLab.l, a: newA, b: newB),
      alpha: base.a,
    );
  }

  /// Tints an entire list of neutral swatches in a single pass.
  static List<Color> tintRamp(
    List<Color> ramp, {
    required Color tintColor,
    required double amount,
  }) {
    final clampedAmount = amount.clamp(0.0, 1.0);
    if (clampedAmount <= 0.0) return ramp;

    final tintLab = _srgbToOklab(tintColor);
    final tintChroma = math.sqrt(tintLab.a * tintLab.a + tintLab.b * tintLab.b);
    if (tintChroma <= 1e-5) return ramp;

    final hueRadians = math.atan2(tintLab.b, tintLab.a);
    final cosH = math.cos(hueRadians);
    final sinH = math.sin(hueRadians);

    return List<Color>.generate(ramp.length, (i) {
      final base = ramp[i];
      final baseLab = _srgbToOklab(base);
      if (baseLab.l <= 0.001 || baseLab.l >= 0.999) return base;

      final lightnessEnvelope = math.sin(baseLab.l * math.pi);
      final targetChroma =
          clampedAmount * _maxNeutralChroma * (0.35 + 0.65 * lightnessEnvelope);

      return _oklabToSrgb(
        _Oklab(
          l: baseLab.l,
          a: targetChroma * cosH,
          b: targetChroma * sinH,
        ),
        alpha: base.a,
      );
    }, growable: false);
  }


  // ── OKLab <-> sRGB Conversion (Bjorn Ottosson specification) ───────────────
  static _Oklab _srgbToOklab(Color color) {
    final r = _srgbChannelToLinear(color.r);
    final g = _srgbChannelToLinear(color.g);
    final b = _srgbChannelToLinear(color.b);
    final l = 0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b;
    final m = 0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b;
    final s = 0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b;
    final lRoot = _cbrt(l);
    final mRoot = _cbrt(m);
    final sRoot = _cbrt(s);
    return _Oklab(
      l: 0.2104542553 * lRoot + 0.7936177850 * mRoot - 0.0040720468 * sRoot,
      a: 1.9779984951 * lRoot - 2.4285922050 * mRoot + 0.4505937099 * sRoot,
      b: 0.0259040371 * lRoot + 0.7827717662 * mRoot - 0.8086757660 * sRoot,
    );
  }

  static Color _oklabToSrgb(_Oklab lab, {required double alpha}) {
    final lRoot = lab.l + 0.3963377774 * lab.a + 0.2158037573 * lab.b;
    final mRoot = lab.l - 0.1055613458 * lab.a - 0.0638541728 * lab.b;
    final sRoot = lab.l - 0.0894841775 * lab.a - 1.2914855480 * lab.b;
    final l = lRoot * lRoot * lRoot;
    final m = mRoot * mRoot * mRoot;
    final s = sRoot * sRoot * sRoot;
    final linearR = 4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s;
    final linearG = -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s;
    final linearB = -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s;
    return Color.from(
      alpha: alpha.clamp(0.0, 1.0),
      red: _linearChannelToSrgb(linearR),
      green: _linearChannelToSrgb(linearG),
      blue: _linearChannelToSrgb(linearB),
    );
  }

  static double _srgbChannelToLinear(double c) {
    final v = c.clamp(0.0, 1.0);
    if (v <= 0.04045) return v / 12.92;
    return math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  }

  static double _linearChannelToSrgb(double c) {
    final v = c.clamp(0.0, 1.0);
    if (v <= 0.0031308) return 12.92 * v;
    return (1.055 * math.pow(v, 1.0 / 2.4) - 0.055).clamp(0.0, 1.0);
  }

  static double _cbrt(double x) {
    if (x == 0.0) return 0.0;
    return x < 0.0
        ? -math.pow(-x, 1.0 / 3.0).toDouble()
        : math.pow(x, 1.0 / 3.0).toDouble();
  }
}

final class _Oklab {
  const _Oklab({required this.l, required this.a, required this.b});
  final double l;
  final double a;
  final double b;
}
