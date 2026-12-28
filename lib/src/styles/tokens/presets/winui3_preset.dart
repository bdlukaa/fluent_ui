import 'package:flutter/widgets.dart';
import '../../color.dart';
import '../fluent_color_tokens.dart';
import 'neutral_ramp_generator.dart';
import 'winui3_globals.dart';

/// WinUI 3 (Windows App SDK / Windows 11) hybrid color preset.
///
/// Exposes static const [light], [dark], and [highContrast] dictionaries for
/// zero-overhead startup alongside [resolve] for on-demand custom accent and
/// perceptual neutral tinting.
abstract final class WinUI3Preset {
  // Default Windows 11 blue accent ramp (Colors.blue in color.dart) used
  // for compile-time constant dictionaries when no custom AccentColor is set.
  static const Color _defaultAccentNormal = Color(0xFF0078D4);
  static const Color _defaultAccentDark = Color(0xFF0066B4);
  static const Color _defaultAccentDarker = Color(0xFF005494);
  static const Color _defaultAccentDarkest = Color(0xFF004A83);
  static const Color _defaultAccentLight = Color(0xFF268CDA);
  static const Color _defaultAccentLighter = Color(0xFF4CA0E0);
  static const Color _defaultAccentLightest = Color(0xFF60ABE4);

