import 'package:flutter/widgets.dart';
import '../../color.dart';
import '../fluent_color_tokens.dart';
import 'fluent2_globals.dart';
import 'neutral_ramp_generator.dart';

/// Fluent 2 (Fluent UI v9 / Web) hybrid color preset.
///
/// Exposes static const [light], [dark], and [highContrast] dictionaries for
/// zero-overhead startup alongside [resolve] for on-demand custom accent and
/// perceptual neutral tinting.
abstract final class Fluent2Preset {
  /// Compile-time constant Light mode tokens derived from Fluent 2 Web
  /// lightColor.ts & lightColorPalette.ts.
  static const FluentColorTokens light = FluentColorTokens(
    // 1. Neutral Backgrounds (19)
    neutralBackground1: Fluent2Globals.white,
    neutralBackground1Hover: Fluent2Globals.grey96,
    neutralBackground1Pressed: Fluent2Globals.grey88,
    neutralBackground1Selected: Fluent2Globals.grey92,
    neutralBackground2: Fluent2Globals.grey98,
    neutralBackground2Hover: Fluent2Globals.grey94,
    neutralBackground2Pressed: Fluent2Globals.grey86,
    neutralBackground2Selected: Fluent2Globals.grey90,
    neutralBackground3: Fluent2Globals.grey96,
    neutralBackground3Hover: Fluent2Globals.grey92,
    neutralBackground3Pressed: Fluent2Globals.grey84,
    neutralBackground3Selected: Fluent2Globals.grey88,
    neutralBackground4: Fluent2Globals.grey94,
    neutralBackground5: Fluent2Globals.grey92,
    neutralBackground6: Fluent2Globals.grey90,
    neutralBackgroundDisabled: Fluent2Globals.grey94,
    neutralBackgroundInverted: Fluent2Globals.grey16,
    stencilBackground1: Fluent2Globals.grey90,
    stencilBackground2: Fluent2Globals.grey98,
    // 2. Subtle & Control Interaction Fills (10)
    subtleBackground: Color(0x00000000),
    subtleBackgroundHover: Fluent2Globals.grey96,
    subtleBackgroundPressed: Fluent2Globals.grey88,
    subtleBackgroundSelected: Fluent2Globals.grey92,
    subtleBackgroundDisabled: Color(0x00000000),
    controlFillDefault: Fluent2Globals.white,
    controlFillSecondary: Fluent2Globals.grey96,
    controlFillTertiary: Fluent2Globals.grey92,
    controlFillInputActive: Fluent2Globals.white,
    scrollbarOverlay: Fluent2Globals.blackAlpha50,
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    surfaceCardDefault: Fluent2Globals.grey98,
    surfaceCardSecondary: Fluent2Globals.white,
    surfaceCardTertiary: Fluent2Globals.grey96,
    surfaceLayerDefault: Fluent2Globals.whiteAlpha80,
    surfaceLayerAlt: Fluent2Globals.white,
    smokeBackground: Fluent2Globals.blackAlpha40,
    // 4. Foregrounds & Text Hierarchy (14)
    neutralForeground1: Fluent2Globals.grey14,
    neutralForeground1Hover: Fluent2Globals.grey14,
    neutralForeground1Pressed: Fluent2Globals.grey14,
    neutralForeground1Selected: Fluent2Globals.grey14,
    neutralForeground2: Fluent2Globals.grey26,
    neutralForeground2Hover: Fluent2Globals.grey14,
    neutralForeground2Pressed: Fluent2Globals.grey14,
    neutralForeground2Selected: Fluent2Globals.grey14,
    neutralForeground3: Fluent2Globals.grey38,
    neutralForeground4: Fluent2Globals.grey44,
    neutralForegroundDisabled: Fluent2Globals.grey74,
    neutralForegroundInverted: Fluent2Globals.white,
    neutralForegroundOnBrand: Fluent2Globals.white,
    neutralForegroundOnBrandSecondary: Fluent2Globals.whiteAlpha80,
    // 5. Brand, Compound Brand & Inverted Brand Slots (22)
    brandBackground: Fluent2Globals.brandWeb80,
    brandBackgroundHover: Fluent2Globals.brandWeb70,
    brandBackgroundPressed: Fluent2Globals.brandWeb40,
    brandBackgroundSelected: Fluent2Globals.brandWeb60,
    brandBackgroundDisabled: Fluent2Globals.grey94,
    brandBackground2: Fluent2Globals.brandWeb160,
    brandBackground2Hover: Fluent2Globals.brandWeb150,
    brandBackground2Pressed: Fluent2Globals.brandWeb130,
    brandBackgroundInverted: Fluent2Globals.white,
    brandForegroundInverted: Fluent2Globals.brandWeb100,
    brandForeground1: Fluent2Globals.brandWeb80,
    brandForeground2: Fluent2Globals.brandWeb70,
    brandForegroundLink: Fluent2Globals.brandWeb70,
    brandForegroundLinkHover: Fluent2Globals.brandWeb60,
    brandForegroundLinkPressed: Fluent2Globals.brandWeb40,
    brandStroke1: Fluent2Globals.brandWeb80,
    brandStroke2: Fluent2Globals.brandWeb140,
    compoundBrandBackground: Fluent2Globals.brandWeb80,
    compoundBrandBackgroundHover: Fluent2Globals.brandWeb70,
    compoundBrandBackgroundPressed: Fluent2Globals.brandWeb60,
    compoundBrandForeground: Fluent2Globals.brandWeb80,
    compoundBrandStroke: Fluent2Globals.brandWeb80,
    // 6. Strokes, Dividers & Focus Rings (12)
    neutralStroke1: Fluent2Globals.grey82,
    neutralStroke1Hover: Fluent2Globals.grey78,
    neutralStroke1Pressed: Fluent2Globals.grey70,
    neutralStroke1Selected: Fluent2Globals.grey74,
    neutralStroke2: Fluent2Globals.grey88,
    neutralStroke3: Fluent2Globals.grey94,
    neutralStrokeAccessible: Fluent2Globals.grey38,
    neutralStrokeDisabled: Fluent2Globals.grey88,
    dividerStroke: Fluent2Globals.grey88,
    controlElevationBorder: Fluent2Globals.blackAlpha10,
    focusStrokeOuter: Fluent2Globals.white,
    focusStrokeInner: Fluent2Globals.black,
    // 7. Semantic Status Tokens (16 — from lightColorPalette.ts)
    statusSuccessBackground1: Fluent2Globals.greenTint60,
    statusSuccessBackground2: Fluent2Globals.greenTint40,
    statusSuccessForeground1: Fluent2Globals.greenShade10,
    statusSuccessBorder1: Fluent2Globals.greenTint40,
    statusWarningBackground1: Fluent2Globals.orangeTint60,
    statusWarningBackground2: Fluent2Globals.orangeTint40,
    statusWarningForeground1: Fluent2Globals.orangeShade20,
    statusWarningBorder1: Fluent2Globals.orangeTint40,
    statusDangerBackground1: Fluent2Globals.cranberryTint60,
    statusDangerBackground2: Fluent2Globals.cranberryTint40,
    statusDangerForeground1: Fluent2Globals.cranberryShade10,
    statusDangerBorder1: Fluent2Globals.cranberryTint40,
    statusInfoBackground1: Fluent2Globals.grey96,
    statusInfoBackground2: Fluent2Globals.grey90,
    statusInfoForeground1: Fluent2Globals.grey26,
    statusInfoBorder1: Fluent2Globals.grey82,
    // 8. Expressive Ambient Glows (2)
    ambientGlowPrimary: Color(0x00000000),
    ambientGlowSecondary: Color(0x00000000),
  );

