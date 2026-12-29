import 'package:fluent_ui/fluent_ui.dart';

import 'section/color/accent_tint_editor.dart';
import 'section/color_tokens_section.dart';
import 'section/components/button_theme_editor.dart';
import 'section/components/chrome_style_theme_editor.dart';
import 'section/components/feedback_layout_theme_editor.dart';
import 'section/components/navigation_theme_editor.dart';
import 'section/components/overlay_theme_editor.dart';
import 'section/components/selection_theme_editor.dart';
import 'section/components/slider_theme_editor.dart';
import 'section/scale/backdrop_scale_editor.dart';
import 'section/scale/elevation_scale_editor.dart';
import 'section/scale/geometry_scale_editor.dart';
import 'section/scale/motion_scale_editor.dart';
import 'section/scale/spacing_scale_editor.dart';

/// Serializes a [FluentThemeData] instance into clean, copy-pasteable Dart
/// code across all 4 layers by delegating to each modular editor's
/// `serialize(...)` method, omitting properties that match the base preset.
class DartThemeSerializer {
  const DartThemeSerializer._();

  static String serialize(
    final FluentThemeData theme, {
    final FluentDesignSystem? baseSystemOverride,
  }) {
    final system = (baseSystemOverride ?? theme.designSystem).resolve();
    final isDark = theme.brightness == Brightness.dark;

    final basePreset = switch (system) {
      FluentDesignSystem.winUI3 || FluentDesignSystem.auto =>
        FluentThemeData.winUI3(brightness: theme.brightness),
      FluentDesignSystem.fluent2 =>
        FluentThemeData.fluent2(brightness: theme.brightness),
      FluentDesignSystem.fluent1 =>
        FluentThemeData.fluent1(brightness: theme.brightness),
    };

    final factoryName = switch (system) {
      FluentDesignSystem.winUI3 || FluentDesignSystem.auto => 'winUI3',
      FluentDesignSystem.fluent2 => 'fluent2',
      FluentDesignSystem.fluent1 => 'fluent1',
    };

    // 1. Factory constructor arguments (brightness, accentColor, tinting, inputBorderStyle)
    final constructorArgs = <String>[
      if (isDark) '  brightness: Brightness.dark,',
      ...AccentTintEditor.serializeConstructorArgs(theme, basePreset),
      ...GeometryScaleEditor.serializeConstructorArgs(theme, basePreset),
    ];

    final buffer = StringBuffer()
      ..writeln('FluentThemeData.$factoryName(')
      ..writeAll(constructorArgs.map((final line) => '$line\n'))
      ..write(')');

    // 2. `.copyWith(...)` arguments across Colors, Scales, and all 16 Component Sub-Themes
    final copyWithArgs = <String>[
      ...GeometryScaleEditor.serializeCopyWithArgs(theme, basePreset),
    ];

    final colorDiff = ColorTokensSection.serialize(theme, basePreset);
    if (colorDiff != null) {
      copyWithArgs.add('  colors: $colorDiff,');
    }

    final spacingDiff = SpacingScaleEditor.serialize(
      theme.spacing,
      basePreset.spacing,
    );
    if (spacingDiff != null) {
      copyWithArgs.add('  spacing: $spacingDiff,');
    }

    final shadowsDiff = ElevationScaleEditor.serialize(
      theme.shadows,
      basePreset.shadows,
    );
    if (shadowsDiff != null) {
      copyWithArgs.add('  shadows: $shadowsDiff,');
    }

    copyWithArgs
      ..addAll(MotionScaleEditor.serializeCopyWithArgs(theme, basePreset))
      ..addAll(BackdropScaleEditor.serialize(theme, basePreset))
      ..addAll(ButtonThemeEditor.serialize(theme, basePreset))
      ..addAll(SelectionThemeEditor.serialize(theme, basePreset));

    final sliderDiff = SliderThemeEditor.serialize(
      theme.sliderTheme,
      basePreset.sliderTheme,
    );
    if (sliderDiff != null) {
      copyWithArgs.add('  sliderTheme: $sliderDiff,');
    }

    copyWithArgs
      ..addAll(NavigationThemeEditor.serialize(theme, basePreset))
      ..addAll(OverlayThemeEditor.serialize(theme, basePreset))
      ..addAll(FeedbackLayoutThemeEditor.serialize(theme, basePreset))
      ..addAll(ChromeStyleThemeEditor.serialize(theme, basePreset));

    if (copyWithArgs.isNotEmpty) {
      buffer
        ..writeln('.copyWith(')
        ..writeAll(copyWithArgs.map((final line) => '$line\n'))
        ..write(')');
    }

    return '$buffer;';
  }
}