  /// Compile-time constant Light mode tokens derived from WinUI 3
  /// Common_themeresources_any.xaml ([ResourceDictionary x:Key="Light"]).
  static const FluentColorTokens light = FluentColorTokens(
    // 1. Neutral Backgrounds (19)
    neutralBackground1: WinUI3Globals.lightSolidBackgroundFillColorQuarternary,
    neutralBackground1Hover: WinUI3Globals.lightControlFillColorSecondary,
    neutralBackground1Pressed: WinUI3Globals.lightControlFillColorTertiary,
    neutralBackground1Selected: WinUI3Globals.lightControlFillColorQuarternary,
    neutralBackground2: WinUI3Globals.lightSolidBackgroundFillColorBase,
    neutralBackground2Hover: WinUI3Globals.lightControlAltFillColorSecondary,
    neutralBackground2Pressed: WinUI3Globals.lightControlAltFillColorTertiary,
    neutralBackground2Selected:
        WinUI3Globals.lightControlAltFillColorQuarternary,
    neutralBackground3: WinUI3Globals.lightSolidBackgroundFillColorSecondary,
    neutralBackground3Hover: WinUI3Globals.lightSolidBackgroundFillColorBase,
    neutralBackground3Pressed:
        WinUI3Globals.lightSolidBackgroundFillColorBaseAlt,
    neutralBackground3Selected:
        WinUI3Globals.lightSolidBackgroundFillColorTertiary,
    neutralBackground4: WinUI3Globals.lightSolidBackgroundFillColorBaseAlt,
    neutralBackground5: WinUI3Globals.lightSolidBackgroundFillColorTertiary,
    neutralBackground6: WinUI3Globals.lightSolidBackgroundFillColorQuinary,
    neutralBackgroundDisabled: WinUI3Globals.lightControlFillColorDisabled,
    neutralBackgroundInverted: WinUI3Globals.darkSolidBackgroundFillColorBase,
    stencilBackground1: WinUI3Globals.lightControlAltFillColorTertiary,
    stencilBackground2: WinUI3Globals.lightControlAltFillColorSecondary,
    // 2. Subtle & Control Interaction Fills (10)
    subtleBackground: WinUI3Globals.lightSubtleFillColorTransparent,
    subtleBackgroundHover: WinUI3Globals.lightSubtleFillColorSecondary,
    subtleBackgroundPressed: WinUI3Globals.lightSubtleFillColorTertiary,
    subtleBackgroundSelected: WinUI3Globals.lightSubtleFillColorSecondary,
    subtleBackgroundDisabled: WinUI3Globals.lightSubtleFillColorDisabled,
    controlFillDefault: WinUI3Globals.lightControlFillColorDefault,
    controlFillSecondary: WinUI3Globals.lightControlFillColorSecondary,
    controlFillTertiary: WinUI3Globals.lightControlFillColorTertiary,
    controlFillInputActive: WinUI3Globals.lightControlFillColorInputActive,
    scrollbarOverlay: WinUI3Globals.lightControlStrongFillColorDefault,
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    surfaceCardDefault: WinUI3Globals.lightCardBackgroundFillColorDefault,
    surfaceCardSecondary: WinUI3Globals.lightCardBackgroundFillColorSecondary,
    surfaceCardTertiary: WinUI3Globals.lightCardBackgroundFillColorTertiary,
    surfaceLayerDefault: WinUI3Globals.lightLayerFillColorDefault,
    surfaceLayerAlt: WinUI3Globals.lightLayerFillColorAlt,
    smokeBackground: WinUI3Globals.lightSmokeFillColorDefault,
    // 4. Foregrounds & Text Hierarchy (14)
    neutralForeground1: WinUI3Globals.lightTextFillColorPrimary,
    neutralForeground1Hover: WinUI3Globals.lightTextFillColorPrimary,
    neutralForeground1Pressed: WinUI3Globals.lightTextFillColorSecondary,
    neutralForeground1Selected: WinUI3Globals.lightTextFillColorPrimary,
    neutralForeground2: WinUI3Globals.lightTextFillColorSecondary,
    neutralForeground2Hover: WinUI3Globals.lightTextFillColorPrimary,
    neutralForeground2Pressed: WinUI3Globals.lightTextFillColorSecondary,
    neutralForeground2Selected: WinUI3Globals.lightTextFillColorPrimary,
    neutralForeground3: WinUI3Globals.lightTextFillColorTertiary,
    neutralForeground4: WinUI3Globals.lightTextFillColorTertiary,
    neutralForegroundDisabled: WinUI3Globals.lightTextFillColorDisabled,
    neutralForegroundInverted: WinUI3Globals.lightTextFillColorInverse,
    neutralForegroundOnBrand: WinUI3Globals.lightTextOnAccentFillColorPrimary,
    neutralForegroundOnBrandSecondary:
        WinUI3Globals.lightTextOnAccentFillColorSecondary,
    // 5. Brand, Compound Brand & Inverted Brand Slots (22)
    // WinUI 3 Light uses SystemAccentColorDark1 (_defaultAccentDark) for
    // primary fills (0.9 hover, 0.8 pressed) and Dark2/Dark3 for accent text.
    brandBackground: _defaultAccentDark,
    brandBackgroundHover: Color(0xE60066B4),
    brandBackgroundPressed: Color(0xCC0066B4),
    brandBackgroundSelected: _defaultAccentDarker,
    brandBackgroundDisabled: WinUI3Globals.lightAccentFillColorDisabled,
    brandBackground2: Color(0x1A0078D4),
    brandBackground2Hover: Color(0x260078D4),
    brandBackground2Pressed: Color(0x330078D4),
    brandBackgroundInverted: WinUI3Globals.lightControlSolidFillColorDefault,
    brandForegroundInverted: _defaultAccentLighter,
    brandForeground1: _defaultAccentDarker,
    brandForeground2: _defaultAccentDarkest,
    brandForegroundLink: _defaultAccentDarker,
    brandForegroundLinkHover: _defaultAccentDarkest,
    brandForegroundLinkPressed: _defaultAccentDark,
    brandStroke1: _defaultAccentDark,
    brandStroke2: _defaultAccentLighter,
    compoundBrandBackground: _defaultAccentDark,
    compoundBrandBackgroundHover: Color(0xE60066B4),
    compoundBrandBackgroundPressed: Color(0xCC0066B4),
    compoundBrandForeground: _defaultAccentDarker,
    compoundBrandStroke: _defaultAccentDark,
    // 6. Strokes, Dividers & Focus Rings (12)
    neutralStroke1: WinUI3Globals.lightControlStrokeColorDefault,
    neutralStroke1Hover: WinUI3Globals.lightControlStrokeColorSecondary,
    neutralStroke1Pressed: WinUI3Globals.lightControlStrokeColorDefault,
    neutralStroke1Selected: _defaultAccentDark,
    neutralStroke2: WinUI3Globals.lightCardStrokeColorDefault,
    neutralStroke3: WinUI3Globals.lightCardStrokeColorDefaultSolid,
    neutralStrokeAccessible: WinUI3Globals.lightControlStrongStrokeColorDefault,
    neutralStrokeDisabled: WinUI3Globals.lightControlStrongStrokeColorDisabled,
    dividerStroke: WinUI3Globals.lightDividerStrokeColorDefault,
    controlElevationBorder: WinUI3Globals.lightControlStrokeColorSecondary,
    focusStrokeOuter: WinUI3Globals.lightFocusStrokeColorOuter,
    focusStrokeInner: WinUI3Globals.lightFocusStrokeColorInner,
    // 7. Semantic Status Tokens (16 — from SystemFillColor*)
    statusSuccessBackground1:
        WinUI3Globals.lightSystemFillColorSuccessBackground,
    statusSuccessBackground2: WinUI3Globals.lightSystemFillColorSuccess,
    statusSuccessForeground1: WinUI3Globals.lightSystemFillColorSuccess,
    statusSuccessBorder1: WinUI3Globals.lightSystemFillColorSuccess,
    statusWarningBackground1:
        WinUI3Globals.lightSystemFillColorCautionBackground,
    statusWarningBackground2: WinUI3Globals.lightSystemFillColorCaution,
    statusWarningForeground1: WinUI3Globals.lightSystemFillColorCaution,
    statusWarningBorder1: WinUI3Globals.lightSystemFillColorCaution,
    statusDangerBackground1:
        WinUI3Globals.lightSystemFillColorCriticalBackground,
    statusDangerBackground2: WinUI3Globals.lightSystemFillColorCritical,
    statusDangerForeground1: WinUI3Globals.lightSystemFillColorCritical,
    statusDangerBorder1: WinUI3Globals.lightSystemFillColorCritical,
    statusInfoBackground1: WinUI3Globals.lightSystemFillColorNeutralBackground,
    statusInfoBackground2:
        WinUI3Globals.lightSystemFillColorSolidNeutralBackground,
    statusInfoForeground1: WinUI3Globals.lightSystemFillColorNeutral,
    statusInfoBorder1: WinUI3Globals.lightSystemFillColorSolidNeutral,
    // 8. Expressive Ambient Glows (2)
    ambientGlowPrimary: Color(0x00000000),
    ambientGlowSecondary: Color(0x00000000),
  );

