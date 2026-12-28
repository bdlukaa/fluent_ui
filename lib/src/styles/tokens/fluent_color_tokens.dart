import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Unified semantic color token contract shared across WinUI 3, Fluent 2,
/// and Fluent 1 design systems.
@immutable
class FluentColorTokens with Diagnosticable {
  /// Creates a complete set of 92 semantic color tokens.
  const FluentColorTokens({
    // 1. Neutral Backgrounds (19)
    required this.neutralBackground1,
    required this.neutralBackground1Hover,
    required this.neutralBackground1Pressed,
    required this.neutralBackground1Selected,
    required this.neutralBackground2,
    required this.neutralBackground2Hover,
    required this.neutralBackground2Pressed,
    required this.neutralBackground2Selected,
    required this.neutralBackground3,
    required this.neutralBackground3Hover,
    required this.neutralBackground3Pressed,
    required this.neutralBackground3Selected,
    required this.neutralBackground4,
    required this.neutralBackground5,
    required this.neutralBackground6,
    required this.neutralBackgroundDisabled,
    required this.neutralBackgroundInverted,
    required this.stencilBackground1,
    required this.stencilBackground2,
    // 2. Subtle & Control Interaction Fills (10)
    required this.subtleBackground,
    required this.subtleBackgroundHover,
    required this.subtleBackgroundPressed,
    required this.subtleBackgroundSelected,
    required this.subtleBackgroundDisabled,
    required this.controlFillDefault,
    required this.controlFillSecondary,
    required this.controlFillTertiary,
    required this.controlFillInputActive,
    required this.scrollbarOverlay,
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    required this.surfaceCardDefault,
    required this.surfaceCardSecondary,
    required this.surfaceCardTertiary,
    required this.surfaceLayerDefault,
    required this.surfaceLayerAlt,
    required this.smokeBackground,
    // 4. Foregrounds & Text Hierarchy (14)
    required this.neutralForeground1,
    required this.neutralForeground1Hover,
    required this.neutralForeground1Pressed,
    required this.neutralForeground1Selected,
    required this.neutralForeground2,
    required this.neutralForeground2Hover,
    required this.neutralForeground2Pressed,
    required this.neutralForeground2Selected,
    required this.neutralForeground3,
    required this.neutralForeground4,
    required this.neutralForegroundDisabled,
    required this.neutralForegroundInverted,
    required this.neutralForegroundOnBrand,
    required this.neutralForegroundOnBrandSecondary,
    // 5. Brand, Compound Brand & Inverted Brand Slots (21)
    required this.brandBackground,
    required this.brandBackgroundHover,
    required this.brandBackgroundPressed,
    required this.brandBackgroundSelected,
    required this.brandBackgroundDisabled,
    required this.brandBackground2,
    required this.brandBackground2Hover,
    required this.brandBackground2Pressed,
    required this.brandBackgroundInverted,
    required this.brandForegroundInverted,
    required this.brandForeground1,
    required this.brandForeground2,
    required this.brandForegroundLink,
    required this.brandForegroundLinkHover,
    required this.brandForegroundLinkPressed,
    required this.brandStroke1,
    required this.brandStroke2,
    required this.compoundBrandBackground,
    required this.compoundBrandBackgroundHover,
    required this.compoundBrandBackgroundPressed,
    required this.compoundBrandForeground,
    required this.compoundBrandStroke,
    // 6. Strokes, Dividers & Focus Rings (12)
    required this.neutralStroke1,
    required this.neutralStroke1Hover,
    required this.neutralStroke1Pressed,
    required this.neutralStroke1Selected,
    required this.neutralStroke2,
    required this.neutralStroke3,
    required this.neutralStrokeAccessible,
    required this.neutralStrokeDisabled,
    required this.dividerStroke,
    required this.controlElevationBorder,
    required this.focusStrokeOuter,
    required this.focusStrokeInner,
    // 7. Semantic Status Tokens (16)
    required this.statusSuccessBackground1,
    required this.statusSuccessBackground2,
    required this.statusSuccessForeground1,
    required this.statusSuccessBorder1,
    required this.statusWarningBackground1,
    required this.statusWarningBackground2,
    required this.statusWarningForeground1,
    required this.statusWarningBorder1,
    required this.statusDangerBackground1,
    required this.statusDangerBackground2,
    required this.statusDangerForeground1,
    required this.statusDangerBorder1,
    required this.statusInfoBackground1,
    required this.statusInfoBackground2,
    required this.statusInfoForeground1,
    required this.statusInfoBorder1,
    // 8. Expressive Ambient Glows (2)
    required this.ambientGlowPrimary,
    required this.ambientGlowSecondary,
  });
  // ── 1. Neutral Backgrounds (19) ─────────────────────────────────────────────
  final Color neutralBackground1;
  final Color neutralBackground1Hover;
  final Color neutralBackground1Pressed;
  final Color neutralBackground1Selected;
  final Color neutralBackground2;
  final Color neutralBackground2Hover;
  final Color neutralBackground2Pressed;
  final Color neutralBackground2Selected;
  final Color neutralBackground3;
  final Color neutralBackground3Hover;
  final Color neutralBackground3Pressed;
  final Color neutralBackground3Selected;
  final Color neutralBackground4;
  final Color neutralBackground5;
  final Color neutralBackground6;
  final Color neutralBackgroundDisabled;
  final Color neutralBackgroundInverted;
  final Color stencilBackground1;
  final Color stencilBackground2;
  // ── 2. Subtle & Control Interaction Fills (10) ──────────────────────────────
  final Color subtleBackground;
  final Color subtleBackgroundHover;
  final Color subtleBackgroundPressed;
  final Color subtleBackgroundSelected;
  final Color subtleBackgroundDisabled;
  final Color controlFillDefault;
  final Color controlFillSecondary;
  final Color controlFillTertiary;
  final Color controlFillInputActive;
  final Color scrollbarOverlay;
  // ── 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6) ─────────────
  final Color surfaceCardDefault;
  final Color surfaceCardSecondary;
  final Color surfaceCardTertiary;
  final Color surfaceLayerDefault;
  final Color surfaceLayerAlt;
  final Color smokeBackground;
  // ── 4. Foregrounds & Text Hierarchy (14) ────────────────────────────────────
  final Color neutralForeground1;
  final Color neutralForeground1Hover;
  final Color neutralForeground1Pressed;
  final Color neutralForeground1Selected;
  final Color neutralForeground2;
  final Color neutralForeground2Hover;
  final Color neutralForeground2Pressed;
  final Color neutralForeground2Selected;
  final Color neutralForeground3;
  final Color neutralForeground4;
  final Color neutralForegroundDisabled;
  final Color neutralForegroundInverted;
  final Color neutralForegroundOnBrand;
  final Color neutralForegroundOnBrandSecondary;
  // ── 5. Brand, Compound Brand & Inverted Brand Slots (22) ────────────────────
  final Color brandBackground;
  final Color brandBackgroundHover;
  final Color brandBackgroundPressed;
  final Color brandBackgroundSelected;
  final Color brandBackgroundDisabled;
  final Color brandBackground2;
  final Color brandBackground2Hover;
  final Color brandBackground2Pressed;
  final Color brandBackgroundInverted;
  final Color brandForegroundInverted;
  final Color brandForeground1;
  final Color brandForeground2;
  final Color brandForegroundLink;
  final Color brandForegroundLinkHover;
  final Color brandForegroundLinkPressed;
  final Color brandStroke1;
  final Color brandStroke2;
  final Color compoundBrandBackground;
  final Color compoundBrandBackgroundHover;
  final Color compoundBrandBackgroundPressed;
  final Color compoundBrandForeground;
  final Color compoundBrandStroke;
  // ── 6. Strokes, Dividers & Focus Rings (12) ─────────────────────────────────
  final Color neutralStroke1;
  final Color neutralStroke1Hover;
  final Color neutralStroke1Pressed;
  final Color neutralStroke1Selected;
  final Color neutralStroke2;
  final Color neutralStroke3;
  final Color neutralStrokeAccessible;
  final Color neutralStrokeDisabled;
  final Color dividerStroke;
  final Color controlElevationBorder;
  final Color focusStrokeOuter;
  final Color focusStrokeInner;
  // ── 7. Semantic Status Tokens (16) ──────────────────────────────────────────
  final Color statusSuccessBackground1;
  final Color statusSuccessBackground2;
  final Color statusSuccessForeground1;
  final Color statusSuccessBorder1;
  final Color statusWarningBackground1;
  final Color statusWarningBackground2;
  final Color statusWarningForeground1;
  final Color statusWarningBorder1;
  final Color statusDangerBackground1;
  final Color statusDangerBackground2;
  final Color statusDangerForeground1;
  final Color statusDangerBorder1;
  final Color statusInfoBackground1;
  final Color statusInfoBackground2;
  final Color statusInfoForeground1;
  final Color statusInfoBorder1;
  // ── 8. Expressive Ambient Glows (2) ─────────────────────────────────────────
  final Color ambientGlowPrimary;
  final Color ambientGlowSecondary;

