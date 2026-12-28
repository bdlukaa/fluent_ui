import 'package:fluent_ui/fluent_ui.dart';

/// Serializes a [FluentThemeData] instance into clean, copy-pasteable Dart
/// code, omitting properties that still match the chosen base preset.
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

    final args = <String>[];

    if (isDark) {
      args.add('  brightness: Brightness.dark,');
    }

    if (theme.accentColor != basePreset.accentColor) {
      args.add('  accentColor: ${_formatAccentColor(theme.accentColor)},');
    }

    if (theme.neutralTintAmount > 0.0) {
      args.add(
        '  neutralTintAmount: ${theme.neutralTintAmount.toStringAsFixed(2)},',
      );
    }

    if (theme.neutralTintColor != null) {
      args.add(
        '  neutralTintColor: ${_formatColor(theme.neutralTintColor!)},',
      );
    }

    if (theme.inputBorderStyle != basePreset.inputBorderStyle) {
      args.add('  inputBorderStyle: ${theme.inputBorderStyle},');
    }

    final buffer = StringBuffer()
      ..writeln('FluentThemeData.$factoryName(')
      ..writeAll(args.map((final line) => '$line\n'))
      ..write(')');

    final copyWithArgs = <String>[];

    final colorDiff = _serializeColorDiff(theme.colors, basePreset.colors);
    if (colorDiff != null) {
      copyWithArgs.add('  colors: $colorDiff,');
    }

    final radiiDiff = _serializeRadiiDiff(theme.radii, basePreset.radii);
    if (radiiDiff != null) {
      copyWithArgs.add('  radii: $radiiDiff,');
    }

    final spacingDiff = _serializeSpacingDiff(
      theme.spacing,
      basePreset.spacing,
    );
    if (spacingDiff != null) {
      copyWithArgs.add('  spacing: $spacingDiff,');
    }

    final backdropDiff = _serializeBackdropDiff(
      theme.backdrops,
      basePreset.backdrops,
    );
    if (backdropDiff != null) {
      copyWithArgs.add('  backdrops: $backdropDiff,');
    }

    if (theme.visualDensity != basePreset.visualDensity) {
      final densityStr = theme.visualDensity == VisualDensity.compact
          ? 'VisualDensity.compact'
          : theme.visualDensity == VisualDensity.comfortable
              ? 'VisualDensity.comfortable'
              : 'VisualDensity.standard';
      copyWithArgs.add('  visualDensity: $densityStr,');
    }

    if (copyWithArgs.isNotEmpty) {
      buffer
        ..writeln('.copyWith(')
        ..writeAll(copyWithArgs.map((final line) => '$line\n'))
        ..write(')');
    }

    return '$buffer;';
  }

  static String? _serializeColorDiff(
    final FluentColorTokens current,
    final FluentColorTokens base,
  ) {
    final fields = <String>[];
    void diff(final String name, final Color a, final Color b) {
      if (a != b) {
        fields.add('    $name: ${_formatColor(a)},');
      }
    }

    diff('neutralBackground1', current.neutralBackground1, base.neutralBackground1);
    diff('neutralBackground2', current.neutralBackground2, base.neutralBackground2);
    diff('neutralBackground3', current.neutralBackground3, base.neutralBackground3);
    diff('neutralBackground4', current.neutralBackground4, base.neutralBackground4);
    diff('neutralForeground1', current.neutralForeground1, base.neutralForeground1);
    diff('neutralForeground2', current.neutralForeground2, base.neutralForeground2);
    diff('neutralForeground3', current.neutralForeground3, base.neutralForeground3);
    diff('neutralStroke1', current.neutralStroke1, base.neutralStroke1);
    diff('neutralStroke2', current.neutralStroke2, base.neutralStroke2);
    diff('brandBackground', current.brandBackground, base.brandBackground);
    diff('brandBackgroundHover', current.brandBackgroundHover, base.brandBackgroundHover);
    diff('brandBackgroundPressed', current.brandBackgroundPressed, base.brandBackgroundPressed);
    diff('surfaceCardDefault', current.surfaceCardDefault, base.surfaceCardDefault);
    diff('surfaceLayerDefault', current.surfaceLayerDefault, base.surfaceLayerDefault);

    if (fields.isEmpty) return null;
    return 'theme.colors.copyWith(\n${fields.join('\n')}\n  )';
  }

  static String? _serializeRadiiDiff(
    final FluentRadiusTokens current,
    final FluentRadiusTokens base,
  ) {
    final fields = <String>[];
    void diff(final String name, final double a, final double b) {
      if ((a - b).abs() > 0.01) {
        fields.add('    $name: ${a.toStringAsFixed(1)},');
      }
    }

    diff('none', current.none, base.none);
    diff('small', current.small, base.small);
    diff('medium', current.medium, base.medium);
    diff('large', current.large, base.large);
    diff('xLarge', current.xLarge, base.xLarge);
    diff('xxLarge', current.xxLarge, base.xxLarge);
    diff('xxxLarge', current.xxxLarge, base.xxxLarge);
    diff('xxxxLarge', current.xxxxLarge, base.xxxxLarge);
    diff('xxxxxLarge', current.xxxxxLarge, base.xxxxxLarge);
    diff('circular', current.circular, base.circular);
    diff('control', current.control, base.control);
    diff('overlay', current.overlay, base.overlay);

    if (fields.isEmpty) return null;
    return 'theme.radii.copyWith(\n${fields.join('\n')}\n  )';
  }

  static String? _serializeSpacingDiff(
    final FluentSpacingTokens current,
    final FluentSpacingTokens base,
  ) {
    final fields = <String>[];
    void diff(final String name, final double a, final double b) {
      if ((a - b).abs() > 0.01) {
        fields.add('    $name: ${a.toStringAsFixed(1)},');
      }
    }

    diff('xs', current.xs, base.xs);
    diff('s', current.s, base.s);
    diff('m', current.m, base.m);
    diff('l', current.l, base.l);
    diff('xl', current.xl, base.xl);

    if (fields.isEmpty) return null;
    return 'theme.spacing.copyWith(\n${fields.join('\n')}\n  )';
  }

  static String? _serializeBackdropDiff(
    final FluentBackdropTokens current,
    final FluentBackdropTokens base,
  ) {
    final fields = <String>[];
    void diff(final String name, final double a, final double b) {
      if ((a - b).abs() > 0.005) {
        fields.add('    $name: ${a.toStringAsFixed(2)},');
      }
    }

    diff('micaBlurSigma', current.micaBlurSigma, base.micaBlurSigma);
    diff('micaTintOpacity', current.micaTintOpacity, base.micaTintOpacity);
    diff(
      'micaLuminosityOpacity',
      current.micaLuminosityOpacity,
      base.micaLuminosityOpacity,
    );
    diff('acrylicBlurSigma', current.acrylicBlurSigma, base.acrylicBlurSigma);
    diff(
      'acrylicTintOpacity',
      current.acrylicTintOpacity,
      base.acrylicTintOpacity,
    );
    diff(
      'acrylicLuminosityOpacity',
      current.acrylicLuminosityOpacity,
      base.acrylicLuminosityOpacity,
    );
    diff(
      'acrylicBaseTintOpacity',
      current.acrylicBaseTintOpacity,
      base.acrylicBaseTintOpacity,
    );
    diff(
      'acrylicBaseLuminosityOpacity',
      current.acrylicBaseLuminosityOpacity,
      base.acrylicBaseLuminosityOpacity,
    );
    diff(
      'accentAcrylicTintOpacity',
      current.accentAcrylicTintOpacity,
      base.accentAcrylicTintOpacity,
    );
    diff(
      'accentAcrylicLuminosityOpacity',
      current.accentAcrylicLuminosityOpacity,
      base.accentAcrylicLuminosityOpacity,
    );
    diff(
      'thinAcrylicBlurSigma',
      current.thinAcrylicBlurSigma,
      base.thinAcrylicBlurSigma,
    );
    diff(
      'thinAcrylicTintOpacity',
      current.thinAcrylicTintOpacity,
      base.thinAcrylicTintOpacity,
    );
    diff('noiseOpacity', current.noiseOpacity, base.noiseOpacity);

    if (fields.isEmpty) return null;
    return 'theme.backdrops.copyWith(\n${fields.join('\n')}\n  )';
  }

  static String _formatColor(final Color color) {
    final argb = color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase();
    return 'Color(0x$argb)';
  }

  static String _formatAccentColor(final AccentColor accent) {
    final namedSwatches = <String, AccentColor>{
      'Colors.yellow': Colors.yellow,
      'Colors.orange': Colors.orange,
      'Colors.red': Colors.red,
      'Colors.magenta': Colors.magenta,
      'Colors.purple': Colors.purple,
      'Colors.blue': Colors.blue,
      'Colors.teal': Colors.teal,
      'Colors.green': Colors.green,
    };

    for (final entry in namedSwatches.entries) {
      if (entry.value.normal == accent.normal) {
        return entry.key;
      }
    }

    return "AccentColor.swatch({'normal': ${_formatColor(accent.normal)}})";
  }
}
