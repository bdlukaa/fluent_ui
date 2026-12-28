import 'package:fluent_ui/fluent_ui.dart';
import 'shared/theme_editor_controls.dart';

/// Editor section for all Layer 1 & Layer 2 non-color tokens:
/// general flags, [FluentRadiusTokens], [FluentSpacingTokens],
/// [FluentShadowTokens], [FluentMotionTokens], and [FluentBackdropTokens].
class ScaleTokensSection extends StatelessWidget {
  const ScaleTokensSection({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
  static final List<(String, VisualDensity)> _densityPresets = [
    ('Standard', VisualDensity.standard),
    ('Compact', VisualDensity.compact),
    ('Comfortable', VisualDensity.comfortable),
  ];
  static const List<(String, Curve)> _curvePresets = [
    ('Ease In Out', Curves.easeInOut),
    ('Linear', Curves.linear),
    ('Fast Out Slow In', Curves.fastOutSlowIn),
    ('Ease Out Cubic', Curves.easeOutCubic),
  ];
  static FluentShadowTokens _scaleShadows(
    final FluentShadowTokens base, {
    final double blurMultiplier = 1.0,
    final double opacityMultiplier = 1.0,
  }) {
    List scaleList(final List list) {
      return [
        for (final s in list)
          s.copyWith(
            blurRadius: (s.blurRadius * blurMultiplier).clamp(0.0, 128.0),
            color: s.color.withValues(
              alpha: (s.color.a * opacityMultiplier).clamp(0.0, 1.0),
            ),
          ),
      ];
    }

    return FluentShadowTokens(
      elevation2: scaleList(base.elevation2),
      elevation4: scaleList(base.elevation4),
      elevation8: scaleList(base.elevation8),
      elevation16: scaleList(base.elevation16),
      elevation28: scaleList(base.elevation28),
      elevation64: scaleList(base.elevation64),
    );
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final radii = theme.radii;
    final spacing = theme.spacing;
    return Expander(
      header: const Text(
        'Geometry, Spacing, Shadows, Motion & Backdrops (All Layer 1–2 Scales)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Expander(
            header: const Text('General Behavior & Input Style (3 flags)'),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text('Input Border Style', style: typography.bodyStrong),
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
                            'Bottom Accent (WinUI 3)',
                          FluentInputBorderStyle.fullOutline =>
                            'Full Outline (Fluent 1 / 2)',
                        }),
                      ),
                  ],
                ),
                Text('Visual Density', style: typography.bodyStrong),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (label, density) in densityPresets)
                      ToggleButton(
                        checked: theme.visualDensity == density,
                        onChanged: () =>
                            onChanged(theme.copyWith(visualDensity: density)),
                        child: Text(label),
                      ),
                  ],
                ),
                ToggleSwitch(
                  checked: theme.cursorOpacityAnimates,
                  content: const Text(
                    'Cursor Opacity Animates (High Fidelity)',
                  ),
                  onChanged: (final v) =>
                      onChanged(theme.copyWith(cursorOpacityAnimates: v)),
                ),
              ],
            ),
          ),
          Expander(
            header: const Text(
              'Corner Radii — FluentRadiusTokens (All 12 properties)',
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
                  onChanged: (final v) => onChanged(
                    theme.copyWith(radii: radii.copyWith(small: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'medium',
                  value: radii.medium,
                  min: 0,
                  max: 24,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(radii: radii.copyWith(medium: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'large',
                  value: radii.large,
                  min: 0,
                  max: 32,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(radii: radii.copyWith(large: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'xLarge',
                  value: radii.xLarge,
                  min: 0,
                  max: 36,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(radii: radii.copyWith(xLarge: v)),
                  ),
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
                  label: 'circular',
                  value: radii.circular,
                  min: 0,
                  max: 9999,
                  decimals: 0,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(radii: radii.copyWith(circular: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'control (Buttons, Inputs)',
                  value: radii.control,
                  min: 0,
                  max: 24,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(radii: radii.copyWith(control: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'overlay (Flyouts, Menus)',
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
          Expander(
            header: const Text(
              'Spacing Scale — FluentSpacingTokens (All 11 properties)',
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
                ThemeSliderRow(
                  label: 'none',
                  value: spacing.none,
                  min: 0,
                  max: 8,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(none: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'xxs',
                  value: spacing.xxs,
                  min: 0,
                  max: 12,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(xxs: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'xs',
                  value: spacing.xs,
                  min: 0,
                  max: 16,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(xs: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'sNudge',
                  value: spacing.sNudge,
                  min: 0,
                  max: 20,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(sNudge: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 's',
                  value: spacing.s,
                  min: 0,
                  max: 24,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(s: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'mNudge',
                  value: spacing.mNudge,
                  min: 0,
                  max: 28,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(mNudge: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'm',
                  value: spacing.m,
                  min: 0,
                  max: 32,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(m: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'l',
                  value: spacing.l,
                  min: 0,
                  max: 40,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(l: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'xl',
                  value: spacing.xl,
                  min: 0,
                  max: 48,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(xl: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'xxl',
                  value: spacing.xxl,
                  min: 0,
                  max: 64,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(xxl: v)),
                  ),
                ),
                ThemeSliderRow(
                  label: 'xxxl',
                  value: spacing.xxxl,
                  min: 0,
                  max: 80,
                  suffix: 'px',
                  onChanged: (final v) => onChanged(
                    theme.copyWith(spacing: spacing.copyWith(xxxl: v)),
                  ),
                ),
              ],
            ),
          ),
          // PART 2 CONTINUES HERE (Shadows, Motion & Backdrops)
          Expander(
            header: const Text(
              'Elevation Shadows — FluentShadowTokens (All 6 levels)',
            ),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Wrap(
                  spacing: 6,
                  children: [
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          shadows: theme.brightness == Brightness.dark
                              ? FluentShadowTokens.winUI3Dark
                              : FluentShadowTokens.winUI3Light,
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
                        ),
                      ),
                      child: const Text('Fluent 2'),
                    ),
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(shadows: FluentShadowTokens.fluent1),
                      ),
                      child: const Text('Fluent 1'),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (final (label, shadows) in [
                      ('elevation2', theme.shadows.elevation2),
                      ('elevation4', theme.shadows.elevation4),
                      ('elevation8', theme.shadows.elevation8),
                      ('elevation16', theme.shadows.elevation16),
                      ('elevation28', theme.shadows.elevation28),
                      ('elevation64', theme.shadows.elevation64),
                    ])
                      Container(
                        width: 110,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: theme.colors.surfaceCardDefault,
                          borderRadius: BorderRadius.circular(
                            theme.radii.medium,
                          ),
                          border: Border.all(
                            color: theme.colors.neutralStroke2,
                          ),
                          boxShadow: shadows,
                        ),
                        child: Text(label, style: typography.caption),
                      ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          shadows: _scaleShadows(
                            theme.shadows,
                            blurMultiplier: 0.75,
                          ),
                        ),
                      ),
                      child: const Text('Tighter Blur (0.75x)'),
                    ),
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          shadows: _scaleShadows(
                            theme.shadows,
                            blurMultiplier: 1.35,
                          ),
                        ),
                      ),
                      child: const Text('Softer Blur (1.35x)'),
                    ),
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          shadows: _scaleShadows(
                            theme.shadows,
                            opacityMultiplier: 0.75,
                          ),
                        ),
                      ),
                      child: const Text('Subtler Opacity (0.75x)'),
                    ),
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          shadows: _scaleShadows(
                            theme.shadows,
                            opacityMultiplier: 1.35,
                          ),
                        ),
                      ),
                      child: const Text('Deeper Opacity (1.35x)'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expander(
            header: const Text(
              'Motion & Durations — FluentMotionTokens (All 5 properties)',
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
                        theme.copyWith(
                          motion: FluentMotionTokens.winUI3,
                          fasterAnimationDuration:
                              FluentMotionTokens.winUI3.faster,
                          fastAnimationDuration: FluentMotionTokens.winUI3.fast,
                          mediumAnimationDuration:
                              FluentMotionTokens.winUI3.normal,
                        ),
                      ),
                      child: const Text('WinUI 3'),
                    ),
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          motion: FluentMotionTokens.fluent2,
                          fasterAnimationDuration:
                              FluentMotionTokens.fluent2.faster,
                          fastAnimationDuration:
                              FluentMotionTokens.fluent2.fast,
                          mediumAnimationDuration:
                              FluentMotionTokens.fluent2.normal,
                        ),
                      ),
                      child: const Text('Fluent 2'),
                    ),
                    Button(
                      onPressed: () => onChanged(
                        theme.copyWith(
                          motion: FluentMotionTokens.fluent1,
                          fasterAnimationDuration:
                              FluentMotionTokens.fluent1.faster,
                          fastAnimationDuration:
                              FluentMotionTokens.fluent1.fast,
                          mediumAnimationDuration:
                              FluentMotionTokens.fluent1.normal,
                        ),
                      ),
                      child: const Text('Fluent 1'),
                    ),
                  ],
                ),
                ThemeSliderRow(
                  label: 'faster / fasterAnimationDuration',
                  value: theme.fasterAnimationDuration.inMilliseconds
                      .toDouble(),
                  min: 0,
                  max: 400,
                  decimals: 0,
                  suffix: 'ms',
                  onChanged: (final ms) {
                    final d = Duration(milliseconds: ms.round());
                    onChanged(
                      theme.copyWith(
                        motion: theme.motion.copyWith(faster: d),
                        fasterAnimationDuration: d,
                      ),
                    );
                  },
                ),
                ThemeSliderRow(
                  label: 'fast / fastAnimationDuration',
                  value: theme.fastAnimationDuration.inMilliseconds.toDouble(),
                  min: 0,
                  max: 600,
                  decimals: 0,
                  suffix: 'ms',
                  onChanged: (final ms) {
                    final d = Duration(milliseconds: ms.round());
                    onChanged(
                      theme.copyWith(
                        motion: theme.motion.copyWith(fast: d),
                        fastAnimationDuration: d,
                      ),
                    );
                  },
                ),
                ThemeSliderRow(
                  label: 'normal / mediumAnimationDuration',
                  value: theme.mediumAnimationDuration.inMilliseconds
                      .toDouble(),
                  min: 0,
                  max: 800,
                  decimals: 0,
                  suffix: 'ms',
                  onChanged: (final ms) {
                    final d = Duration(milliseconds: ms.round());
                    onChanged(
                      theme.copyWith(
                        motion: theme.motion.copyWith(normal: d),
                        mediumAnimationDuration: d,
                      ),
                    );
                  },
                ),
                ThemeSliderRow(
                  label: 'slowAnimationDuration',
                  value: theme.slowAnimationDuration.inMilliseconds.toDouble(),
                  min: 0,
                  max: 1200,
                  decimals: 0,
                  suffix: 'ms',
                  onChanged: (final ms) => onChanged(
                    theme.copyWith(
                      slowAnimationDuration: Duration(milliseconds: ms.round()),
                    ),
                  ),
                ),
                Text('Animation Curve', style: typography.bodyStrong),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (label, curve) in curvePresets)
                      ToggleButton(
                        checked: theme.animationCurve == curve,
                        onChanged: () => onChanged(
                          theme.copyWith(
                            motion: theme.motion.copyWith(curve: curve),
                            animationCurve: curve,
                          ),
                        ),
                        child: Text(label),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Expander(
            header: const Text(
              'Materials & Backdrops — FluentBackdropTokens (All 14 properties)',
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
                ThemeSliderRow(
                  label: 'micaBlurSigma',
                  value: theme.backdrops.micaBlurSigma,
                  min: 0,
                  max: 100,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(micaBlurSigma: v),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'micaTintOpacity',
                  value: theme.backdrops.micaTintOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(micaTintOpacity: v),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'micaLuminosityOpacity',
                  value: theme.backdrops.micaLuminosityOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        micaLuminosityOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'acrylicBlurSigma',
                  value: theme.backdrops.acrylicBlurSigma,
                  min: 0,
                  max: 100,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(acrylicBlurSigma: v),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'acrylicTintOpacity',
                  value: theme.backdrops.acrylicTintOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        acrylicTintOpacity: v,
                      ),
                      acrylicTintOpacity: v,
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'acrylicLuminosityOpacity',
                  value: theme.backdrops.acrylicLuminosityOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        acrylicLuminosityOpacity: v,
                      ),
                      acrylicLuminosityOpacity: v,
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'acrylicBaseTintOpacity',
                  value: theme.backdrops.acrylicBaseTintOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        acrylicBaseTintOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'acrylicBaseLuminosityOpacity',
                  value: theme.backdrops.acrylicBaseLuminosityOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        acrylicBaseLuminosityOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'accentAcrylicTintOpacity',
                  value: theme.backdrops.accentAcrylicTintOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        accentAcrylicTintOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'accentAcrylicLuminosityOpacity',
                  value: theme.backdrops.accentAcrylicLuminosityOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        accentAcrylicLuminosityOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'thinAcrylicBlurSigma',
                  value: theme.backdrops.thinAcrylicBlurSigma,
                  min: 0,
                  max: 100,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        thinAcrylicBlurSigma: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'thinAcrylicTintOpacity',
                  value: theme.backdrops.thinAcrylicTintOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        thinAcrylicTintOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'thinAcrylicLuminosityOpacity',
                  value: theme.backdrops.thinAcrylicLuminosityOpacity,
                  min: 0,
                  max: 1,
                  decimals: 2,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(
                        thinAcrylicLuminosityOpacity: v,
                      ),
                    ),
                  ),
                ),
                ThemeSliderRow(
                  label: 'noiseOpacity',
                  value: theme.backdrops.noiseOpacity,
                  min: 0,
                  max: 1,
                  decimals: 3,
                  onChanged: (final v) => onChanged(
                    theme.copyWith(
                      backdrops: theme.backdrops.copyWith(noiseOpacity: v),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