  /// Returns a copy of these tokens with the specified fields replaced.
  FluentColorTokens copyWith({
    Color? neutralBackground1,
    Color? neutralBackground1Hover,
    Color? neutralBackground1Pressed,
    Color? neutralBackground1Selected,
    Color? neutralBackground2,
    Color? neutralBackground2Hover,
    Color? neutralBackground2Pressed,
    Color? neutralBackground2Selected,
    Color? neutralBackground3,
    Color? neutralBackground3Hover,
    Color? neutralBackground3Pressed,
    Color? neutralBackground3Selected,
    Color? neutralBackground4,
    Color? neutralBackground5,
    Color? neutralBackground6,
    Color? neutralBackgroundDisabled,
    Color? neutralBackgroundInverted,
    Color? stencilBackground1,
    Color? stencilBackground2,
    Color? subtleBackground,
    Color? subtleBackgroundHover,
    Color? subtleBackgroundPressed,
    Color? subtleBackgroundSelected,
    Color? subtleBackgroundDisabled,
    Color? controlFillDefault,
    Color? controlFillSecondary,
    Color? controlFillTertiary,
    Color? controlFillInputActive,
    Color? scrollbarOverlay,
    Color? surfaceCardDefault,
    Color? surfaceCardSecondary,
    Color? surfaceCardTertiary,
    Color? surfaceLayerDefault,
    Color? surfaceLayerAlt,
    Color? smokeBackground,
    Color? neutralForeground1,
    Color? neutralForeground1Hover,
    Color? neutralForeground1Pressed,
    Color? neutralForeground1Selected,
    Color? neutralForeground2,
    Color? neutralForeground2Hover,
    Color? neutralForeground2Pressed,
    Color? neutralForeground2Selected,
    Color? neutralForeground3,
    Color? neutralForeground4,
    Color? neutralForegroundDisabled,
    Color? neutralForegroundInverted,
    Color? neutralForegroundOnBrand,
    Color? neutralForegroundOnBrandSecondary,
    Color? brandBackground,
    Color? brandBackgroundHover,
    Color? brandBackgroundPressed,
    Color? brandBackgroundSelected,
    Color? brandBackgroundDisabled,
    Color? brandBackground2,
    Color? brandBackground2Hover,
    Color? brandBackground2Pressed,
    Color? brandBackgroundInverted,
    Color? brandForegroundInverted,
    Color? brandForeground1,
    Color? brandForeground2,
    Color? brandForegroundLink,
    Color? brandForegroundLinkHover,
    Color? brandForegroundLinkPressed,
    Color? brandStroke1,
    Color? brandStroke2,
    Color? compoundBrandBackground,
    Color? compoundBrandBackgroundHover,
    Color? compoundBrandBackgroundPressed,
    Color? compoundBrandForeground,
    Color? compoundBrandStroke,
    Color? neutralStroke1,
    Color? neutralStroke1Hover,
    Color? neutralStroke1Pressed,
    Color? neutralStroke1Selected,
    Color? neutralStroke2,
    Color? neutralStroke3,
    Color? neutralStrokeAccessible,
    Color? neutralStrokeDisabled,
    Color? dividerStroke,
    Color? controlElevationBorder,
    Color? focusStrokeOuter,
    Color? focusStrokeInner,
    Color? statusSuccessBackground1,
    Color? statusSuccessBackground2,
    Color? statusSuccessForeground1,
    Color? statusSuccessBorder1,
    Color? statusWarningBackground1,
    Color? statusWarningBackground2,
    Color? statusWarningForeground1,
    Color? statusWarningBorder1,
    Color? statusDangerBackground1,
    Color? statusDangerBackground2,
    Color? statusDangerForeground1,
    Color? statusDangerBorder1,
    Color? statusInfoBackground1,
    Color? statusInfoBackground2,
    Color? statusInfoForeground1,
    Color? statusInfoBorder1,
    Color? ambientGlowPrimary,
    Color? ambientGlowSecondary,
  }) {
    return FluentColorTokens(
      neutralBackground1: neutralBackground1 ?? this.neutralBackground1,
      neutralBackground1Hover:
          neutralBackground1Hover ?? this.neutralBackground1Hover,
      neutralBackground1Pressed:
          neutralBackground1Pressed ?? this.neutralBackground1Pressed,
      neutralBackground1Selected:
          neutralBackground1Selected ?? this.neutralBackground1Selected,
      neutralBackground2: neutralBackground2 ?? this.neutralBackground2,
      neutralBackground2Hover:
          neutralBackground2Hover ?? this.neutralBackground2Hover,
      neutralBackground2Pressed:
          neutralBackground2Pressed ?? this.neutralBackground2Pressed,
      neutralBackground2Selected:
          neutralBackground2Selected ?? this.neutralBackground2Selected,
      neutralBackground3: neutralBackground3 ?? this.neutralBackground3,
      neutralBackground3Hover:
          neutralBackground3Hover ?? this.neutralBackground3Hover,
      neutralBackground3Pressed:
          neutralBackground3Pressed ?? this.neutralBackground3Pressed,
      neutralBackground3Selected:
          neutralBackground3Selected ?? this.neutralBackground3Selected,
      neutralBackground4: neutralBackground4 ?? this.neutralBackground4,
      neutralBackground5: neutralBackground5 ?? this.neutralBackground5,
      neutralBackground6: neutralBackground6 ?? this.neutralBackground6,
      neutralBackgroundDisabled:
          neutralBackgroundDisabled ?? this.neutralBackgroundDisabled,
      neutralBackgroundInverted:
          neutralBackgroundInverted ?? this.neutralBackgroundInverted,
      stencilBackground1: stencilBackground1 ?? this.stencilBackground1,
      stencilBackground2: stencilBackground2 ?? this.stencilBackground2,
      subtleBackground: subtleBackground ?? this.subtleBackground,
      subtleBackgroundHover:
          subtleBackgroundHover ?? this.subtleBackgroundHover,
      subtleBackgroundPressed:
          subtleBackgroundPressed ?? this.subtleBackgroundPressed,
      subtleBackgroundSelected:
          subtleBackgroundSelected ?? this.subtleBackgroundSelected,
      subtleBackgroundDisabled:
          subtleBackgroundDisabled ?? this.subtleBackgroundDisabled,
      controlFillDefault: controlFillDefault ?? this.controlFillDefault,
      controlFillSecondary: controlFillSecondary ?? this.controlFillSecondary,
      controlFillTertiary: controlFillTertiary ?? this.controlFillTertiary,
      controlFillInputActive:
          controlFillInputActive ?? this.controlFillInputActive,
      scrollbarOverlay: scrollbarOverlay ?? this.scrollbarOverlay,
      surfaceCardDefault: surfaceCardDefault ?? this.surfaceCardDefault,
      surfaceCardSecondary: surfaceCardSecondary ?? this.surfaceCardSecondary,
      surfaceCardTertiary: surfaceCardTertiary ?? this.surfaceCardTertiary,
      surfaceLayerDefault: surfaceLayerDefault ?? this.surfaceLayerDefault,
      surfaceLayerAlt: surfaceLayerAlt ?? this.surfaceLayerAlt,
      smokeBackground: smokeBackground ?? this.smokeBackground,
      neutralForeground1: neutralForeground1 ?? this.neutralForeground1,
      neutralForeground1Hover:
          neutralForeground1Hover ?? this.neutralForeground1Hover,
      neutralForeground1Pressed:
          neutralForeground1Pressed ?? this.neutralForeground1Pressed,
      neutralForeground1Selected:
          neutralForeground1Selected ?? this.neutralForeground1Selected,
      neutralForeground2: neutralForeground2 ?? this.neutralForeground2,
      neutralForeground2Hover:
          neutralForeground2Hover ?? this.neutralForeground2Hover,
      neutralForeground2Pressed:
          neutralForeground2Pressed ?? this.neutralForeground2Pressed,
      neutralForeground2Selected:
          neutralForeground2Selected ?? this.neutralForeground2Selected,
      neutralForeground3: neutralForeground3 ?? this.neutralForeground3,
      neutralForeground4: neutralForeground4 ?? this.neutralForeground4,
      neutralForegroundDisabled:
          neutralForegroundDisabled ?? this.neutralForegroundDisabled,
      neutralForegroundInverted:
          neutralForegroundInverted ?? this.neutralForegroundInverted,
      neutralForegroundOnBrand:
          neutralForegroundOnBrand ?? this.neutralForegroundOnBrand,
      neutralForegroundOnBrandSecondary:
          neutralForegroundOnBrandSecondary ??
          this.neutralForegroundOnBrandSecondary,
      brandBackground: brandBackground ?? this.brandBackground,
      brandBackgroundHover: brandBackgroundHover ?? this.brandBackgroundHover,
      brandBackgroundPressed:
          brandBackgroundPressed ?? this.brandBackgroundPressed,
      brandBackgroundSelected:
          brandBackgroundSelected ?? this.brandBackgroundSelected,
      brandBackgroundDisabled:
          brandBackgroundDisabled ?? this.brandBackgroundDisabled,
      brandBackground2: brandBackground2 ?? this.brandBackground2,
      brandBackground2Hover:
          brandBackground2Hover ?? this.brandBackground2Hover,
      brandBackground2Pressed:
          brandBackground2Pressed ?? this.brandBackground2Pressed,
      brandBackgroundInverted:
          brandBackgroundInverted ?? this.brandBackgroundInverted,
      brandForegroundInverted:
          brandForegroundInverted ?? this.brandForegroundInverted,
      brandForeground1: brandForeground1 ?? this.brandForeground1,
      brandForeground2: brandForeground2 ?? this.brandForeground2,
      brandForegroundLink: brandForegroundLink ?? this.brandForegroundLink,
      brandForegroundLinkHover:
          brandForegroundLinkHover ?? this.brandForegroundLinkHover,
      brandForegroundLinkPressed:
          brandForegroundLinkPressed ?? this.brandForegroundLinkPressed,
      brandStroke1: brandStroke1 ?? this.brandStroke1,
      brandStroke2: brandStroke2 ?? this.brandStroke2,
      compoundBrandBackground:
          compoundBrandBackground ?? this.compoundBrandBackground,
      compoundBrandBackgroundHover:
          compoundBrandBackgroundHover ?? this.compoundBrandBackgroundHover,
      compoundBrandBackgroundPressed:
          compoundBrandBackgroundPressed ?? this.compoundBrandBackgroundPressed,
      compoundBrandForeground:
          compoundBrandForeground ?? this.compoundBrandForeground,
      compoundBrandStroke: compoundBrandStroke ?? this.compoundBrandStroke,
      neutralStroke1: neutralStroke1 ?? this.neutralStroke1,
      neutralStroke1Hover: neutralStroke1Hover ?? this.neutralStroke1Hover,
      neutralStroke1Pressed:
          neutralStroke1Pressed ?? this.neutralStroke1Pressed,
      neutralStroke1Selected:
          neutralStroke1Selected ?? this.neutralStroke1Selected,
      neutralStroke2: neutralStroke2 ?? this.neutralStroke2,
      neutralStroke3: neutralStroke3 ?? this.neutralStroke3,
      neutralStrokeAccessible:
          neutralStrokeAccessible ?? this.neutralStrokeAccessible,
      neutralStrokeDisabled:
          neutralStrokeDisabled ?? this.neutralStrokeDisabled,
      dividerStroke: dividerStroke ?? this.dividerStroke,
      controlElevationBorder:
          controlElevationBorder ?? this.controlElevationBorder,
      focusStrokeOuter: focusStrokeOuter ?? this.focusStrokeOuter,
      focusStrokeInner: focusStrokeInner ?? this.focusStrokeInner,
      statusSuccessBackground1:
          statusSuccessBackground1 ?? this.statusSuccessBackground1,
      statusSuccessBackground2:
          statusSuccessBackground2 ?? this.statusSuccessBackground2,
      statusSuccessForeground1:
          statusSuccessForeground1 ?? this.statusSuccessForeground1,
      statusSuccessBorder1: statusSuccessBorder1 ?? this.statusSuccessBorder1,
      statusWarningBackground1:
          statusWarningBackground1 ?? this.statusWarningBackground1,
      statusWarningBackground2:
          statusWarningBackground2 ?? this.statusWarningBackground2,
      statusWarningForeground1:
          statusWarningForeground1 ?? this.statusWarningForeground1,
      statusWarningBorder1: statusWarningBorder1 ?? this.statusWarningBorder1,
      statusDangerBackground1:
          statusDangerBackground1 ?? this.statusDangerBackground1,
      statusDangerBackground2:
          statusDangerBackground2 ?? this.statusDangerBackground2,
      statusDangerForeground1:
          statusDangerForeground1 ?? this.statusDangerForeground1,
      statusDangerBorder1: statusDangerBorder1 ?? this.statusDangerBorder1,
      statusInfoBackground1:
          statusInfoBackground1 ?? this.statusInfoBackground1,
      statusInfoBackground2:
          statusInfoBackground2 ?? this.statusInfoBackground2,
      statusInfoForeground1:
          statusInfoForeground1 ?? this.statusInfoForeground1,
      statusInfoBorder1: statusInfoBorder1 ?? this.statusInfoBorder1,
      ambientGlowPrimary: ambientGlowPrimary ?? this.ambientGlowPrimary,
      ambientGlowSecondary: ambientGlowSecondary ?? this.ambientGlowSecondary,
    );
  }

