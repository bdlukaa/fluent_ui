import 'package:fluent_ui/fluent_ui.dart';

import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for general behavior & input style flags (all 3 properties)
/// and [FluentRadiusTokens] (all 13 properties), plus Dart serialization.
class GeometryScaleEditor extends StatelessWidget {
  const GeometryScaleEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static final List<(String, VisualDensity)> _densityPresets = [
    ('Standard', VisualDensity.standard),
    ('Compact', VisualDensity.compact),
    ('Comfortable', VisualDensity.comfortable),
  ];

  static List<String> serializeConstructorArgs(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];
    if (current.inputBorderStyle != base.inputBorderStyle) {
      args.add('  inputBorderStyle: ${current.inputBorderStyle},');
    }
    return args;
  }

  static List<String> serializeCopyWithArgs(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];

    if (current.visualDensity != base.visualDensity) {
      final densityStr = current.visualDensity == VisualDensity.compact
          ? 'VisualDensity.compact'
          : current.visualDensity == VisualDensity.comfortable
          ? 'VisualDensity.comfortable'
          : 'VisualDensity.standard';
      args.add('  visualDensity: $densityStr,');
    }

    if (current.cursorOpacityAnimates != base.cursorOpacityAnimates) {
      args.add('  cursorOpacityAnimates: ${current.cursorOpacityAnimates},');
    }

    final radiiFields = <String>[];
    void diffRadius(final String name, final double a, final double b) {
      if ((a - b).abs() > 0.01) {
        radiiFields.add('    $name: ${a.toStringAsFixed(1)},');
      }
    }

    final rCur = current.radii;
    final rBase = base.radii;
    diffRadius('none', rCur.none, rBase.none);
    diffRadius('small', rCur.small, rBase.small);
    diffRadius('medium', rCur.medium, rBase.medium);
    diffRadius('large', rCur.large, rBase.large);
    diffRadius('xLarge', rCur.xLarge, rBase.xLarge);
    diffRadius('xxLarge', rCur.xxLarge, rBase.xxLarge);
    diffRadius('xxxLarge', rCur.xxxLarge, rBase.xxxLarge);
    diffRadius('xxxxLarge', rCur.xxxxLarge, rBase.xxxxLarge);
    diffRadius('xxxxxLarge', rCur.xxxxxLarge, rBase.xxxxxLarge);
    diffRadius('xxxxxxLarge', rCur.xxxxxxLarge, rBase.xxxxxxLarge);
    diffRadius('circular', rCur.circular, rBase.circular);
    diffRadius('control', rCur.control, rBase.control);
    diffRadius('overlay', rCur.overlay, rBase.overlay);

    if (radiiFields.isNotEmpty) {
      args.add(
        '  radii: theme.radii.copyWith(\n${radiiFields.join('\n')}\n  ),',
      );
    }

    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final radii = theme.radii;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('General Behavior & Input Style (All 3 flags)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text('inputBorderStyle', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final style in FluentInputBorderStyle.values)
                    ToggleButton(
                      checked: theme.inputBorderStyle == style,
                      onChanged: (_) =>
                          onChanged(theme.copyWith(inputBorderStyle: style)),
                      child: Text(switch (style) {
                        FluentInputBorderStyle.bottomAccent =>
                          'bottomAccent (WinUI 3 / Fluent 2)',
                        FluentInputBorderStyle.fullOutline =>
                          'fullOutline (Fluent 1)',
                      }),
                    ),
                ],
              ),
              Text('visualDensity', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, density) in _densityPresets)
                    ToggleButton(
                      checked: theme.visualDensity == density,
                      onChanged: (_) =>
                          onChanged(theme.copyWith(visualDensity: density)),
                      child: Text(label),
                    ),
                ],
              ),
              ToggleSwitch(
                checked: theme.cursorOpacityAnimates,
                content: const Text('cursorOpacityAnimates'),
                onChanged: (final v) =>
                    onChanged(theme.copyWith(cursorOpacityAnimates: v)),
              ),
            ],
          ),
        ),
        Expander(
          header: const Text(
            'Corner Radii — FluentRadiusTokens (All 13 properties)',
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Wrap(
                spacing: 6,
                children: [
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(radii: FluentRadiusTokens.winUI3),
                    ),
                    child: const Text('WinUI 3'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(radii: FluentRadiusTokens.fluent2),
                    ),
                    child: const Text('Fluent 2'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(radii: FluentRadiusTokens.fluent1),
                    ),
                    child: const Text('Fluent 1'),
                  ),
                ],
              ),
              ThemeSliderRow(
                label: 'none',
                value: radii.none,
                min: 0,
                max: 16,
                suffix: 'px',
                onChanged: (final v) =>
                    onChanged(theme.copyWith(radii: radii.copyWith(none: v))),
              ),
              ThemeSliderRow(
                label: 'small',
                value: radii.small,
                min: 0,
                max: 16,
                suffix: 'px',
                onChanged: (final v) =>
                    onChanged(theme.copyWith(radii: radii.copyWith(small: v))),
              ),
              ThemeSliderRow(
                label: 'medium',
                value: radii.medium,
                min: 0,
                max: 24,
                suffix: 'px',
                onChanged: (final v) =>
                    onChanged(theme.copyWith(radii: radii.copyWith(medium: v))),
              ),
              ThemeSliderRow(
                label: 'large',
                value: radii.large,
                min: 0,
                max: 32,
                suffix: 'px',
                onChanged: (final v) =>
                    onChanged(theme.copyWith(radii: radii.copyWith(large: v))),
              ),
              ThemeSliderRow(
                label: 'xLarge',
                value: radii.xLarge,
                min: 0,
                max: 36,
                suffix: 'px',
                onChanged: (final v) =>
                    onChanged(theme.copyWith(radii: radii.copyWith(xLarge: v))),
              ),
              ThemeSliderRow(
                label: 'xxLarge',
                value: radii.xxLarge,
                min: 0,
                max: 40,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(xxLarge: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'xxxLarge',
                value: radii.xxxLarge,
                min: 0,
                max: 48,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(xxxLarge: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'xxxxLarge',
                value: radii.xxxxLarge,
                min: 0,
                max: 56,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(xxxxLarge: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'xxxxxLarge',
                value: radii.xxxxxLarge,
                min: 0,
                max: 64,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(xxxxxLarge: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'xxxxxxLarge',
                value: radii.xxxxxxLarge,
                min: 0,
                max: 80,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(xxxxxxLarge: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'circular',
                value: radii.circular,
                min: 0,
                max: 10000,
                decimals: 0,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(circular: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'control',
                value: radii.control,
                min: 0,
                max: 24,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(control: v)),
                ),
              ),
              ThemeSliderRow(
                label: 'overlay',
                value: radii.overlay,
                min: 0,
                max: 24,
                suffix: 'px',
                onChanged: (final v) => onChanged(
                  theme.copyWith(radii: radii.copyWith(overlay: v)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