  /// Compile-time constant Dark mode tokens derived from WinUI 3
  /// Common_themeresources_any.xaml ([ResourceDictionary x:Key="Default"]).
  static const FluentColorTokens dark = FluentColorTokens(
    // 1. Neutral Backgrounds (19)
    neutralBackground1: WinUI3Globals.darkSolidBackgroundFillColorQuarternary,
    neutralBackground1Hover: WinUI3Globals.darkControlFillColorSecondary,
    neutralBackground1Pressed: WinUI3Globals.darkControlFillColorTertiary,
    neutralBackground1Selected: WinUI3Globals.darkControlFillColorQuarternary,
    neutralBackground2: WinUI3Globals.darkSolidBackgroundFillColorBase,
    neutralBackground2Hover: WinUI3Globals.darkControlAltFillColorSecondary,
    neutralBackground2Pressed: WinUI3Globals.darkControlAltFillColorTertiary,
    neutralBackground2Selected:
        WinUI3Globals.darkControlAltFillColorQuarternary,
    neutralBackground3: WinUI3Globals.darkSolidBackgroundFillColorSecondary,
    neutralBackground3Hover: WinUI3Globals.darkSolidBackgroundFillColorBase,
    neutralBackground3Pressed:
        WinUI3Globals.darkSolidBackgroundFillColorBaseAlt,
    neutralBackground3Selected:
        WinUI3Globals.darkSolidBackgroundFillColorTertiary,
    neutralBackground4: WinUI3Globals.darkSolidBackgroundFillColorBaseAlt,
    neutralBackground5: WinUI3Globals.darkSolidBackgroundFillColorTertiary,
    neutralBackground6: WinUI3Globals.darkSolidBackgroundFillColorQuinary,
    neutralBackgroundDisabled: WinUI3Globals.darkControlFillColorDisabled,
    neutralBackgroundInverted: WinUI3Globals.lightSolidBackgroundFillColorBase,
    stencilBackground1: WinUI3Globals.darkControlAltFillColorTertiary,
    stencilBackground2: WinUI3Globals.darkControlAltFillColorSecondary,
    // 2. Subtle & Control Interaction Fills (10)
    subtleBackground: WinUI3Globals.darkSubtleFillColorTransparent,
    subtleBackgroundHover: WinUI3Globals.darkSubtleFillColorSecondary,
    subtleBackgroundPressed: WinUI3Globals.darkSubtleFillColorTertiary,
    subtleBackgroundSelected: WinUI3Globals.darkSubtleFillColorSecondary,
    subtleBackgroundDisabled: WinUI3Globals.darkSubtleFillColorDisabled,
    controlFillDefault: WinUI3Globals.darkControlFillColorDefault,
    controlFillSecondary: WinUI3Globals.darkControlFillColorSecondary,
    controlFillTertiary: WinUI3Globals.darkControlFillColorTertiary,
    controlFillInputActive: WinUI3Globals.darkControlFillColorInputActive,
    scrollbarOverlay: WinUI3Globals.darkControlStrongFillColorDefault,
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    surfaceCardDefault: WinUI3Globals.darkCardBackgroundFillColorDefault,
    surfaceCardSecondary: WinUI3Globals.darkCardBackgroundFillColorSecondary,
    surfaceCardTertiary: WinUI3Globals.darkCardBackgroundFillColorTertiary,
    surfaceLayerDefault: WinUI3Globals.darkLayerFillColorDefault,
    surfaceLayerAlt: WinUI3Globals.darkLayerFillColorAlt,
    smokeBackground: WinUI3Globals.darkSmokeFillColorDefault,
    // 4. Foregrounds & Text Hierarchy (14)
    neutralForeground1: WinUI3Globals.darkTextFillColorPrimary,
    neutralForeground1Hover: WinUI3Globals.darkTextFillColorPrimary,
    neutralForeground1Pressed: WinUI3Globals.darkTextFillColorSecondary,
    neutralForeground1Selected: WinUI3Globals.darkTextFillColorPrimary,
    neutralForeground2: WinUI3Globals.darkTextFillColorSecondary,
    neutralForeground2Hover: WinUI3Globals.darkTextFillColorPrimary,
    neutralForeground2Pressed: WinUI3Globals.darkTextFillColorSecondary,
    neutralForeground2Selected: WinUI3Globals.darkTextFillColorPrimary,
    neutralForeground3: WinUI3Globals.darkTextFillColorTertiary,
    neutralForeground4: WinUI3Globals.darkTextFillColorTertiary,
    neutralForegroundDisabled: WinUI3Globals.darkTextFillColorDisabled,
    neutralForegroundInverted: WinUI3Globals.darkTextFillColorInverse,
    neutralForegroundOnBrand: WinUI3Globals.darkTextOnAccentFillColorPrimary,
    neutralForegroundOnBrandSecondary:
        WinUI3Globals.darkTextOnAccentFillColorSecondary,
    // 5. Brand, Compound Brand & Inverted Brand Slots (22)
    // WinUI 3 Dark uses SystemAccentColorLight2 (_defaultAccentLighter) for
    // primary fills (0.9 hover, 0.8 pressed) and Light3 for accent text.
    brandBackground: _defaultAccentLighter,
    brandBackgroundHover: Color(0xE64CA0E0),
    brandBackgroundPressed: Color(0xCC4CA0E0),
    brandBackgroundSelected: _defaultAccentLight,
    brandBackgroundDisabled: WinUI3Globals.darkAccentFillColorDisabled,
    brandBackground2: Color(0x264CA0E0),
    brandBackground2Hover: Color(0x334CA0E0),
    brandBackground2Pressed: Color(0x1A4CA0E0),
    brandBackgroundInverted: WinUI3Globals.darkControlSolidFillColorDefault,
    brandForegroundInverted: _defaultAccentDark,
    brandForeground1: _defaultAccentLightest,
    brandForeground2: _defaultAccentLighter,
    brandForegroundLink: _defaultAccentLightest,
    brandForegroundLinkHover: _defaultAccentLightest,
    brandForegroundLinkPressed: _defaultAccentLighter,
    brandStroke1: _defaultAccentLighter,
    brandStroke2: _defaultAccentDarker,
    compoundBrandBackground: _defaultAccentLighter,
    compoundBrandBackgroundHover: Color(0xE64CA0E0),
    compoundBrandBackgroundPressed: Color(0xCC4CA0E0),
    compoundBrandForeground: _defaultAccentLightest,
    compoundBrandStroke: _defaultAccentLighter,
    // 6. Strokes, Dividers & Focus Rings (12)
    neutralStroke1: WinUI3Globals.darkControlStrokeColorDefault,
    neutralStroke1Hover: WinUI3Globals.darkControlStrokeColorSecondary,
    neutralStroke1Pressed: WinUI3Globals.darkControlStrokeColorDefault,
    neutralStroke1Selected: _defaultAccentLighter,
    neutralStroke2: WinUI3Globals.darkCardStrokeColorDefault,
    neutralStroke3: WinUI3Globals.darkCardStrokeColorDefaultSolid,
    neutralStrokeAccessible: WinUI3Globals.darkControlStrongStrokeColorDefault,
    neutralStrokeDisabled: WinUI3Globals.darkControlStrongStrokeColorDisabled,
    dividerStroke: WinUI3Globals.darkDividerStrokeColorDefault,
    controlElevationBorder: WinUI3Globals.darkControlStrokeColorSecondary,
    focusStrokeOuter: WinUI3Globals.darkFocusStrokeColorOuter,
    focusStrokeInner: WinUI3Globals.darkFocusStrokeColorInner,
    // 7. Semantic Status Tokens (16 — from SystemFillColor*)
    statusSuccessBackground1:
        WinUI3Globals.darkSystemFillColorSuccessBackground,
    statusSuccessBackground2: WinUI3Globals.darkSystemFillColorSuccess,
    statusSuccessForeground1: WinUI3Globals.darkSystemFillColorSuccess,
    statusSuccessBorder1: WinUI3Globals.darkSystemFillColorSuccess,
    statusWarningBackground1:
        WinUI3Globals.darkSystemFillColorCautionBackground,
    statusWarningBackground2: WinUI3Globals.darkSystemFillColorCaution,
    statusWarningForeground1: WinUI3Globals.darkSystemFillColorCaution,
    statusWarningBorder1: WinUI3Globals.darkSystemFillColorCaution,
    statusDangerBackground1:
        WinUI3Globals.darkSystemFillColorCriticalBackground,
    statusDangerBackground2: WinUI3Globals.darkSystemFillColorCritical,
    statusDangerForeground1: WinUI3Globals.darkSystemFillColorCritical,
    statusDangerBorder1: WinUI3Globals.darkSystemFillColorCritical,
    statusInfoBackground1: WinUI3Globals.darkSystemFillColorNeutralBackground,
    statusInfoBackground2:
        WinUI3Globals.darkSystemFillColorSolidNeutralBackground,
    statusInfoForeground1: WinUI3Globals.darkSystemFillColorNeutral,
    statusInfoBorder1: WinUI3Globals.darkSystemFillColorSolidNeutral,
    // 8. Expressive Ambient Glows (2)
    ambientGlowPrimary: Color(0x00000000),
    ambientGlowSecondary: Color(0x00000000),
  );