  /// Compile-time constant Dark mode tokens derived from Fluent 2 Web
  /// darkColor.ts & darkColorPalette.ts.
  static const FluentColorTokens dark = FluentColorTokens(
    // 1. Neutral Backgrounds (19)
    neutralBackground1: Fluent2Globals.grey16,
    neutralBackground1Hover: Fluent2Globals.grey24,
    neutralBackground1Pressed: Fluent2Globals.grey12,
    neutralBackground1Selected: Fluent2Globals.grey22,
    neutralBackground2: Fluent2Globals.grey12,
    neutralBackground2Hover: Fluent2Globals.grey20,
    neutralBackground2Pressed: Fluent2Globals.grey8,
    neutralBackground2Selected: Fluent2Globals.grey18,
    neutralBackground3: Fluent2Globals.grey8,
    neutralBackground3Hover: Fluent2Globals.grey16,
    neutralBackground3Pressed: Fluent2Globals.grey4,
    neutralBackground3Selected: Fluent2Globals.grey14,
    neutralBackground4: Fluent2Globals.grey4,
    neutralBackground5: Fluent2Globals.black,
    neutralBackground6: Fluent2Globals.grey20,
    neutralBackgroundDisabled: Fluent2Globals.grey8,
    neutralBackgroundInverted: Fluent2Globals.white,
    stencilBackground1: Fluent2Globals.grey34,
    stencilBackground2: Fluent2Globals.grey20,
    // 2. Subtle & Control Interaction Fills (10)
    subtleBackground: Color(0x00000000),
    subtleBackgroundHover: Fluent2Globals.grey22,
    subtleBackgroundPressed: Fluent2Globals.grey18,
    subtleBackgroundSelected: Fluent2Globals.grey20,
    subtleBackgroundDisabled: Color(0x00000000),
    controlFillDefault: Fluent2Globals.grey20,
    controlFillSecondary: Fluent2Globals.grey24,
    controlFillTertiary: Fluent2Globals.grey18,
    controlFillInputActive: Fluent2Globals.grey16,
    scrollbarOverlay: Fluent2Globals.whiteAlpha60,
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    surfaceCardDefault: Fluent2Globals.grey20,
    surfaceCardSecondary: Fluent2Globals.grey24,
    surfaceCardTertiary: Fluent2Globals.grey18,
    surfaceLayerDefault: Fluent2Globals.grey12Alpha70,
    surfaceLayerAlt: Fluent2Globals.grey10Alpha50,
    smokeBackground: Fluent2Globals.blackAlpha50,
    // 4. Foregrounds & Text Hierarchy (14)
    neutralForeground1: Fluent2Globals.white,
    neutralForeground1Hover: Fluent2Globals.white,
    neutralForeground1Pressed: Fluent2Globals.white,
    neutralForeground1Selected: Fluent2Globals.white,
    neutralForeground2: Fluent2Globals.grey84,
    neutralForeground2Hover: Fluent2Globals.white,
    neutralForeground2Pressed: Fluent2Globals.white,
    neutralForeground2Selected: Fluent2Globals.white,
    neutralForeground3: Fluent2Globals.grey68,
    neutralForeground4: Fluent2Globals.grey60,
    neutralForegroundDisabled: Fluent2Globals.grey36,
    neutralForegroundInverted: Fluent2Globals.grey14,
    neutralForegroundOnBrand: Fluent2Globals.white,
    neutralForegroundOnBrandSecondary: Fluent2Globals.whiteAlpha80,
    // 5. Brand, Compound Brand & Inverted Brand Slots (22)
    brandBackground: Fluent2Globals.brandWeb70,
    brandBackgroundHover: Fluent2Globals.brandWeb80,
    brandBackgroundPressed: Fluent2Globals.brandWeb40,
    brandBackgroundSelected: Fluent2Globals.brandWeb60,
    brandBackgroundDisabled: Fluent2Globals.grey8,
    brandBackground2: Fluent2Globals.brandWeb20,
    brandBackground2Hover: Fluent2Globals.brandWeb40,
    brandBackground2Pressed: Fluent2Globals.brandWeb10,
    brandBackgroundInverted: Fluent2Globals.white,
    brandForegroundInverted: Fluent2Globals.brandWeb80,
    brandForeground1: Fluent2Globals.brandWeb100,
    brandForeground2: Fluent2Globals.brandWeb110,
    brandForegroundLink: Fluent2Globals.brandWeb100,
    brandForegroundLinkHover: Fluent2Globals.brandWeb110,
    brandForegroundLinkPressed: Fluent2Globals.brandWeb90,
    brandStroke1: Fluent2Globals.brandWeb100,
    brandStroke2: Fluent2Globals.brandWeb50,
    compoundBrandBackground: Fluent2Globals.brandWeb100,
    compoundBrandBackgroundHover: Fluent2Globals.brandWeb110,
    compoundBrandBackgroundPressed: Fluent2Globals.brandWeb90,
    compoundBrandForeground: Fluent2Globals.brandWeb100,
    compoundBrandStroke: Fluent2Globals.brandWeb100,
    // 6. Strokes, Dividers & Focus Rings (12)
    neutralStroke1: Fluent2Globals.grey40,
    neutralStroke1Hover: Fluent2Globals.grey46,
    neutralStroke1Pressed: Fluent2Globals.grey42,
    neutralStroke1Selected: Fluent2Globals.grey44,
    neutralStroke2: Fluent2Globals.grey32,
    neutralStroke3: Fluent2Globals.grey24,
    neutralStrokeAccessible: Fluent2Globals.grey68,
    neutralStrokeDisabled: Fluent2Globals.grey26,
    dividerStroke: Fluent2Globals.grey24,
    controlElevationBorder: Fluent2Globals.whiteAlpha10,
    focusStrokeOuter: Fluent2Globals.black,
    focusStrokeInner: Fluent2Globals.white,
    // 7. Semantic Status Tokens (16 — from darkColorPalette.ts)
    statusSuccessBackground1: Fluent2Globals.greenShade40,
    statusSuccessBackground2: Fluent2Globals.greenShade30,
    statusSuccessForeground1: Fluent2Globals.greenTint30,
    statusSuccessBorder1: Fluent2Globals.greenPrimary,
    statusWarningBackground1: Fluent2Globals.orangeShade40,
    statusWarningBackground2: Fluent2Globals.orangeShade30,
    statusWarningForeground1: Fluent2Globals.orangeTint30,
    statusWarningBorder1: Fluent2Globals.orangePrimary,
    statusDangerBackground1: Fluent2Globals.cranberryShade40,
    statusDangerBackground2: Fluent2Globals.cranberryShade30,
    statusDangerForeground1: Fluent2Globals.cranberryTint30,
    statusDangerBorder1: Fluent2Globals.cranberryPrimary,
    statusInfoBackground1: Fluent2Globals.grey12,
    statusInfoBackground2: Fluent2Globals.grey20,
    statusInfoForeground1: Fluent2Globals.grey84,
    statusInfoBorder1: Fluent2Globals.grey40,
    // 8. Expressive Ambient Glows (2)
    ambientGlowPrimary: Color(0x00000000),
    ambientGlowSecondary: Color(0x00000000),
  );

