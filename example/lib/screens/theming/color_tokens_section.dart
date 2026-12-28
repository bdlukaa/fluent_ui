import 'package:fluent_ui/fluent_ui.dart';

/// Editor section for accent color, perceptual neutral surface tinting,
/// and core semantic [FluentColorTokens] overrides.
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

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final colors = theme.colors;

    return Expander(
      initiallyExpanded: true,
      header: const Text('Colors & Neutral Tinting (FluentColorTokens)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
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
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Neutral Surface Tint Amount', style: typography.bodyStrong),
              Text(
                '${(theme.neutralTintAmount * 100).round()}%',
                style: typography.caption,
              ),
            ],
          ),
          Slider(
            value: theme.neutralTintAmount,
            min: 0.0,
            max: 1.0,
            label: '${(theme.neutralTintAmount * 100).round()}%',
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
          Text('Semantic Color Overrides', style: typography.bodyStrong),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _SemanticColorSlotTile(
                label: 'neutralBackground1',
                color: colors.neutralBackground1,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(
                    colors: colors.copyWith(neutralBackground1: c),
                  ),
                ),
              ),
              _SemanticColorSlotTile(
                label: 'neutralBackground2',
                color: colors.neutralBackground2,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(
                    colors: colors.copyWith(neutralBackground2: c),
                  ),
                ),
              ),
              _SemanticColorSlotTile(
                label: 'surfaceCardDefault',
                color: colors.surfaceCardDefault,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(
                    colors: colors.copyWith(surfaceCardDefault: c),
                  ),
                ),
              ),
              _SemanticColorSlotTile(
                label: 'surfaceLayerDefault',
                color: colors.surfaceLayerDefault,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(
                    colors: colors.copyWith(surfaceLayerDefault: c),
                  ),
                ),
              ),
              _SemanticColorSlotTile(
                label: 'neutralForeground1',
                color: colors.neutralForeground1,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(
                    colors: colors.copyWith(neutralForeground1: c),
                  ),
                ),
              ),
              _SemanticColorSlotTile(
                label: 'neutralStroke1',
                color: colors.neutralStroke1,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(colors: colors.copyWith(neutralStroke1: c)),
                ),
              ),
              _SemanticColorSlotTile(
                label: 'brandBackground',
                color: colors.brandBackground,
                onColorChanged: (final c) => onChanged(
                  theme.copyWith(colors: colors.copyWith(brandBackground: c)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SemanticColorSlotTile extends StatefulWidget {
  const _SemanticColorSlotTile({
    required this.label,
    required this.color,
    required this.onColorChanged,
  });

  final String label;
  final Color color;
  final ValueChanged onColorChanged;
  @override
  State<_SemanticColorSlotTile> createState() => _SemanticColorSlotTileState();
}

class _SemanticColorSlotTileState extends State<_SemanticColorSlotTile> {
  final _flyoutController = FlyoutController();
  @override
  void dispose() {
    _flyoutController.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    final hex = widget.color
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .toUpperCase();
    return FlyoutTarget(
      controller: _flyoutController,
      child: Button(
        onPressed: () {
          _flyoutController.showFlyout(
            builder: (final flyoutContext) {
              return FlyoutContent(
                child: SizedBox(
                  width: 300,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      Text(
                        widget.label,
                        style: FluentTheme.of(
                          flyoutContext,
                        ).typography.bodyStrong,
                      ),
                      ColorPicker(
                        color: widget.color,
                        onChanged: widget.onColorChanged,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(3),
                border: Border.all(
                  color: FluentTheme.of(context).colors.neutralStroke1,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(widget.label),
                Text(
                  '#$hex',
                  style: FluentTheme.of(context).typography.caption,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
