import 'package:fluent_ui/fluent_ui.dart';
import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Editor for [AccentColor] (all 8 library swatches + all 7 shade overrides
/// darkest through lightest) and perceptual neutral surface tinting
/// (neutralTintAmount & neutralTintColor).
class AccentTintEditor extends StatelessWidget {
  const AccentTintEditor({
    required this.theme,
    required this.baseSystem,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final FluentDesignSystem baseSystem;
  final ValueChanged<FluentThemeData> onChanged;
  static final List<(String, AccentColor)> _accentPresets = [
    ('Yellow', Colors.yellow),
    ('Orange', Colors.orange),
    ('Red', Colors.red),
    ('Magenta', Colors.magenta),
    ('Purple', Colors.purple),
    ('Blue', Colors.blue),
    ('Teal', Colors.teal),
    ('Green', Colors.green),
  ];
  static const List<(String, Color)> _tintSeedPresets = [
    ('Warm Amber', Color(0xFFD97706)),
    ('Cool Slate', Color(0xFF3B82F6)),
    ('Sage Teal', Color(0xFF0D9488)),
    ('Rose Quartz', Color(0xFFE11D48)),
    ('Violet Mist', Color(0xFF7C3AED)),
  ];
  FluentThemeData _rebuildWithSeed({
    final AccentColor? accentColor,
    final double? neutralTintAmount,
    final Color? neutralTintColor,
    final bool clearNeutralTintColor = false,
  }) {
    final resolvedSystem = baseSystem.resolve();
    final nextAccent = accentColor ?? theme.accentColor;
    final nextTintAmount = neutralTintAmount ?? theme.neutralTintAmount;
    final nextTintColor = clearNeutralTintColor
        ? null
        : (neutralTintColor ?? theme.neutralTintColor);
    final rebuilt = switch (resolvedSystem) {
      FluentDesignSystem.winUI3 ||
      FluentDesignSystem.auto => FluentThemeData.winUI3(
        brightness: theme.brightness,
        accentColor: nextAccent,
        visualDensity: theme.visualDensity,
        neutralTintAmount: nextTintAmount,
        neutralTintColor: nextTintColor,
        inputBorderStyle: theme.inputBorderStyle,
      ),
      FluentDesignSystem.fluent2 => FluentThemeData.fluent2(
        brightness: theme.brightness,
        accentColor: nextAccent,
        visualDensity: theme.visualDensity,
        neutralTintAmount: nextTintAmount,
        neutralTintColor: nextTintColor,
        inputBorderStyle: theme.inputBorderStyle,
      ),
      FluentDesignSystem.fluent1 => FluentThemeData.fluent1(
        brightness: theme.brightness,
        accentColor: nextAccent,
        visualDensity: theme.visualDensity,
        neutralTintAmount: nextTintAmount,
        neutralTintColor: nextTintColor,
        inputBorderStyle: theme.inputBorderStyle,
      ),
    };
    return rebuilt.copyWith(
      radii: theme.radii,
      spacing: theme.spacing,
      shadows: theme.shadows,
      motion: theme.motion,
      backdrops: theme.backdrops,
    );
  }

  void _updateAccentShade(final String shadeKey, final Color color) {
    final nextSwatch = Map<String, Color>.of(theme.accentColor.swatch)
      ..[shadeKey] = color;
    onChanged(_rebuildWithSeed(accentColor: AccentColor.swatch(nextSwatch)));
  }

  static List<String> serializeConstructorArgs(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];
    if (current.accentColor != base.accentColor) {
      args.add(
        '  accentColor: ${DartLiteralFormatters.formatAccentColor(current.accentColor)},',
      );
    }
    if ((current.neutralTintAmount - base.neutralTintAmount).abs() > 0.005) {
      args.add(
        '  neutralTintAmount: ${current.neutralTintAmount.toStringAsFixed(2)},',
      );
    }
    if (current.neutralTintColor != base.neutralTintColor &&
        current.neutralTintColor != null) {
      args.add(
        '  neutralTintColor: ${DartLiteralFormatters.formatColor(current.neutralTintColor!)},',
      );
    }
    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final colors = theme.colors;
    final accent = theme.accentColor;
    final shadeSlots = <(String, Color, ValueChanged<Color>)>[
      (
        'darkest',
        accent.darkest,
        (final Color c) => _updateAccentShade('darkest', c),
      ),
      (
        'darker',
        accent.darker,
        (final Color c) => _updateAccentShade('darker', c),
      ),
      ('dark', accent.dark, (final Color c) => _updateAccentShade('dark', c)),
      (
        'normal',
        accent.normal,
        (final Color c) => _updateAccentShade('normal', c),
      ),
      (
        'light',
        accent.light,
        (final Color c) => _updateAccentShade('light', c),
      ),
      (
        'lighter',
        accent.lighter,
        (final Color c) => _updateAccentShade('lighter', c),
      ),
      (
        'lightest',
        accent.lightest,
        (final Color c) => _updateAccentShade('lightest', c),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text('Accent Color (8 Swatches)', style: typography.bodyStrong),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (name, swatch) in _accentPresets)
              Tooltip(
                message: name,
                child: Button(
                  style: ButtonStyle(
                    padding: const WidgetStatePropertyAll(EdgeInsets.all(4)),
                    backgroundColor: WidgetStatePropertyAll(
                      accent.normal == swatch.normal
                          ? swatch.normal.withValues(alpha: 0.2)
                          : Colors.transparent,
                    ),
                  ),
                  onPressed: () =>
                      onChanged(_rebuildWithSeed(accentColor: swatch)),
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: swatch.normal,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: accent.normal == swatch.normal
                            ? colors.neutralForeground1
                            : colors.neutralStroke1,
                        width: accent.normal == swatch.normal ? 2 : 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        Expander(
          header: const Text('Accent Color Shades (All 7 slots)'),
          content: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final (label, shadeColor, onShadeChanged) in shadeSlots)
                ThemeColorSlotButton(
                  label: label,
                  color: shadeColor,
                  onChanged: onShadeChanged,
                ),
            ],
          ),
        ),
        ThemeSliderRow(
          label: 'Neutral Surface Tint Amount',
          value: theme.neutralTintAmount,
          min: 0,
          max: 1,
          decimals: 2,
          onChanged: (final value) =>
              onChanged(_rebuildWithSeed(neutralTintAmount: value)),
        ),
        Text(
          'Neutral Tint Seed Color (defaults to Accent Color)',
          style: typography.bodyStrong,
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ToggleButton(
              checked: theme.neutralTintColor == null,
              onChanged: (_) =>
                  onChanged(_rebuildWithSeed(clearNeutralTintColor: true)),
              child: const Text('Use Accent'),
            ),
            for (final (label, seed) in _tintSeedPresets)
              ToggleButton(
                checked: theme.neutralTintColor == seed,
                onChanged: (_) => onChanged(
                  _rebuildWithSeed(
                    neutralTintColor: seed,
                    neutralTintAmount: theme.neutralTintAmount == 0.0
                        ? 0.25
                        : theme.neutralTintAmount,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: seed,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Text(label),
                  ],
                ),
              ),
            ThemeColorSlotButton(
              label: 'Custom neutralTintColor',
              color: theme.neutralTintColor ?? accent.normal,
              onChanged: (final c) => onChanged(
                _rebuildWithSeed(
                  neutralTintColor: c,
                  neutralTintAmount: theme.neutralTintAmount == 0.0
                      ? 0.25
                      : theme.neutralTintAmount,
                ),
              ),
              onClear: theme.neutralTintColor != null
                  ? () =>
                        onChanged(_rebuildWithSeed(clearNeutralTintColor: true))
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}