  /// Compile-time constant High Contrast mode tokens matching Windows
  /// High Contrast system slots ([ResourceDictionary x:Key="HighContrast"]).
  static const FluentColorTokens highContrast = FluentColorTokens(
    // 1. Neutral Backgrounds (19)
    neutralBackground1: Color(0xFF000000),
    neutralBackground1Hover: Color(0xFF1AEBFF),
    neutralBackground1Pressed: Color(0xFF1AEBFF),
    neutralBackground1Selected: Color(0xFF1AEBFF),
    neutralBackground2: Color(0xFF000000),
    neutralBackground2Hover: Color(0xFF1AEBFF),
    neutralBackground2Pressed: Color(0xFF1AEBFF),
    neutralBackground2Selected: Color(0xFF1AEBFF),
    neutralBackground3: Color(0xFF000000),
    neutralBackground3Hover: Color(0xFF1AEBFF),
    neutralBackground3Pressed: Color(0xFF1AEBFF),
    neutralBackground3Selected: Color(0xFF1AEBFF),
    neutralBackground4: Color(0xFF000000),
    neutralBackground5: Color(0xFF000000),
    neutralBackground6: Color(0xFF000000),
    neutralBackgroundDisabled: Color(0xFF000000),
    neutralBackgroundInverted: Color(0xFFFFFFFF),
    stencilBackground1: Color(0xFF000000),
    stencilBackground2: Color(0xFF000000),
    // 2. Subtle & Control Interaction Fills (10)
    subtleBackground: WinUI3Globals.systemControlTransparentColor,
    subtleBackgroundHover: Color(0xFF1AEBFF),
    subtleBackgroundPressed: Color(0xFF1AEBFF),
    subtleBackgroundSelected: Color(0xFF1AEBFF),
    subtleBackgroundDisabled: WinUI3Globals.systemControlTransparentColor,
    controlFillDefault: Color(0xFF000000),
    controlFillSecondary: Color(0xFF1AEBFF),
    controlFillTertiary: Color(0xFF1AEBFF),
    controlFillInputActive: Color(0xFF000000),
    scrollbarOverlay: Color(0xFFFFFFFF),
    // 3. Layered Cards, Acrylic/Mica Surfaces & Smoke Overlay (6)
    surfaceCardDefault: Color(0xFF000000),
    surfaceCardSecondary: Color(0xFF000000),
    surfaceCardTertiary: Color(0xFF000000),
    surfaceLayerDefault: Color(0xFF000000),
    surfaceLayerAlt: Color(0xFF000000),
    smokeBackground: Color(0xCC000000),
    // 4. Foregrounds & Text Hierarchy (14)
    neutralForeground1: Color(0xFFFFFFFF),
    neutralForeground1Hover: Color(0xFF000000),
    neutralForeground1Pressed: Color(0xFF000000),
    neutralForeground1Selected: Color(0xFF000000),
    neutralForeground2: Color(0xFFFFFFFF),
    neutralForeground2Hover: Color(0xFF000000),
    neutralForeground2Pressed: Color(0xFF000000),
    neutralForeground2Selected: Color(0xFF000000),
    neutralForeground3: Color(0xFFFFFFFF),
    neutralForeground4: Color(0xFFFFFFFF),
    neutralForegroundDisabled: Color(0xFF3FF23F),
    neutralForegroundInverted: Color(0xFF000000),
    neutralForegroundOnBrand: Color(0xFF000000),
    neutralForegroundOnBrandSecondary: Color(0xFF000000),
    // 5. Brand, Compound Brand & Inverted Brand Slots (22)
    brandBackground: Color(0xFFFFFFFF),
    brandBackgroundHover: Color(0xFF1AEBFF),
    brandBackgroundPressed: Color(0xFF1AEBFF),
    brandBackgroundSelected: Color(0xFF1AEBFF),
    brandBackgroundDisabled: Color(0xFF000000),
    brandBackground2: Color(0xFF000000),
    brandBackground2Hover: Color(0xFF1AEBFF),
    brandBackground2Pressed: Color(0xFF1AEBFF),
    brandBackgroundInverted: Color(0xFFFFFFFF),
    brandForegroundInverted: Color(0xFF000000),
    brandForeground1: Color(0xFFFFFF00),
    brandForeground2: Color(0xFFFFFF00),
    brandForegroundLink: Color(0xFFFFFF00),
    brandForegroundLinkHover: Color(0xFFFFFF00),
    brandForegroundLinkPressed: Color(0xFFFFFF00),
    brandStroke1: Color(0xFFFFFFFF),
    brandStroke2: Color(0xFFFFFFFF),
    compoundBrandBackground: Color(0xFF1AEBFF),
    compoundBrandBackgroundHover: Color(0xFF1AEBFF),
    compoundBrandBackgroundPressed: Color(0xFF1AEBFF),
    compoundBrandForeground: Color(0xFF1AEBFF),
    compoundBrandStroke: Color(0xFF1AEBFF),
    // 6. Strokes, Dividers & Focus Rings (12)
    neutralStroke1: Color(0xFFFFFFFF),
    neutralStroke1Hover: Color(0xFF1AEBFF),
    neutralStroke1Pressed: Color(0xFF1AEBFF),
    neutralStroke1Selected: Color(0xFF1AEBFF),
    neutralStroke2: Color(0xFFFFFFFF),
    neutralStroke3: Color(0xFFFFFFFF),
    neutralStrokeAccessible: Color(0xFFFFFFFF),
    neutralStrokeDisabled: Color(0xFF3FF23F),
    dividerStroke: Color(0xFFFFFFFF),
    controlElevationBorder: Color(0xFFFFFFFF),
    focusStrokeOuter: Color(0xFFFFFFFF),
    focusStrokeInner: Color(0xFF000000),
    // 7. Semantic Status Tokens (16)
    statusSuccessBackground1: Color(0xFF000000),
    statusSuccessBackground2: Color(0xFF3FF23F),
    statusSuccessForeground1: Color(0xFF3FF23F),
    statusSuccessBorder1: Color(0xFFFFFFFF),
    statusWarningBackground1: Color(0xFF000000),
    statusWarningBackground2: Color(0xFFFFFF00),
    statusWarningForeground1: Color(0xFFFFFF00),
    statusWarningBorder1: Color(0xFFFFFFFF),
    statusDangerBackground1: Color(0xFF000000),
    statusDangerBackground2: Color(0xFF1AEBFF),
    statusDangerForeground1: Color(0xFF1AEBFF),
    statusDangerBorder1: Color(0xFFFFFFFF),
    statusInfoBackground1: Color(0xFF000000),
    statusInfoBackground2: Color(0xFFFFFFFF),
    statusInfoForeground1: Color(0xFFFFFFFF),
    statusInfoBorder1: Color(0xFFFFFFFF),
    // 8. Expressive Ambient Glows (2)
    ambientGlowPrimary: Color(0x00000000),
    ambientGlowSecondary: Color(0x00000000),
  );

