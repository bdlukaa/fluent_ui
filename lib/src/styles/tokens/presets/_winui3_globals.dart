// ignore_for_file: unused_field
import 'dart:ui' show Color;

/// WinUI 3 global color literals converted from Microsoft's
/// controls/dev/CommonStyles/Common_themeresources.xaml &
/// Common_themeresources_any.xaml.
///
/// Library-private (_) so widget authors consume semantic Tier 3 tokens
/// (FluentColorTokens) rather than hardcoding raw ARGB values.
abstract final class _WinUI3Globals {
  // ── 1. Shared Transparent & Motion Reference Constants ──────────────────────
  static const Color systemControlTransparentColor = Color(0x00000000);
  static const String controlFastOutSlowInKeySpline = '0,0,0,1';
  static const Duration controlNormalAnimationDuration = Duration(
    milliseconds: 250,
  );
  static const Duration controlFastAnimationDuration = Duration(
    milliseconds: 167,
  );
  static const Duration controlFastAnimationAfterDuration = Duration(
    milliseconds: 168,
  );
  static const Duration controlFasterAnimationDuration = Duration(
    milliseconds: 83,
  );
  // ── 2. Dark (Default) Text & On-Accent Fills ──────────────────────────────
  static const Color darkTextFillColorPrimary = Color(0xFFFFFFFF);
  static const Color darkTextFillColorSecondary = Color(0xC5FFFFFF);
  static const Color darkTextFillColorTertiary = Color(0x87FFFFFF);
  static const Color darkTextFillColorDisabled = Color(0x5DFFFFFF);
  static const Color darkTextFillColorInverse = Color(0xE4000000);
  static const Color darkAccentTextFillColorDisabled = Color(0x5DFFFFFF);
  static const Color darkTextOnAccentFillColorSelectedText = Color(0xFFFFFFFF);
  static const Color darkTextOnAccentFillColorPrimary = Color(0xFF000000);
  static const Color darkTextOnAccentFillColorSecondary = Color(0x80000000);
  static const Color darkTextOnAccentFillColorDisabled = Color(0x87FFFFFF);
  // ── 3. Dark (Default) Control, Subtle, Alt & On-Image Fills ───────────────
  static const Color darkControlFillColorDefault = Color(0x0FFFFFFF);
  static const Color darkControlFillColorSecondary = Color(0x15FFFFFF);
  static const Color darkControlFillColorTertiary = Color(0x08FFFFFF);
  static const Color darkControlFillColorQuarternary = Color(0x0FFFFFFF);
  static const Color darkControlFillColorDisabled = Color(0x0BFFFFFF);
  static const Color darkControlFillColorTransparent = Color(0x00FFFFFF);
  static const Color darkControlFillColorInputActive = Color(0xB31E1E1E);
  static const Color darkControlStrongFillColorDefault = Color(0x8BFFFFFF);
  static const Color darkControlStrongFillColorDisabled = Color(0x3FFFFFFF);
  static const Color darkControlSolidFillColorDefault = Color(0xFF454545);
  static const Color darkSubtleFillColorTransparent = Color(0x00FFFFFF);
  static const Color darkSubtleFillColorSecondary = Color(0x0FFFFFFF);
  static const Color darkSubtleFillColorTertiary = Color(0x0AFFFFFF);
  static const Color darkSubtleFillColorDisabled = Color(0x00FFFFFF);
  static const Color darkControlAltFillColorTransparent = Color(0x00FFFFFF);
  static const Color darkControlAltFillColorSecondary = Color(0x19000000);
  static const Color darkControlAltFillColorTertiary = Color(0x0BFFFFFF);
  static const Color darkControlAltFillColorQuarternary = Color(0x12FFFFFF);
  static const Color darkControlAltFillColorDisabled = Color(0x00FFFFFF);
  static const Color darkControlOnImageFillColorDefault = Color(0xB31C1C1C);
  static const Color darkControlOnImageFillColorSecondary = Color(0xFF1A1A1A);
  static const Color darkControlOnImageFillColorTertiary = Color(0xFF131313);
  static const Color darkControlOnImageFillColorDisabled = Color(0xFF1E1E1E);
  static const Color darkAccentFillColorDisabled = Color(0x28FFFFFF);
  // ── 4. Dark (Default) Strokes, Cards, Layers, Solid & Status Fills ────────
  static const Color darkControlStrokeColorDefault = Color(0x12FFFFFF);
  static const Color darkControlStrokeColorSecondary = Color(0x18FFFFFF);
  static const Color darkControlStrokeColorOnAccentDefault = Color(0x14FFFFFF);
  static const Color darkControlStrokeColorOnAccentSecondary = Color(
    0x23000000,
  );
  static const Color darkControlStrokeColorOnAccentTertiary = Color(0x37000000);
  static const Color darkControlStrokeColorOnAccentDisabled = Color(0x33000000);
  static const Color darkControlStrokeColorForStrongFillWhenOnImage = Color(
    0x6B000000,
  );
  static const Color darkCardStrokeColorDefault = Color(0x19000000);
  static const Color darkCardStrokeColorDefaultSolid = Color(0xFF1C1C1C);
  static const Color darkControlStrongStrokeColorDefault = Color(0x8BFFFFFF);
  static const Color darkControlStrongStrokeColorDisabled = Color(0x28FFFFFF);
  static const Color darkSurfaceStrokeColorDefault = Color(0x66757575);
  static const Color darkSurfaceStrokeColorFlyout = Color(0x33000000);
  static const Color darkSurfaceStrokeColorInverse = Color(0x0F000000);
  static const Color darkDividerStrokeColorDefault = Color(0x15FFFFFF);
  static const Color darkFocusStrokeColorOuter = Color(0xFFFFFFFF);
  static const Color darkFocusStrokeColorInner = Color(0xB3000000);
  static const Color darkCardBackgroundFillColorDefault = Color(0x0DFFFFFF);
  static const Color darkCardBackgroundFillColorSecondary = Color(0x08FFFFFF);
  static const Color darkCardBackgroundFillColorTertiary = Color(0x12FFFFFF);
  static const Color darkCardBackgroundFillColorOnThinAcrylicDefault = Color(
    0xA6000000,
  );
  static const Color darkCardBackgroundFillColorOnThinAcrylicSecondary = Color(
    0x86000000,
  );
  static const Color darkLayerOnThinAcrylicFillColorDefault = Color(0x09FFFFFF);
  static const Color darkSmokeFillColorDefault = Color(0x4D000000);
  static const Color darkLayerFillColorDefault = Color(0x4C3A3A3A);
  static const Color darkLayerFillColorAlt = Color(0x0DFFFFFF);
  static const Color darkLayerOnAcrylicFillColorDefault = Color(0x09FFFFFF);
  static const Color darkLayerOnAccentAcrylicFillColorDefault = Color(
    0x09FFFFFF,
  );
  static const Color darkLayerOnMicaBaseAltFillColorDefault = Color(0x733A3A3A);
  static const Color darkLayerOnMicaBaseAltFillColorSecondary = Color(
    0x0FFFFFFF,
  );
  static const Color darkLayerOnMicaBaseAltFillColorTertiary = Color(
    0xFF2C2C2C,
  );
  static const Color darkLayerOnMicaBaseAltFillColorTransparent = Color(
    0x00FFFFFF,
  );
  static const Color darkSolidBackgroundFillColorBase = Color(0xFF202020);
  static const Color darkSolidBackgroundFillColorSecondary = Color(0xFF1C1C1C);
  static const Color darkSolidBackgroundFillColorTertiary = Color(0xFF282828);
  static const Color darkSolidBackgroundFillColorQuarternary = Color(
    0xFF2C2C2C,
  );
  static const Color darkSolidBackgroundFillColorQuinary = Color(0xFF333333);
  static const Color darkSolidBackgroundFillColorSenary = Color(0xFF373737);
  static const Color darkSolidBackgroundFillColorTransparent = Color(
    0x00202020,
  );
  static const Color darkSolidBackgroundFillColorBaseAlt = Color(0xFF0A0A0A);
  static const Color darkSystemFillColorSuccess = Color(0xFF6CCB5F);
  static const Color darkSystemFillColorCaution = Color(0xFFFCE100);
  static const Color darkSystemFillColorCritical = Color(0xFFFF99A4);
  static const Color darkSystemFillColorNeutral = Color(0x8BFFFFFF);
  static const Color darkSystemFillColorSolidNeutral = Color(0xFF9D9D9D);
  static const Color darkSystemFillColorAttentionBackground = Color(0x08FFFFFF);
  static const Color darkSystemFillColorSuccessBackground = Color(0xFF393D1B);
  static const Color darkSystemFillColorCautionBackground = Color(0xFF433519);
  static const Color darkSystemFillColorCriticalBackground = Color(0xFF442726);
  static const Color darkSystemFillColorNeutralBackground = Color(0x08FFFFFF);
  static const Color darkSystemFillColorSolidAttentionBackground = Color(
    0xFF2E2E2E,
  );
  static const Color darkSystemFillColorSolidNeutralBackground = Color(
    0xFF2E2E2E,
  );
  // ── 5. Light (Light) Text & On-Accent Fills ───────────────────────────────
  static const Color lightTextFillColorPrimary = Color(0xE4000000);
  static const Color lightTextFillColorSecondary = Color(0x9E000000);
  static const Color lightTextFillColorTertiary = Color(0x72000000);
  static const Color lightTextFillColorDisabled = Color(0x5C000000);
  static const Color lightTextFillColorInverse = Color(0xFFFFFFFF);
  static const Color lightAccentTextFillColorDisabled = Color(0x5C000000);
  static const Color lightTextOnAccentFillColorSelectedText = Color(0xFFFFFFFF);
  static const Color lightTextOnAccentFillColorPrimary = Color(0xFFFFFFFF);
  static const Color lightTextOnAccentFillColorSecondary = Color(0xB3FFFFFF);
  static const Color lightTextOnAccentFillColorDisabled = Color(0xFFFFFFFF);
  // ── 6. Light (Light) Control, Subtle, Alt & On-Image Fills ────────────────
  static const Color lightControlFillColorDefault = Color(0xB3FFFFFF);
  static const Color lightControlFillColorSecondary = Color(0x80F9F9F9);
  static const Color lightControlFillColorTertiary = Color(0x4DF9F9F9);
  static const Color lightControlFillColorQuarternary = Color(0xC2F3F3F3);
  static const Color lightControlFillColorDisabled = Color(0x4DF9F9F9);
  static const Color lightControlFillColorTransparent = Color(0x00FFFFFF);
  static const Color lightControlFillColorInputActive = Color(0xFFFFFFFF);
  static const Color lightControlStrongFillColorDefault = Color(0x72000000);
  static const Color lightControlStrongFillColorDisabled = Color(0x51000000);
  static const Color lightControlSolidFillColorDefault = Color(0xFFFFFFFF);
  static const Color lightSubtleFillColorTransparent = Color(0x00FFFFFF);
  static const Color lightSubtleFillColorSecondary = Color(0x09000000);
  static const Color lightSubtleFillColorTertiary = Color(0x06000000);
  static const Color lightSubtleFillColorDisabled = Color(0x00FFFFFF);
  static const Color lightControlAltFillColorTransparent = Color(0x00FFFFFF);
  static const Color lightControlAltFillColorSecondary = Color(0x06000000);
  static const Color lightControlAltFillColorTertiary = Color(0x0F000000);
  static const Color lightControlAltFillColorQuarternary = Color(0x18000000);
  static const Color lightControlAltFillColorDisabled = Color(0x00FFFFFF);
  static const Color lightControlOnImageFillColorDefault = Color(0xC9FFFFFF);
  static const Color lightControlOnImageFillColorSecondary = Color(0xFFF3F3F3);
  static const Color lightControlOnImageFillColorTertiary = Color(0xFFEBEBEB);
  static const Color lightControlOnImageFillColorDisabled = Color(0x00FFFFFF);
  static const Color lightAccentFillColorDisabled = Color(0x37000000);
  // ── 7. Light (Light) Strokes, Cards, Layers, Solid & Status Fills ─────────
  static const Color lightControlStrokeColorDefault = Color(0x0F000000);
  static const Color lightControlStrokeColorSecondary = Color(0x29000000);
  static const Color lightControlStrokeColorOnAccentDefault = Color(0x14FFFFFF);
  static const Color lightControlStrokeColorOnAccentSecondary = Color(
    0x66000000,
  );
  static const Color lightControlStrokeColorOnAccentTertiary = Color(
    0x37000000,
  );
  static const Color lightControlStrokeColorOnAccentDisabled = Color(
    0x0F000000,
  );
  static const Color lightControlStrokeColorForStrongFillWhenOnImage = Color(
    0x59FFFFFF,
  );
  static const Color lightCardStrokeColorDefault = Color(0x0F000000);
  static const Color lightCardStrokeColorDefaultSolid = Color(0xFFEBEBEB);
  static const Color lightControlStrongStrokeColorDefault = Color(0x72000000);
  static const Color lightControlStrongStrokeColorDisabled = Color(0x37000000);
  static const Color lightSurfaceStrokeColorDefault = Color(0x66757575);
  static const Color lightSurfaceStrokeColorFlyout = Color(0x0F000000);
  static const Color lightSurfaceStrokeColorInverse = Color(0x15FFFFFF);
  static const Color lightDividerStrokeColorDefault = Color(0x0F000000);
  static const Color lightFocusStrokeColorOuter = Color(0xE4000000);
  static const Color lightFocusStrokeColorInner = Color(0xB3FFFFFF);
  static const Color lightCardBackgroundFillColorDefault = Color(0xB3FFFFFF);
  static const Color lightCardBackgroundFillColorSecondary = Color(0x80F6F6F6);
  static const Color lightCardBackgroundFillColorTertiary = Color(0xFFFFFFFF);
  static const Color lightCardBackgroundFillColorOnThinAcrylicDefault = Color(
    0xE6F6F6F6,
  );
  static const Color lightCardBackgroundFillColorOnThinAcrylicSecondary = Color(
    0xF9F9F9,
  );
  static const Color lightLayerOnThinAcrylicFillColorDefault = Color(
    0x40FFFFFF,
  );
  static const Color lightSmokeFillColorDefault = Color(0x4D000000);
  static const Color lightLayerFillColorDefault = Color(0x80FFFFFF);
  static const Color lightLayerFillColorAlt = Color(0xFFFFFFFF);
  static const Color lightLayerOnAcrylicFillColorDefault = Color(0x40FFFFFF);
  static const Color lightLayerOnAccentAcrylicFillColorDefault = Color(
    0x40FFFFFF,
  );
  static const Color lightLayerOnMicaBaseAltFillColorDefault = Color(
    0xB3FFFFFF,
  );
  static const Color lightLayerOnMicaBaseAltFillColorSecondary = Color(
    0x0A000000,
  );
  static const Color lightLayerOnMicaBaseAltFillColorTertiary = Color(
    0xFFF9F9F9,
  );
  static const Color lightLayerOnMicaBaseAltFillColorTransparent = Color(
    0x00000000,
  );
  static const Color lightSolidBackgroundFillColorBase = Color(0xFFF3F3F3);
  static const Color lightSolidBackgroundFillColorSecondary = Color(0xFFEEEEEE);
  static const Color lightSolidBackgroundFillColorTertiary = Color(0xFFF9F9F9);
  static const Color lightSolidBackgroundFillColorQuarternary = Color(
    0xFFFFFFFF,
  );
  static const Color lightSolidBackgroundFillColorQuinary = Color(0xFFFDFDFD);
  static const Color lightSolidBackgroundFillColorSenary = Color(0xFFFFFFFF);
  static const Color lightSolidBackgroundFillColorTransparent = Color(
    0x00F3F3F3,
  );
  static const Color lightSolidBackgroundFillColorBaseAlt = Color(0xFFDADADA);
  static const Color lightSystemFillColorSuccess = Color(0xFF0F7B0F);
  static const Color lightSystemFillColorCaution = Color(0xFF9D5D00);
  static const Color lightSystemFillColorCritical = Color(0xFFC42B1C);
  static const Color lightSystemFillColorNeutral = Color(0x72000000);
  static const Color lightSystemFillColorSolidNeutral = Color(0xFF8A8A8A);
  static const Color lightSystemFillColorAttentionBackground = Color(
    0x80F6F6F6,
  );
  static const Color lightSystemFillColorSuccessBackground = Color(0xFFDFF6DD);
  static const Color lightSystemFillColorCautionBackground = Color(0xFFFFF4CE);
  static const Color lightSystemFillColorCriticalBackground = Color(0xFFFDE7E9);
  static const Color lightSystemFillColorNeutralBackground = Color(0x06000000);
  static const Color lightSystemFillColorSolidAttentionBackground = Color(
    0xFFF7F7F7,
  );
  static const Color lightSystemFillColorSolidNeutralBackground = Color(
    0xFFF3F3F3,
  );
}