  /// Linearly interpolates between two [FluentColorTokens] instances.
  static FluentColorTokens lerp(
    FluentColorTokens a,
    FluentColorTokens b,
    double t,
  ) {
    if (identical(a, b)) return a;
    if (t == 0.0) return a;
    if (t == 1.0) return b;
    return FluentColorTokens(
      neutralBackground1: Color.lerp(
        a.neutralBackground1,
        b.neutralBackground1,
        t,
      )!,
      neutralBackground1Hover: Color.lerp(
        a.neutralBackground1Hover,
        b.neutralBackground1Hover,
        t,
      )!,
      neutralBackground1Pressed: Color.lerp(
        a.neutralBackground1Pressed,
        b.neutralBackground1Pressed,
        t,
      )!,
      neutralBackground1Selected: Color.lerp(
        a.neutralBackground1Selected,
        b.neutralBackground1Selected,
        t,
      )!,
      neutralBackground2: Color.lerp(
        a.neutralBackground2,
        b.neutralBackground2,
        t,
      )!,
      neutralBackground2Hover: Color.lerp(
        a.neutralBackground2Hover,
        b.neutralBackground2Hover,
        t,
      )!,
      neutralBackground2Pressed: Color.lerp(
        a.neutralBackground2Pressed,
        b.neutralBackground2Pressed,
        t,
      )!,
      neutralBackground2Selected: Color.lerp(
        a.neutralBackground2Selected,
        b.neutralBackground2Selected,
        t,
      )!,
      neutralBackground3: Color.lerp(
        a.neutralBackground3,
        b.neutralBackground3,
        t,
      )!,
      neutralBackground3Hover: Color.lerp(
        a.neutralBackground3Hover,
        b.neutralBackground3Hover,
        t,
      )!,
      neutralBackground3Pressed: Color.lerp(
        a.neutralBackground3Pressed,
        b.neutralBackground3Pressed,
        t,
      )!,
      neutralBackground3Selected: Color.lerp(
        a.neutralBackground3Selected,
        b.neutralBackground3Selected,
        t,
      )!,
      neutralBackground4: Color.lerp(
        a.neutralBackground4,
        b.neutralBackground4,
        t,
      )!,
      neutralBackground5: Color.lerp(
        a.neutralBackground5,
        b.neutralBackground5,
        t,
      )!,
      neutralBackground6: Color.lerp(
        a.neutralBackground6,
        b.neutralBackground6,
        t,
      )!,
      neutralBackgroundDisabled: Color.lerp(
        a.neutralBackgroundDisabled,
        b.neutralBackgroundDisabled,
        t,
      )!,
      neutralBackgroundInverted: Color.lerp(
        a.neutralBackgroundInverted,
        b.neutralBackgroundInverted,
        t,
      )!,
      stencilBackground1: Color.lerp(
        a.stencilBackground1,
        b.stencilBackground1,
        t,
      )!,
      stencilBackground2: Color.lerp(
        a.stencilBackground2,
        b.stencilBackground2,
        t,
      )!,
      subtleBackground: Color.lerp(a.subtleBackground, b.subtleBackground, t)!,
      subtleBackgroundHover: Color.lerp(
        a.subtleBackgroundHover,
        b.subtleBackgroundHover,
        t,
      )!,
      subtleBackgroundPressed: Color.lerp(
        a.subtleBackgroundPressed,
        b.subtleBackgroundPressed,
        t,
      )!,
      subtleBackgroundSelected: Color.lerp(
        a.subtleBackgroundSelected,
        b.subtleBackgroundSelected,
        t,
      )!,
      subtleBackgroundDisabled: Color.lerp(
        a.subtleBackgroundDisabled,
        b.subtleBackgroundDisabled,
        t,
      )!,
      controlFillDefault: Color.lerp(
        a.controlFillDefault,
        b.controlFillDefault,
        t,
      )!,
      controlFillSecondary: Color.lerp(
        a.controlFillSecondary,
        b.controlFillSecondary,
        t,
      )!,
      controlFillTertiary: Color.lerp(
        a.controlFillTertiary,
        b.controlFillTertiary,
        t,
      )!,
      controlFillInputActive: Color.lerp(
        a.controlFillInputActive,
        b.controlFillInputActive,
        t,
      )!,
      scrollbarOverlay: Color.lerp(a.scrollbarOverlay, b.scrollbarOverlay, t)!,
      surfaceCardDefault: Color.lerp(
        a.surfaceCardDefault,
        b.surfaceCardDefault,
        t,
      )!,
      surfaceCardSecondary: Color.lerp(
        a.surfaceCardSecondary,
        b.surfaceCardSecondary,
        t,
      )!,
      surfaceCardTertiary: Color.lerp(
        a.surfaceCardTertiary,
        b.surfaceCardTertiary,
        t,
      )!,
      surfaceLayerDefault: Color.lerp(
        a.surfaceLayerDefault,
        b.surfaceLayerDefault,
        t,
      )!,
      surfaceLayerAlt: Color.lerp(a.surfaceLayerAlt, b.surfaceLayerAlt, t)!,
      smokeBackground: Color.lerp(a.smokeBackground, b.smokeBackground, t)!,
      neutralForeground1: Color.lerp(
        a.neutralForeground1,
        b.neutralForeground1,
        t,
      )!,
      neutralForeground1Hover: Color.lerp(
        a.neutralForeground1Hover,
        b.neutralForeground1Hover,
        t,
      )!,
      neutralForeground1Pressed: Color.lerp(
        a.neutralForeground1Pressed,
        b.neutralForeground1Pressed,
        t,
      )!,
      neutralForeground1Selected: Color.lerp(
        a.neutralForeground1Selected,
        b.neutralForeground1Selected,
        t,
      )!,
      neutralForeground2: Color.lerp(
        a.neutralForeground2,
        b.neutralForeground2,
        t,
      )!,
      neutralForeground2Hover: Color.lerp(
        a.neutralForeground2Hover,
        b.neutralForeground2Hover,
        t,
      )!,
      neutralForeground2Pressed: Color.lerp(
        a.neutralForeground2Pressed,
        b.neutralForeground2Pressed,
        t,
      )!,
      neutralForeground2Selected: Color.lerp(
        a.neutralForeground2Selected,
        b.neutralForeground2Selected,
        t,
      )!,
      neutralForeground3: Color.lerp(
        a.neutralForeground3,
        b.neutralForeground3,
        t,
      )!,
      neutralForeground4: Color.lerp(
        a.neutralForeground4,
        b.neutralForeground4,
        t,
      )!,
      neutralForegroundDisabled: Color.lerp(
        a.neutralForegroundDisabled,
        b.neutralForegroundDisabled,
        t,
      )!,
      neutralForegroundInverted: Color.lerp(
        a.neutralForegroundInverted,
        b.neutralForegroundInverted,
        t,
      )!,
      neutralForegroundOnBrand: Color.lerp(
        a.neutralForegroundOnBrand,
        b.neutralForegroundOnBrand,
        t,
      )!,
      neutralForegroundOnBrandSecondary: Color.lerp(
        a.neutralForegroundOnBrandSecondary,
        b.neutralForegroundOnBrandSecondary,
        t,
      )!,
      brandBackground: Color.lerp(a.brandBackground, b.brandBackground, t)!,
      brandBackgroundHover: Color.lerp(
        a.brandBackgroundHover,
        b.brandBackgroundHover,
        t,
      )!,
      brandBackgroundPressed: Color.lerp(
        a.brandBackgroundPressed,
        b.brandBackgroundPressed,
        t,
      )!,
      brandBackgroundSelected: Color.lerp(
        a.brandBackgroundSelected,
        b.brandBackgroundSelected,
        t,
      )!,
      brandBackgroundDisabled: Color.lerp(
        a.brandBackgroundDisabled,
        b.brandBackgroundDisabled,
        t,
      )!,
      brandBackground2: Color.lerp(a.brandBackground2, b.brandBackground2, t)!,
      brandBackground2Hover: Color.lerp(
        a.brandBackground2Hover,
        b.brandBackground2Hover,
        t,
      )!,
      brandBackground2Pressed: Color.lerp(
        a.brandBackground2Pressed,
        b.brandBackground2Pressed,
        t,
      )!,
      brandBackgroundInverted: Color.lerp(
        a.brandBackgroundInverted,
        b.brandBackgroundInverted,
        t,
      )!,
      brandForegroundInverted: Color.lerp(
        a.brandForegroundInverted,
        b.brandForegroundInverted,
        t,
      )!,
      brandForeground1: Color.lerp(a.brandForeground1, b.brandForeground1, t)!,
      brandForeground2: Color.lerp(a.brandForeground2, b.brandForeground2, t)!,
      brandForegroundLink: Color.lerp(
        a.brandForegroundLink,
        b.brandForegroundLink,
        t,
      )!,
      brandForegroundLinkHover: Color.lerp(
        a.brandForegroundLinkHover,
        b.brandForegroundLinkHover,
        t,
      )!,
      brandForegroundLinkPressed: Color.lerp(
        a.brandForegroundLinkPressed,
        b.brandForegroundLinkPressed,
        t,
      )!,
      brandStroke1: Color.lerp(a.brandStroke1, b.brandStroke1, t)!,
      brandStroke2: Color.lerp(a.brandStroke2, b.brandStroke2, t)!,
      compoundBrandBackground: Color.lerp(
        a.compoundBrandBackground,
        b.compoundBrandBackground,
        t,
      )!,
      compoundBrandBackgroundHover: Color.lerp(
        a.compoundBrandBackgroundHover,
        b.compoundBrandBackgroundHover,
        t,
      )!,
      compoundBrandBackgroundPressed: Color.lerp(
        a.compoundBrandBackgroundPressed,
        b.compoundBrandBackgroundPressed,
        t,
      )!,
      compoundBrandForeground: Color.lerp(
        a.compoundBrandForeground,
        b.compoundBrandForeground,
        t,
      )!,
      compoundBrandStroke: Color.lerp(
        a.compoundBrandStroke,
        b.compoundBrandStroke,
        t,
      )!,
      neutralStroke1: Color.lerp(a.neutralStroke1, b.neutralStroke1, t)!,
      neutralStroke1Hover: Color.lerp(
        a.neutralStroke1Hover,
        b.neutralStroke1Hover,
        t,
      )!,
      neutralStroke1Pressed: Color.lerp(
        a.neutralStroke1Pressed,
        b.neutralStroke1Pressed,
        t,
      )!,
      neutralStroke1Selected: Color.lerp(
        a.neutralStroke1Selected,
        b.neutralStroke1Selected,
        t,
      )!,
      neutralStroke2: Color.lerp(a.neutralStroke2, b.neutralStroke2, t)!,
      neutralStroke3: Color.lerp(a.neutralStroke3, b.neutralStroke3, t)!,
      neutralStrokeAccessible: Color.lerp(
        a.neutralStrokeAccessible,
        b.neutralStrokeAccessible,
        t,
      )!,
      neutralStrokeDisabled: Color.lerp(
        a.neutralStrokeDisabled,
        b.neutralStrokeDisabled,
        t,
      )!,
      dividerStroke: Color.lerp(a.dividerStroke, b.dividerStroke, t)!,
      controlElevationBorder: Color.lerp(
        a.controlElevationBorder,
        b.controlElevationBorder,
        t,
      )!,
      focusStrokeOuter: Color.lerp(a.focusStrokeOuter, b.focusStrokeOuter, t)!,
      focusStrokeInner: Color.lerp(a.focusStrokeInner, b.focusStrokeInner, t)!,
      statusSuccessBackground1: Color.lerp(
        a.statusSuccessBackground1,
        b.statusSuccessBackground1,
        t,
      )!,
      statusSuccessBackground2: Color.lerp(
        a.statusSuccessBackground2,
        b.statusSuccessBackground2,
        t,
      )!,
      statusSuccessForeground1: Color.lerp(
        a.statusSuccessForeground1,
        b.statusSuccessForeground1,
        t,
      )!,
      statusSuccessBorder1: Color.lerp(
        a.statusSuccessBorder1,
        b.statusSuccessBorder1,
        t,
      )!,
      statusWarningBackground1: Color.lerp(
        a.statusWarningBackground1,
        b.statusWarningBackground1,
        t,
      )!,
      statusWarningBackground2: Color.lerp(
        a.statusWarningBackground2,
        b.statusWarningBackground2,
        t,
      )!,
      statusWarningForeground1: Color.lerp(
        a.statusWarningForeground1,
        b.statusWarningForeground1,
        t,
      )!,
      statusWarningBorder1: Color.lerp(
        a.statusWarningBorder1,
        b.statusWarningBorder1,
        t,
      )!,
      statusDangerBackground1: Color.lerp(
        a.statusDangerBackground1,
        b.statusDangerBackground1,
        t,
      )!,
      statusDangerBackground2: Color.lerp(
        a.statusDangerBackground2,
        b.statusDangerBackground2,
        t,
      )!,
      statusDangerForeground1: Color.lerp(
        a.statusDangerForeground1,
        b.statusDangerForeground1,
        t,
      )!,
      statusDangerBorder1: Color.lerp(
        a.statusDangerBorder1,
        b.statusDangerBorder1,
        t,
      )!,
      statusInfoBackground1: Color.lerp(
        a.statusInfoBackground1,
        b.statusInfoBackground1,
        t,
      )!,
      statusInfoBackground2: Color.lerp(
        a.statusInfoBackground2,
        b.statusInfoBackground2,
        t,
      )!,
      statusInfoForeground1: Color.lerp(
        a.statusInfoForeground1,
        b.statusInfoForeground1,
        t,
      )!,
      statusInfoBorder1: Color.lerp(
        a.statusInfoBorder1,
        b.statusInfoBorder1,
        t,
      )!,
      ambientGlowPrimary: Color.lerp(
        a.ambientGlowPrimary,
        b.ambientGlowPrimary,
        t,
      )!,
      ambientGlowSecondary: Color.lerp(
        a.ambientGlowSecondary,
        b.ambientGlowSecondary,
        t,
      )!,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(ColorProperty('neutralBackground1', neutralBackground1))
      ..add(ColorProperty('neutralBackground1Hover', neutralBackground1Hover))
      ..add(
        ColorProperty('neutralBackground1Pressed', neutralBackground1Pressed),
      )
      ..add(
        ColorProperty('neutralBackground1Selected', neutralBackground1Selected),
      )
      ..add(ColorProperty('neutralBackground2', neutralBackground2))
      ..add(ColorProperty('neutralBackground2Hover', neutralBackground2Hover))
      ..add(
        ColorProperty('neutralBackground2Pressed', neutralBackground2Pressed),
      )
      ..add(
        ColorProperty('neutralBackground2Selected', neutralBackground2Selected),
      )
      ..add(ColorProperty('neutralBackground3', neutralBackground3))
      ..add(ColorProperty('neutralBackground3Hover', neutralBackground3Hover))
      ..add(
        ColorProperty('neutralBackground3Pressed', neutralBackground3Pressed),
      )
      ..add(
        ColorProperty('neutralBackground3Selected', neutralBackground3Selected),
      )
      ..add(ColorProperty('neutralBackground4', neutralBackground4))
      ..add(ColorProperty('neutralBackground5', neutralBackground5))
      ..add(ColorProperty('neutralBackground6', neutralBackground6))
      ..add(
        ColorProperty('neutralBackgroundDisabled', neutralBackgroundDisabled),
      )
      ..add(
        ColorProperty('neutralBackgroundInverted', neutralBackgroundInverted),
      )
      ..add(ColorProperty('stencilBackground1', stencilBackground1))
      ..add(ColorProperty('stencilBackground2', stencilBackground2))
      ..add(ColorProperty('subtleBackground', subtleBackground))
      ..add(ColorProperty('subtleBackgroundHover', subtleBackgroundHover))
      ..add(ColorProperty('subtleBackgroundPressed', subtleBackgroundPressed))
      ..add(ColorProperty('subtleBackgroundSelected', subtleBackgroundSelected))
      ..add(ColorProperty('subtleBackgroundDisabled', subtleBackgroundDisabled))
      ..add(ColorProperty('controlFillDefault', controlFillDefault))
      ..add(ColorProperty('controlFillSecondary', controlFillSecondary))
      ..add(ColorProperty('controlFillTertiary', controlFillTertiary))
      ..add(ColorProperty('controlFillInputActive', controlFillInputActive))
      ..add(ColorProperty('scrollbarOverlay', scrollbarOverlay))
      ..add(ColorProperty('surfaceCardDefault', surfaceCardDefault))
      ..add(ColorProperty('surfaceCardSecondary', surfaceCardSecondary))
      ..add(ColorProperty('surfaceCardTertiary', surfaceCardTertiary))
      ..add(ColorProperty('surfaceLayerDefault', surfaceLayerDefault))
      ..add(ColorProperty('surfaceLayerAlt', surfaceLayerAlt))
      ..add(ColorProperty('smokeBackground', smokeBackground))
      ..add(ColorProperty('neutralForeground1', neutralForeground1))
      ..add(ColorProperty('neutralForeground1Hover', neutralForeground1Hover))
      ..add(
        ColorProperty('neutralForeground1Pressed', neutralForeground1Pressed),
      )
      ..add(
        ColorProperty('neutralForeground1Selected', neutralForeground1Selected),
      )
      ..add(ColorProperty('neutralForeground2', neutralForeground2))
      ..add(ColorProperty('neutralForeground2Hover', neutralForeground2Hover))
      ..add(
        ColorProperty('neutralForeground2Pressed', neutralForeground2Pressed),
      )
      ..add(
        ColorProperty('neutralForeground2Selected', neutralForeground2Selected),
      )
      ..add(ColorProperty('neutralForeground3', neutralForeground3))
      ..add(ColorProperty('neutralForeground4', neutralForeground4))
      ..add(
        ColorProperty('neutralForegroundDisabled', neutralForegroundDisabled),
      )
      ..add(
        ColorProperty('neutralForegroundInverted', neutralForegroundInverted),
      )
      ..add(ColorProperty('neutralForegroundOnBrand', neutralForegroundOnBrand))
      ..add(
        ColorProperty(
          'neutralForegroundOnBrandSecondary',
          neutralForegroundOnBrandSecondary,
        ),
      )
      ..add(ColorProperty('brandBackground', brandBackground))
      ..add(ColorProperty('brandBackgroundHover', brandBackgroundHover))
      ..add(ColorProperty('brandBackgroundPressed', brandBackgroundPressed))
      ..add(ColorProperty('brandBackgroundSelected', brandBackgroundSelected))
      ..add(ColorProperty('brandBackgroundDisabled', brandBackgroundDisabled))
      ..add(ColorProperty('brandBackground2', brandBackground2))
      ..add(ColorProperty('brandBackground2Hover', brandBackground2Hover))
      ..add(ColorProperty('brandBackground2Pressed', brandBackground2Pressed))
      ..add(ColorProperty('brandBackgroundInverted', brandBackgroundInverted))
      ..add(ColorProperty('brandForegroundInverted', brandForegroundInverted))
      ..add(ColorProperty('brandForeground1', brandForeground1))
      ..add(ColorProperty('brandForeground2', brandForeground2))
      ..add(ColorProperty('brandForegroundLink', brandForegroundLink))
      ..add(ColorProperty('brandForegroundLinkHover', brandForegroundLinkHover))
      ..add(
        ColorProperty('brandForegroundLinkPressed', brandForegroundLinkPressed),
      )
      ..add(ColorProperty('brandStroke1', brandStroke1))
      ..add(ColorProperty('brandStroke2', brandStroke2))
      ..add(ColorProperty('compoundBrandBackground', compoundBrandBackground))
      ..add(
        ColorProperty(
          'compoundBrandBackgroundHover',
          compoundBrandBackgroundHover,
        ),
      )
      ..add(
        ColorProperty(
          'compoundBrandBackgroundPressed',
          compoundBrandBackgroundPressed,
        ),
      )
      ..add(ColorProperty('compoundBrandForeground', compoundBrandForeground))
      ..add(ColorProperty('compoundBrandStroke', compoundBrandStroke))
      ..add(ColorProperty('neutralStroke1', neutralStroke1))
      ..add(ColorProperty('neutralStroke1Hover', neutralStroke1Hover))
      ..add(ColorProperty('neutralStroke1Pressed', neutralStroke1Pressed))
      ..add(ColorProperty('neutralStroke1Selected', neutralStroke1Selected))
      ..add(ColorProperty('neutralStroke2', neutralStroke2))
      ..add(ColorProperty('neutralStroke3', neutralStroke3))
      ..add(ColorProperty('neutralStrokeAccessible', neutralStrokeAccessible))
      ..add(ColorProperty('neutralStrokeDisabled', neutralStrokeDisabled))
      ..add(ColorProperty('dividerStroke', dividerStroke))
      ..add(ColorProperty('controlElevationBorder', controlElevationBorder))
      ..add(ColorProperty('focusStrokeOuter', focusStrokeOuter))
      ..add(ColorProperty('focusStrokeInner', focusStrokeInner))
      ..add(ColorProperty('statusSuccessBackground1', statusSuccessBackground1))
      ..add(ColorProperty('statusSuccessBackground2', statusSuccessBackground2))
      ..add(ColorProperty('statusSuccessForeground1', statusSuccessForeground1))
      ..add(ColorProperty('statusSuccessBorder1', statusSuccessBorder1))
      ..add(ColorProperty('statusWarningBackground1', statusWarningBackground1))
      ..add(ColorProperty('statusWarningBackground2', statusWarningBackground2))
      ..add(ColorProperty('statusWarningForeground1', statusWarningForeground1))
      ..add(ColorProperty('statusWarningBorder1', statusWarningBorder1))
      ..add(ColorProperty('statusDangerBackground1', statusDangerBackground1))
      ..add(ColorProperty('statusDangerBackground2', statusDangerBackground2))
      ..add(ColorProperty('statusDangerForeground1', statusDangerForeground1))
      ..add(ColorProperty('statusDangerBorder1', statusDangerBorder1))
      ..add(ColorProperty('statusInfoBackground1', statusInfoBackground1))
      ..add(ColorProperty('statusInfoBackground2', statusInfoBackground2))
      ..add(ColorProperty('statusInfoForeground1', statusInfoForeground1))
      ..add(ColorProperty('statusInfoBorder1', statusInfoBorder1))
      ..add(ColorProperty('ambientGlowPrimary', ambientGlowPrimary))
      ..add(ColorProperty('ambientGlowSecondary', ambientGlowSecondary));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FluentColorTokens &&
        other.neutralBackground1 == neutralBackground1 &&
        other.neutralBackground1Hover == neutralBackground1Hover &&
        other.neutralBackground1Pressed == neutralBackground1Pressed &&
        other.neutralBackground1Selected == neutralBackground1Selected &&
        other.neutralBackground2 == neutralBackground2 &&
        other.neutralBackground2Hover == neutralBackground2Hover &&
        other.neutralBackground2Pressed == neutralBackground2Pressed &&
        other.neutralBackground2Selected == neutralBackground2Selected &&
        other.neutralBackground3 == neutralBackground3 &&
        other.neutralBackground3Hover == neutralBackground3Hover &&
        other.neutralBackground3Pressed == neutralBackground3Pressed &&
        other.neutralBackground3Selected == neutralBackground3Selected &&
        other.neutralBackground4 == neutralBackground4 &&
        other.neutralBackground5 == neutralBackground5 &&
        other.neutralBackground6 == neutralBackground6 &&
        other.neutralBackgroundDisabled == neutralBackgroundDisabled &&
        other.neutralBackgroundInverted == neutralBackgroundInverted &&
        other.stencilBackground1 == stencilBackground1 &&
        other.stencilBackground2 == stencilBackground2 &&
        other.subtleBackground == subtleBackground &&
        other.subtleBackgroundHover == subtleBackgroundHover &&
        other.subtleBackgroundPressed == subtleBackgroundPressed &&
        other.subtleBackgroundSelected == subtleBackgroundSelected &&
        other.subtleBackgroundDisabled == subtleBackgroundDisabled &&
        other.controlFillDefault == controlFillDefault &&
        other.controlFillSecondary == controlFillSecondary &&
        other.controlFillTertiary == controlFillTertiary &&
        other.controlFillInputActive == controlFillInputActive &&
        other.scrollbarOverlay == scrollbarOverlay &&
        other.surfaceCardDefault == surfaceCardDefault &&
        other.surfaceCardSecondary == surfaceCardSecondary &&
        other.surfaceCardTertiary == surfaceCardTertiary &&
        other.surfaceLayerDefault == surfaceLayerDefault &&
        other.surfaceLayerAlt == surfaceLayerAlt &&
        other.smokeBackground == smokeBackground &&
        other.neutralForeground1 == neutralForeground1 &&
        other.neutralForeground1Hover == neutralForeground1Hover &&
        other.neutralForeground1Pressed == neutralForeground1Pressed &&
        other.neutralForeground1Selected == neutralForeground1Selected &&
        other.neutralForeground2 == neutralForeground2 &&
        other.neutralForeground2Hover == neutralForeground2Hover &&
        other.neutralForeground2Pressed == neutralForeground2Pressed &&
        other.neutralForeground2Selected == neutralForeground2Selected &&
        other.neutralForeground3 == neutralForeground3 &&
        other.neutralForeground4 == neutralForeground4 &&
        other.neutralForegroundDisabled == neutralForegroundDisabled &&
        other.neutralForegroundInverted == neutralForegroundInverted &&
        other.neutralForegroundOnBrand == neutralForegroundOnBrand &&
        other.neutralForegroundOnBrandSecondary ==
            neutralForegroundOnBrandSecondary &&
        other.brandBackground == brandBackground &&
        other.brandBackgroundHover == brandBackgroundHover &&
        other.brandBackgroundPressed == brandBackgroundPressed &&
        other.brandBackgroundSelected == brandBackgroundSelected &&
        other.brandBackgroundDisabled == brandBackgroundDisabled &&
        other.brandBackground2 == brandBackground2 &&
        other.brandBackground2Hover == brandBackground2Hover &&
        other.brandBackground2Pressed == brandBackground2Pressed &&
        other.brandBackgroundInverted == brandBackgroundInverted &&
        other.brandForegroundInverted == brandForegroundInverted &&
        other.brandForeground1 == brandForeground1 &&
        other.brandForeground2 == brandForeground2 &&
        other.brandForegroundLink == brandForegroundLink &&
        other.brandForegroundLinkHover == brandForegroundLinkHover &&
        other.brandForegroundLinkPressed == brandForegroundLinkPressed &&
        other.brandStroke1 == brandStroke1 &&
        other.brandStroke2 == brandStroke2 &&
        other.compoundBrandBackground == compoundBrandBackground &&
        other.compoundBrandBackgroundHover == compoundBrandBackgroundHover &&
        other.compoundBrandBackgroundPressed ==
            compoundBrandBackgroundPressed &&
        other.compoundBrandForeground == compoundBrandForeground &&
        other.compoundBrandStroke == compoundBrandStroke &&
        other.neutralStroke1 == neutralStroke1 &&
        other.neutralStroke1Hover == neutralStroke1Hover &&
        other.neutralStroke1Pressed == neutralStroke1Pressed &&
        other.neutralStroke1Selected == neutralStroke1Selected &&
        other.neutralStroke2 == neutralStroke2 &&
        other.neutralStroke3 == neutralStroke3 &&
        other.neutralStrokeAccessible == neutralStrokeAccessible &&
        other.neutralStrokeDisabled == neutralStrokeDisabled &&
        other.dividerStroke == dividerStroke &&
        other.controlElevationBorder == controlElevationBorder &&
        other.focusStrokeOuter == focusStrokeOuter &&
        other.focusStrokeInner == focusStrokeInner &&
        other.statusSuccessBackground1 == statusSuccessBackground1 &&
        other.statusSuccessBackground2 == statusSuccessBackground2 &&
        other.statusSuccessForeground1 == statusSuccessForeground1 &&
        other.statusSuccessBorder1 == statusSuccessBorder1 &&
        other.statusWarningBackground1 == statusWarningBackground1 &&
        other.statusWarningBackground2 == statusWarningBackground2 &&
        other.statusWarningForeground1 == statusWarningForeground1 &&
        other.statusWarningBorder1 == statusWarningBorder1 &&
        other.statusDangerBackground1 == statusDangerBackground1 &&
        other.statusDangerBackground2 == statusDangerBackground2 &&
        other.statusDangerForeground1 == statusDangerForeground1 &&
        other.statusDangerBorder1 == statusDangerBorder1 &&
        other.statusInfoBackground1 == statusInfoBackground1 &&
        other.statusInfoBackground2 == statusInfoBackground2 &&
        other.statusInfoForeground1 == statusInfoForeground1 &&
        other.statusInfoBorder1 == statusInfoBorder1 &&
        other.ambientGlowPrimary == ambientGlowPrimary &&
        other.ambientGlowSecondary == ambientGlowSecondary;
  }

  @override
  int get hashCode => Object.hashAll([
    neutralBackground1,
    neutralBackground1Hover,
    neutralBackground1Pressed,
    neutralBackground1Selected,
    neutralBackground2,
    neutralBackground2Hover,
    neutralBackground2Pressed,
    neutralBackground2Selected,
    neutralBackground3,
    neutralBackground3Hover,
    neutralBackground3Pressed,
    neutralBackground3Selected,
    neutralBackground4,
    neutralBackground5,
    neutralBackground6,
    neutralBackgroundDisabled,
    neutralBackgroundInverted,
    stencilBackground1,
    stencilBackground2,
    subtleBackground,
    subtleBackgroundHover,
    subtleBackgroundPressed,
    subtleBackgroundSelected,
    subtleBackgroundDisabled,
    controlFillDefault,
    controlFillSecondary,
    controlFillTertiary,
    controlFillInputActive,
    scrollbarOverlay,
    surfaceCardDefault,
    surfaceCardSecondary,
    surfaceCardTertiary,
    surfaceLayerDefault,
    surfaceLayerAlt,
    smokeBackground,
    neutralForeground1,
    neutralForeground1Hover,
    neutralForeground1Pressed,
    neutralForeground1Selected,
    neutralForeground2,
    neutralForeground2Hover,
    neutralForeground2Pressed,
    neutralForeground2Selected,
    neutralForeground3,
    neutralForeground4,
    neutralForegroundDisabled,
    neutralForegroundInverted,
    neutralForegroundOnBrand,
    neutralForegroundOnBrandSecondary,
    brandBackground,
    brandBackgroundHover,
    brandBackgroundPressed,
    brandBackgroundSelected,
    brandBackgroundDisabled,
    brandBackground2,
    brandBackground2Hover,
    brandBackground2Pressed,
    brandBackgroundInverted,
    brandForegroundInverted,
    brandForeground1,
    brandForeground2,
    brandForegroundLink,
    brandForegroundLinkHover,
    brandForegroundLinkPressed,
    brandStroke1,
    brandStroke2,
    compoundBrandBackground,
    compoundBrandBackgroundHover,
    compoundBrandBackgroundPressed,
    compoundBrandForeground,
    compoundBrandStroke,
    neutralStroke1,
    neutralStroke1Hover,
    neutralStroke1Pressed,
    neutralStroke1Selected,
    neutralStroke2,
    neutralStroke3,
    neutralStrokeAccessible,
    neutralStrokeDisabled,
    dividerStroke,
    controlElevationBorder,
    focusStrokeOuter,
    focusStrokeInner,
    statusSuccessBackground1,
    statusSuccessBackground2,
    statusSuccessForeground1,
    statusSuccessBorder1,
    statusWarningBackground1,
    statusWarningBackground2,
    statusWarningForeground1,
    statusWarningBorder1,
    statusDangerBackground1,
    statusDangerBackground2,
    statusDangerForeground1,
    statusDangerBorder1,
    statusInfoBackground1,
    statusInfoBackground2,
    statusInfoForeground1,
    statusInfoBorder1,
    ambientGlowPrimary,
    ambientGlowSecondary,
  ]);
}