  /// Resolves [FluentColorTokens] for WinUI 3.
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
      // Matches WinUI 3 Common_themeresources_any.xaml accent brush rules:
      // Light -> SystemAccentColorDark1 (default), Dark2/Dark3 (text)
      // Dark  -> SystemAccentColorLight2 (default), Light3 (text)
      final accentFill = accentColor.defaultBrushFor(brightness);
      final accentFillHover = accentColor.secondaryBrushFor(brightness);
      final accentFillPressed = accentColor.tertiaryBrushFor(brightness);
      final accentText = isLight ? accentColor.darker : accentColor.lightest;
      final accentTextSecondary = isLight
          ? accentColor.darkest
          : accentColor.lighter;
      resolved = resolved.copyWith(
        brandBackground: accentFill,
        brandBackgroundHover: accentFillHover,
        brandBackgroundPressed: accentFillPressed,
        brandBackgroundSelected: isLight
            ? accentColor.darker
            : accentColor.light,
        brandBackground2: accentColor.normal.withValues(
          alpha: isLight ? 0.10 : 0.15,
        ),
        brandBackground2Hover: accentColor.normal.withValues(
          alpha: isLight ? 0.15 : 0.20,
        ),
        brandBackground2Pressed: accentColor.normal.withValues(
          alpha: isLight ? 0.20 : 0.10,
        ),
        brandForegroundInverted: isLight
            ? accentColor.lighter
            : accentColor.dark,
        brandForeground1: accentText,
        brandForeground2: accentTextSecondary,
        brandForegroundLink: accentText,
        brandForegroundLinkHover: accentTextSecondary,
        brandForegroundLinkPressed: accentFill,
        brandStroke1: accentFill,
        brandStroke2: isLight ? accentColor.lighter : accentColor.darker,
        compoundBrandBackground: accentFill,
        compoundBrandBackgroundHover: accentFillHover,
        compoundBrandBackgroundPressed: accentFillPressed,
        compoundBrandForeground: accentText,
        compoundBrandStroke: accentFill,
        neutralStroke1Selected: accentFill,
      );
    }
    if (tintAmount > 0.0) {
      final tint =
          neutralTintColor ?? accentColor?.normal ?? _defaultAccentNormal;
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
