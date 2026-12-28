import 'package:fluent_ui/fluent_ui.dart';

/// Editor section for non-color scale tokens:
/// [FluentInputBorderStyle], [FluentRadiusTokens], [FluentSpacingTokens],
/// [FluentShadowTokens], [FluentMotionTokens], and [FluentBackdropTokens].
class ScaleTokensSection extends StatelessWidget {
  const ScaleTokensSection({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final radii = theme.radii;
    final spacing = theme.spacing;
    final backdrops = theme.backdrops;

    return Expander(
      header: const Text(
        'Geometry, Spacing, Shadows, Motion & Backdrops',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Text('Input Border Style', style: typography.bodyStrong),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final style in FluentInputBorderStyle.values)
                ToggleButton(
                  checked: theme.inputBorderStyle == style,
                  onChanged: (_) => onChanged(
                    theme.copyWith(inputBorderStyle: style),
                  ),
                  child: Text(switch (style) {
                    FluentInputBorderStyle.bottomAccent =>
                      'Bottom Accent (WinUI 3)',
                    FluentInputBorderStyle.fullOutline =>
                      'Full Outline (Fluent 1 / 2)',
                  }),
                ),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Corner Radii (FluentRadiusTokens)', style: typography.bodyStrong),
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
            ],
          ),
          _DoubleSliderTile(
            label: 'control (Buttons, Inputs)',
            value: radii.control,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(radii: radii.copyWith(control: v)),
            ),
          ),
          _DoubleSliderTile(
            label: 'medium (Cards, Containers)',
            value: radii.medium,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(radii: radii.copyWith(medium: v)),
            ),
          ),
          _DoubleSliderTile(
            label: 'large (Dialogs, Panels)',
            value: radii.large,
            min: 0,
            max: 32,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(radii: radii.copyWith(large: v)),
            ),
          ),
          _DoubleSliderTile(
            label: 'overlay (Flyouts, Menus)',
            value: radii.overlay,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(radii: radii.copyWith(overlay: v)),
            ),
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Spacing Scale (FluentSpacingTokens)', style: typography.bodyStrong),
              Wrap(
                spacing: 6,
                children: [
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(spacing: FluentSpacingTokens.winUI3),
                    ),
                    child: const Text('WinUI 3'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(spacing: FluentSpacingTokens.fluent2),
                    ),
                    child: const Text('Fluent 2'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(spacing: FluentSpacingTokens.fluent1),
                    ),
                    child: const Text('Fluent 1'),
                  ),
                ],
              ),
            ],
          ),
          _DoubleSliderTile(
            label: 'xs (Compact gaps)',
            value: spacing.xs,
            min: 0,
            max: 16,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(spacing: spacing.copyWith(xs: v)),
            ),
          ),
          _DoubleSliderTile(
            label: 's (Standard gaps)',
            value: spacing.s,
            min: 2,
            max: 24,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(spacing: spacing.copyWith(s: v)),
            ),
          ),
          _DoubleSliderTile(
            label: 'm (Component padding)',
            value: spacing.m,
            min: 4,
            max: 32,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(spacing: spacing.copyWith(m: v)),
            ),
          ),
          _DoubleSliderTile(
            label: 'l (Section spacing)',
            value: spacing.l,
            min: 8,
            max: 48,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(spacing: spacing.copyWith(l: v)),
            ),
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shadows & Motion Presets', style: typography.bodyStrong),
              Wrap(
                spacing: 6,
                children: [
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(
                        shadows: theme.brightness == Brightness.dark
                            ? FluentShadowTokens.winUI3Dark
                            : FluentShadowTokens.winUI3Light,
                        motion: FluentMotionTokens.winUI3,
                      ),
                    ),
                    child: const Text('WinUI 3'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(
                        shadows: theme.brightness == Brightness.dark
                            ? FluentShadowTokens.fluent2Dark
                            : FluentShadowTokens.fluent2Light,
                        motion: FluentMotionTokens.fluent2,
                      ),
                    ),
                    child: const Text('Fluent 2'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(
                        shadows: FluentShadowTokens.fluent1,
                        motion: FluentMotionTokens.fluent1,
                      ),
                    ),
                    child: const Text('Fluent 1'),
                  ),
                ],
              ),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Materials & Backdrops (FluentBackdropTokens)', style: typography.bodyStrong),
              Wrap(
                spacing: 6,
                children: [
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(
                        backdrops: theme.brightness == Brightness.dark
                            ? FluentBackdropTokens.winUI3Dark
                            : FluentBackdropTokens.winUI3Light,
                      ),
                    ),
                    child: const Text('WinUI 3'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(
                        backdrops: theme.brightness == Brightness.dark
                            ? FluentBackdropTokens.fluent2Dark
                            : FluentBackdropTokens.fluent2Light,
                      ),
                    ),
                    child: const Text('Fluent 2'),
                  ),
                  Button(
                    onPressed: () => onChanged(
                      theme.copyWith(
                        backdrops: theme.brightness == Brightness.dark
                            ? FluentBackdropTokens.fluent1Dark
                            : FluentBackdropTokens.fluent1Light,
                      ),
                    ),
                    child: const Text('Fluent 1'),
                  ),
                ],
              ),
            ],
          ),
          _DoubleSliderTile(
            label: 'acrylicTintOpacity',
            value: backdrops.acrylicTintOpacity.clamp(0.0, 1.0),
            min: 0.0,
max: 1.0,
decimals: 2,
onChanged: (final v) => onChanged(
theme.copyWith(
backdrops: backdrops.copyWith(acrylicTintOpacity: v),
),
),
),
_DoubleSliderTile(
label: 'acrylicLuminosityOpacity',
value: backdrops.acrylicLuminosityOpacity.clamp(0.0, 1.0),
min: 0.0,
max: 1.0,
decimals: 2,
onChanged: (final v) => onChanged(
theme.copyWith(
backdrops: backdrops.copyWith(acrylicLuminosityOpacity: v),
),
),
),
_DoubleSliderTile(
label: 'micaTintOpacity',
value: backdrops.micaTintOpacity.clamp(0.0, 1.0),
min: 0.0,
max: 1.0,
decimals: 2,
onChanged: (final v) => onChanged(
theme.copyWith(
backdrops: backdrops.copyWith(micaTintOpacity: v),
),
),
),
],
),
);
}
}
class _DoubleSliderTile extends StatelessWidget {
const _DoubleSliderTile({
required this.label,
required this.value,
required this.min,
required this.max,
required this.onChanged,
this.suffix = '',
this.decimals = 1,
});
final String label;
final double value;
final double min;
final double max;
final ValueChanged onChanged;
final String suffix;
final int decimals;
@override
Widget build(final BuildContext context) {
final typography = FluentTheme.of(context).typography;
final formatted = '${value.toStringAsFixed(decimals)}$suffix';
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(label, style: typography.body),
Text(formatted, style: typography.caption),
],
),
Slider(
value: value.clamp(min, max),
min: min,
max: max,
label: formatted,
onChanged: onChanged,
),
],
);
}
}