  /// Compile-time constant High Contrast mode tokens derived from Fluent 2
  /// highContrastColor.ts & highContrastColorPalette.ts.
  static const FluentColorTokens highContrast = FluentColorTokens(
    // 1. Neutral Backgrounds (19)
    neutralBackground1: Fluent2Globals.hcCanvas,
    neutralBackground1Hover: Fluent2Globals.hcHighlight,
    neutralBackground1Pressed: Fluent2Globals.hcHighlight,
    neutralBackground1Selected: Fluent2Globals.hcHighlight,
    neutralBackground2: Fluent2Globals.hcCanvas,
    neutralBackground2Hover: Fluent2Globals.hcHighlight,
    neutralBackground2Pressed: Fluent2Globals.hcHighlight,
    neutralBackground2Selected: Fluent2Globals.hcHighlight,
    neutralBackground3: Fluent2Globals.hcCanvas,
    neutralBackground3Hover: Fluent2Globals.hcHighlight,
    neutralBackground3Pressed: Fluent2Globals.hcHighlight,
    neutralBackground3Selected: Fluent2Globals.hcHighlight,
    neutralBackground4: Fluent2Globals.hcCanvas,
    neutralBackground5: Fluent2Globals.hcCanvas,
    neutralBackground6: Fluent2Globals.hcCanvas,
    neutralBackgroundDisabled: Fluent2Globals.hcCanvas,
    neutralBackgroundInverted: Fluent2Globals.hcCanvas,
    stencilBackground1: Fluent2Globals.hcCanvasText,
    stencilBackground2: Fluent2Globals.hcCanvasText,
    // 2. Subtle & Control Interaction Fills (10)
    subtleBackground: Color(0x00000000),
    subtleBackgroundHover: Fluent2Globals.hcHighlight,
    subtleBackgroundPressed: Fluent2Globals.hcHighlight,
    subtleBackgroundSelected: Fluent2Globals.hcHighlight,
    subtleBackgroundDisabled: Color(0x00000000),
    controlFillDefault: Fluent2Globals.hcButtonFace,
    controlFillSecondary: Fluent2Globals.hcHighlight,
    controlFillTertiary: Fluent2Globals.hcHighlight,
    controlFillInputActive: Fluent2Globals.hcButtonFace,
    scrollbarOverlay: Fluent2Globals.hcButtonFace,
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    surfaceCardDefault: Fluent2Globals.hcCanvas,
    surfaceCardSecondary: Fluent2Globals.hcCanvas,
    surfaceCardTertiary: Fluent2Globals.hcCanvas,
    surfaceLayerDefault: Fluent2Globals.hcCanvas,
    surfaceLayerAlt: Fluent2Globals.hcCanvas,
    smokeBackground: Fluent2Globals.blackAlpha50,
    // 4. Foregrounds & Text Hierarchy (14)
    neutralForeground1: Fluent2Globals.hcCanvasText,
    neutralForeground1Hover: Fluent2Globals.hcHighlightText,
    neutralForeground1Pressed: Fluent2Globals.hcHighlightText,
    neutralForeground1Selected: Fluent2Globals.hcHighlightText,
    neutralForeground2: Fluent2Globals.hcCanvasText,
    neutralForeground2Hover: Fluent2Globals.hcHighlightText,
    neutralForeground2Pressed: Fluent2Globals.hcHighlightText,
    neutralForeground2Selected: Fluent2Globals.hcHighlightText,
    neutralForeground3: Fluent2Globals.hcCanvasText,
    neutralForeground4: Fluent2Globals.hcCanvasText,
    neutralForegroundDisabled: Fluent2Globals.hcDisabled,
    neutralForegroundInverted: Fluent2Globals.hcHighlightText,
    neutralForegroundOnBrand: Fluent2Globals.hcButtonText,
    neutralForegroundOnBrandSecondary: Fluent2Globals.hcButtonText,
    // 5. Brand, Compound Brand & Inverted Brand Slots (22)
    brandBackground: Fluent2Globals.hcButtonFace,
    brandBackgroundHover: Fluent2Globals.hcHighlight,
    brandBackgroundPressed: Fluent2Globals.hcHighlight,
    brandBackgroundSelected: Fluent2Globals.hcHighlight,
    brandBackgroundDisabled: Fluent2Globals.hcCanvas,
    brandBackground2: Fluent2Globals.hcCanvas,
    brandBackground2Hover: Fluent2Globals.hcCanvas,
    brandBackground2Pressed: Fluent2Globals.hcCanvas,
    brandBackgroundInverted: Fluent2Globals.hcButtonFace,
    brandForegroundInverted: Fluent2Globals.hcCanvasText,
    brandForeground1: Fluent2Globals.hcCanvasText,
    brandForeground2: Fluent2Globals.hcCanvasText,
    brandForegroundLink: Fluent2Globals.hcHyperlink,
    brandForegroundLinkHover: Fluent2Globals.hcHyperlink,
    brandForegroundLinkPressed: Fluent2Globals.hcHyperlink,
    brandStroke1: Fluent2Globals.hcCanvasText,
    brandStroke2: Fluent2Globals.hcCanvasText,
    compoundBrandBackground: Fluent2Globals.hcHighlight,
    compoundBrandBackgroundHover: Fluent2Globals.hcHighlight,
    compoundBrandBackgroundPressed: Fluent2Globals.hcHighlight,
    compoundBrandForeground: Fluent2Globals.hcHighlight,
    compoundBrandStroke: Fluent2Globals.hcHighlight,
    // 6. Strokes, Dividers & Focus Rings (12)
    neutralStroke1: Fluent2Globals.hcCanvasText,
    neutralStroke1Hover: Fluent2Globals.hcHighlight,
    neutralStroke1Pressed: Fluent2Globals.hcHighlight,
    neutralStroke1Selected: Fluent2Globals.hcHighlight,
    neutralStroke2: Fluent2Globals.hcCanvasText,
    neutralStroke3: Fluent2Globals.hcCanvasText,
    neutralStrokeAccessible: Fluent2Globals.hcCanvasText,
    neutralStrokeDisabled: Fluent2Globals.hcDisabled,
    dividerStroke: Fluent2Globals.hcCanvasText,
    controlElevationBorder: Fluent2Globals.hcCanvasText,
    focusStrokeOuter: Fluent2Globals.hcCanvas,
    focusStrokeInner: Fluent2Globals.hcHighlight,
    // 7. Semantic Status Tokens (16 — from highContrastColorPalette.ts)
    statusSuccessBackground1: Fluent2Globals.hcCanvas,
    statusSuccessBackground2: Fluent2Globals.hcCanvas,
    statusSuccessForeground1: Fluent2Globals.hcCanvasText,
    statusSuccessBorder1: Fluent2Globals.hcCanvasText,
    statusWarningBackground1: Fluent2Globals.hcCanvas,
    statusWarningBackground2: Fluent2Globals.hcCanvas,
    statusWarningForeground1: Fluent2Globals.hcCanvasText,
    statusWarningBorder1: Fluent2Globals.hcCanvasText,
    statusDangerBackground1: Fluent2Globals.hcCanvas,
    statusDangerBackground2: Fluent2Globals.hcCanvas,
    statusDangerForeground1: Fluent2Globals.hcCanvasText,
    statusDangerBorder1: Fluent2Globals.hcCanvasText,
    statusInfoBackground1: Fluent2Globals.hcCanvas,
    statusInfoBackground2: Fluent2Globals.hcCanvas,
    statusInfoForeground1: Fluent2Globals.hcCanvasText,
    statusInfoBorder1: Fluent2Globals.hcCanvasText,
    // 8. Expressive Ambient Glows (2)
    ambientGlowPrimary: Color(0x00000000),
    ambientGlowSecondary: Color(0x00000000),
  );

