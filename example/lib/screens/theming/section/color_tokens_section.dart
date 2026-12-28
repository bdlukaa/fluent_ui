import 'package:fluent_ui/fluent_ui.dart';

import 'shared/theme_editor_controls.dart';

/// Editor section for accent color, perceptual neutral surface tinting,
/// and all 45 semantic color slots in [FluentColorTokens].
class ColorTokensSection extends StatelessWidget {
  const ColorTokensSection({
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
      FluentDesignSystem.winUI3 || FluentDesignSystem.auto =>
        FluentThemeData.winUI3(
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

  void _updateColors(final FluentColorTokens nextColors) {
    onChanged(theme.copyWith(colors: nextColors));
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final colors = theme.colors;

    return Expander(
      initiallyExpanded: true,
      header: const Text('Colors & Neutral Tinting (All 45 FluentColorTokens)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Text('Accent Color', style: typography.bodyStrong),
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
                        theme.accentColor.normal == swatch.normal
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
                          color: theme.accentColor.normal == swatch.normal
                              ? colors.neutralForeground1
                              : colors.neutralStroke1,
                          width: theme.accentColor.normal == swatch.normal
                              ? 2
                              : 1,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          ThemeSliderRow(
            label: 'Neutral Surface Tint Amount',
            value: theme.neutralTintAmount,
            min: 0.0,
            max: 1.0,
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
            ],
          ),
          const Divider(),
          _ColorGroupExpander(
            title: 'Neutral Backgrounds (7 slots)',
            slots: [
              ('neutralBackground1', colors.neutralBackground1, (final c) =>
                  _updateColors(colors.copyWith(neutralBackground1: c))),
              ('neutralBackground2', colors.neutralBackground2, (final c) =>
                  _updateColors(colors.copyWith(neutralBackground2: c))),
              ('neutralBackground3', colors.neutralBackground3, (final c) =>
                  _updateColors(colors.copyWith(neutralBackground3: c))),
              ('neutralBackground4', colors.neutralBackground4, (final c) =>
                  _updateColors(colors.copyWith(neutralBackground4: c))),
              ('neutralBackground5', colors.neutralBackground5, (final c) =>
                  _updateColors(colors.copyWith(neutralBackground5: c))),
              ('neutralBackground6', colors.neutralBackground6, (final c) =>
                  _updateColors(colors.copyWith(neutralBackground6: c))),
              ('neutralBackgroundDisabled', colors.neutralBackgroundDisabled,
                  (final c) => _updateColors(
                      colors.copyWith(neutralBackgroundDisabled: c))),
            ],
          ),
          _ColorGroupExpander(
            title: 'Subtle / Interactive Backgrounds (4 slots)',
            slots: [
              ('subtleBackground', colors.subtleBackground, (final c) =>
                  _updateColors(colors.copyWith(subtleBackground: c))),
              ('subtleBackgroundHover', colors.subtleBackgroundHover,
                  (final c) => _updateColors(
                      colors.copyWith(subtleBackgroundHover: c))),
              ('subtleBackgroundPressed', colors.subtleBackgroundPressed,
                  (final c) => _updateColors(
                      colors.copyWith(subtleBackgroundPressed: c))),
              ('subtleBackgroundSelected', colors.subtleBackgroundSelected,
                  (final c) => _updateColors(
                      colors.copyWith(subtleBackgroundSelected: c))),
            ],
          ),
          _ColorGroupExpander(
            title: 'Neutral Foregrounds (6 slots)',
            slots: [
              ('neutralForeground1', colors.neutralForeground1, (final c) =>
                  _updateColors(colors.copyWith(neutralForeground1: c))),
              ('neutralForeground2', colors.neutralForeground2, (final c) =>
                  _updateColors(colors.copyWith(neutralForeground2: c))),
              ('neutralForeground3', colors.neutralForeground3, (final c) =>
                  _updateColors(colors.copyWith(neutralForeground3: c))),
              ('neutralForeground4', colors.neutralForeground4, (final c) =>
                  _updateColors(colors.copyWith(neutralForeground4: c))),
              ('neutralForegroundDisabled', colors.neutralForegroundDisabled,
                  (final c) => _updateColors(
                      colors.copyWith(neutralForegroundDisabled: c))),
              ('neutralForegroundOnBrand', colors.neutralForegroundOnBrand,
                  (final c) => _updateColors(
colors.copyWith(neutralForegroundOnBrand: c))),
],
),
_ColorGroupExpander(
title: 'Strokes & Borders (4 slots)',
slots: [
('neutralStroke1', colors.neutralStroke1, (final c) =>
_updateColors(colors.copyWith(neutralStroke1: c))),
('neutralStroke2', colors.neutralStroke2, (final c) =>
_updateColors(colors.copyWith(neutralStroke2: c))),
('neutralStroke3', colors.neutralStroke3, (final c) =>
_updateColors(colors.copyWith(neutralStroke3: c))),
('neutralStrokeAccessible', colors.neutralStrokeAccessible,
(final c) => _updateColors(
colors.copyWith(neutralStrokeAccessible: c))),
],
),
_ColorGroupExpander(
title: 'Brand Slots (6 slots)',
slots: [
('brandBackground', colors.brandBackground, (final c) =>
_updateColors(colors.copyWith(brandBackground: c))),
('brandBackgroundHover', colors.brandBackgroundHover,
(final c) => _updateColors(
colors.copyWith(brandBackgroundHover: c))),
('brandBackgroundPressed', colors.brandBackgroundPressed,
(final c) => _updateColors(
colors.copyWith(brandBackgroundPressed: c))),
('brandBackgroundSelected', colors.brandBackgroundSelected,
(final c) => _updateColors(
colors.copyWith(brandBackgroundSelected: c))),
('brandForeground1', colors.brandForeground1, (final c) =>
_updateColors(colors.copyWith(brandForeground1: c))),
('brandForeground2', colors.brandForeground2, (final c) =>
_updateColors(colors.copyWith(brandForeground2: c))),
],
),
_ColorGroupExpander(
title: 'Surfaces & Elevation (6 slots)',
slots: [
('surfaceCardDefault', colors.surfaceCardDefault, (final c) =>
_updateColors(colors.copyWith(surfaceCardDefault: c))),
('surfaceCardSecondary', colors.surfaceCardSecondary,
(final c) => _updateColors(
colors.copyWith(surfaceCardSecondary: c))),
('surfaceCardTertiary', colors.surfaceCardTertiary,
(final c) => _updateColors(
colors.copyWith(surfaceCardTertiary: c))),
('surfaceLayerDefault', colors.surfaceLayerDefault,
(final c) => _updateColors(
colors.copyWith(surfaceLayerDefault: c))),
('surfaceLayerAlt', colors.surfaceLayerAlt, (final c) =>
_updateColors(colors.copyWith(surfaceLayerAlt: c))),
('controlElevationBorder', colors.controlElevationBorder,
(final c) => _updateColors(
colors.copyWith(controlElevationBorder: c))),
],
),
_ColorGroupExpander(
title: 'Status Slots — Success, Warning, Danger, Info (12 slots)',
slots: [
('statusSuccessBackground1', colors.statusSuccessBackground1,
(final c) => _updateColors(
colors.copyWith(statusSuccessBackground1: c))),
('statusSuccessForeground1', colors.statusSuccessForeground1,
(final c) => _updateColors(
colors.copyWith(statusSuccessForeground1: c))),
('statusSuccessBorder1', colors.statusSuccessBorder1,
(final c) => _updateColors(
colors.copyWith(statusSuccessBorder1: c))),
('statusWarningBackground1', colors.statusWarningBackground1,
(final c) => _updateColors(
colors.copyWith(statusWarningBackground1: c))),
('statusWarningForeground1', colors.statusWarningForeground1,
(final c) => _updateColors(
colors.copyWith(statusWarningForeground1: c))),
('statusWarningBorder1', colors.statusWarningBorder1,
(final c) => _updateColors(
colors.copyWith(statusWarningBorder1: c))),
('statusDangerBackground1', colors.statusDangerBackground1,
(final c) => _updateColors(
colors.copyWith(statusDangerBackground1: c))),
('statusDangerForeground1', colors.statusDangerForeground1,
(final c) => _updateColors(
colors.copyWith(statusDangerForeground1: c))),
('statusDangerBorder1', colors.statusDangerBorder1,
(final c) => _updateColors(
colors.copyWith(statusDangerBorder1: c))),
('statusInfoBackground1', colors.statusInfoBackground1,
(final c) => _updateColors(
colors.copyWith(statusInfoBackground1: c))),
('statusInfoForeground1', colors.statusInfoForeground1,
(final c) => _updateColors(
colors.copyWith(statusInfoForeground1: c))),
('statusInfoBorder1', colors.statusInfoBorder1,
(final c) => _updateColors(
colors.copyWith(statusInfoBorder1: c))),
],
),
],
),
);
}
}
class _ColorGroupExpander extends StatelessWidget {
const _ColorGroupExpander({
required this.title,
required this.slots,
});
final String title;
final List<(String, Color, ValueChanged)> slots;
@override
Widget build(final BuildContext context) {
return Expander(
header: Text(title),
content: Wrap(
spacing: 10,
runSpacing: 10,
children: [
for (final (label, color, onColorChanged) in slots)
ThemeColorSlotButton(
label: label,
color: color,
onChanged: onColorChanged,
),
],
),
);
}
}