  /// Resolves [FluentColorTokens] for Fluent 2.
  ///
  /// Returns static const [light], [dark], or [highContrast] in 0 ms when no
  /// custom [accentColor] or [neutralTintAmount] is requested.
  static FluentColorTokens resolve({
    required Brightness brightness,
    AccentColor? accentColor,
    double neutralTintAmount = 0.0,
    Color? neutralTintColor,
    bool isHighContrast = false,
  }) {
    if (isHighContrast) return highContrast;
    final isLight = brightness == Brightness.light;
    final base = isLight ? light : dark;
    final tintAmount = neutralTintAmount.clamp(0.0, 1.0);
    if (accentColor == null && tintAmount <= 0.0) {
      return base;
    }
    var resolved = base;
    if (accentColor != null) {
      // In Fluent 2, brandBackground uses deeper shades in dark mode (for white
      // text legibility) while compoundBrand & foregrounds use brighter shades.
      final brandBg = isLight ? accentColor.normal : accentColor.dark;
      final brandBgHover = isLight ? accentColor.dark : accentColor.normal;
      final brandBgPressed = isLight
          ? accentColor.darkest
          : accentColor.darkest;
      final brandBgSelected = isLight ? accentColor.darker : accentColor.darker;
      final compoundBrand = isLight ? accentColor.normal : accentColor.light;
      final compoundHover = isLight ? accentColor.dark : accentColor.lighter;
      final compoundPressed = isLight ? accentColor.darker : accentColor.normal;
      resolved = resolved.copyWith(
        brandBackground: brandBg,
        brandBackgroundHover: brandBgHover,
        brandBackgroundPressed: brandBgPressed,
        brandBackgroundSelected: brandBgSelected,
        brandBackground2: isLight
            ? accentColor.lightest.withValues(alpha: 0.25)
            : accentColor.darkest,
        brandBackground2Hover: isLight
            ? accentColor.lighter.withValues(alpha: 0.35)
            : accentColor.darker,
        brandBackground2Pressed: isLight
            ? accentColor.light.withValues(alpha: 0.45)
            : accentColor.darkest,
        brandForegroundInverted: isLight
            ? accentColor.light
            : accentColor.normal,
        brandForeground1: compoundBrand,
        brandForeground2: compoundHover,
        brandForegroundLink: isLight ? accentColor.dark : accentColor.light,
        brandForegroundLinkHover: isLight
            ? accentColor.darker
            : accentColor.lighter,
        brandForegroundLinkPressed: isLight
            ? accentColor.darkest
            : accentColor.normal,
        brandStroke1: compoundBrand,
        brandStroke2: isLight ? accentColor.lighter : accentColor.darker,
        compoundBrandBackground: compoundBrand,
        compoundBrandBackgroundHover: compoundHover,
        compoundBrandBackgroundPressed: compoundPressed,
        compoundBrandForeground: compoundBrand,
        compoundBrandStroke: compoundBrand,
        neutralStroke1Selected: isLight
            ? Fluent2Globals.grey74
            : Fluent2Globals.grey44,
      );
    }
    if (tintAmount > 0.0) {
      final tint =
          neutralTintColor ?? accentColor?.normal ?? base.brandBackground;
      Color t(Color c) => NeutralRampGenerator.tintNeutral(
        c,
        tintColor: tint,
        amount: tintAmount,
      );
      resolved = resolved.copyWith(
        neutralBackground1: t(resolved.neutralBackground1),
        neutralBackground1Hover: t(resolved.neutralBackground1Hover),
        neutralBackground1Pressed: t(resolved.neutralBackground1Pressed),
        neutralBackground1Selected: t(resolved.neutralBackground1Selected),
        neutralBackground2: t(resolved.neutralBackground2),
        neutralBackground2Hover: t(resolved.neutralBackground2Hover),
        neutralBackground2Pressed: t(resolved.neutralBackground2Pressed),
        neutralBackground2Selected: t(resolved.neutralBackground2Selected),
        neutralBackground3: t(resolved.neutralBackground3),
        neutralBackground3Hover: t(resolved.neutralBackground3Hover),
        neutralBackground3Pressed: t(resolved.neutralBackground3Pressed),
        neutralBackground3Selected: t(resolved.neutralBackground3Selected),
        neutralBackground4: t(resolved.neutralBackground4),
        neutralBackground5: t(resolved.neutralBackground5),
        neutralBackground6: t(resolved.neutralBackground6),
        neutralBackgroundDisabled: t(resolved.neutralBackgroundDisabled),
        stencilBackground1: t(resolved.stencilBackground1),
        stencilBackground2: t(resolved.stencilBackground2),
        subtleBackgroundHover: t(resolved.subtleBackgroundHover),
        subtleBackgroundPressed: t(resolved.subtleBackgroundPressed),
        subtleBackgroundSelected: t(resolved.subtleBackgroundSelected),
        controlFillDefault: t(resolved.controlFillDefault),
        controlFillSecondary: t(resolved.controlFillSecondary),
        controlFillTertiary: t(resolved.controlFillTertiary),
        controlFillInputActive: t(resolved.controlFillInputActive),
        surfaceCardDefault: t(resolved.surfaceCardDefault),
        surfaceCardSecondary: t(resolved.surfaceCardSecondary),
        surfaceCardTertiary: t(resolved.surfaceCardTertiary),
        surfaceLayerDefault: t(resolved.surfaceLayerDefault),
        surfaceLayerAlt: t(resolved.surfaceLayerAlt),
        neutralStroke1: t(resolved.neutralStroke1),
        neutralStroke1Hover: t(resolved.neutralStroke1Hover),
        neutralStroke1Pressed: t(resolved.neutralStroke1Pressed),
        neutralStroke1Selected: t(resolved.neutralStroke1Selected),
        neutralStroke2: t(resolved.neutralStroke2),
        neutralStroke3: t(resolved.neutralStroke3),
        neutralStrokeAccessible: t(resolved.neutralStrokeAccessible),
        neutralStrokeDisabled: t(resolved.neutralStrokeDisabled),
        dividerStroke: t(resolved.dividerStroke),
        controlElevationBorder: t(resolved.controlElevationBorder),
      );
    }
    return resolved;
  }
}
