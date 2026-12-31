import 'package:fluent_ui/fluent_ui.dart';

import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for all 13 properties of [FluentBackdropTokens]
/// and the 2 synced legacy acrylic opacity fields on [FluentThemeData].
class BackdropScaleEditor extends StatelessWidget {
  const BackdropScaleEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static List<String> serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];
    final bCur = current.backdrops;
    final bBase = base.backdrops;

    final backdropFields = <String>[];
    void diffDouble(final String name, final double a, final double b,
        {final int decimals = 2}) {
      if ((a - b).abs() > 0.0005) {
        backdropFields.add('    $name: ${a.toStringAsFixed(decimals)},');
      }
    }

    diffDouble('micaBlurSigma', bCur.micaBlurSigma, bBase.micaBlurSigma,
        decimals: 1);
    diffDouble('micaTintOpacity', bCur.micaTintOpacity, bBase.micaTintOpacity);
    diffDouble('micaLuminosityOpacity', bCur.micaLuminosityOpacity,
        bBase.micaLuminosityOpacity);
    diffDouble('acrylicBlurSigma', bCur.acrylicBlurSigma, bBase.acrylicBlurSigma,
        decimals: 1);
    diffDouble(
        'acrylicTintOpacity', bCur.acrylicTintOpacity, bBase.acrylicTintOpacity);
    diffDouble('acrylicLuminosityOpacity', bCur.acrylicLuminosityOpacity,
        bBase.acrylicLuminosityOpacity);
    diffDouble('acrylicBaseTintOpacity', bCur.acrylicBaseTintOpacity,
        bBase.acrylicBaseTintOpacity);
    diffDouble('acrylicBaseLuminosityOpacity',
        bCur.acrylicBaseLuminosityOpacity, bBase.acrylicBaseLuminosityOpacity);
    diffDouble('accentAcrylicTintOpacity', bCur.accentAcrylicTintOpacity,
        bBase.accentAcrylicTintOpacity);
    diffDouble(
        'accentAcrylicLuminosityOpacity',
        bCur.accentAcrylicLuminosityOpacity,
        bBase.accentAcrylicLuminosityOpacity);
    diffDouble('thinAcrylicBlurSigma', bCur.thinAcrylicBlurSigma,
        bBase.thinAcrylicBlurSigma,
        decimals: 1);
    diffDouble('thinAcrylicTintOpacity', bCur.thinAcrylicTintOpacity,
        bBase.thinAcrylicTintOpacity);
    diffDouble('noiseOpacity', bCur.noiseOpacity, bBase.noiseOpacity,
        decimals: 3);

    if (backdropFields.isNotEmpty) {
      args.add(
        '  backdrops: theme.backdrops.copyWith(\n${backdropFields.join('\n')}\n  ),',
      );
    }

    if ((current.acrylicTintOpacity - base.acrylicTintOpacity).abs() > 0.005) {
      args.add(
        '  acrylicTintOpacity: ${current.acrylicTintOpacity.toStringAsFixed(2)},',
      );
    }
    if ((current.acrylicLuminosityOpacity - base.acrylicLuminosityOpacity)
            .abs() >
        0.005) {
      args.add(
        '  acrylicLuminosityOpacity: ${current.acrylicLuminosityOpacity.toStringAsFixed(2)},',
      );
    }

    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final backdrops = theme.backdrops;

    return Expander(
      header: const Text(
        'Materials & Backdrops — FluentBackdropTokens (All 13 properties)',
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
            value: backdrops.micaBlurSigma,
            min: 0,
            max: 100,
            onChanged: (final v) => onChanged(
              theme.copyWith(backdrops: backdrops.copyWith(micaBlurSigma: v)),
            ),
          ),
          ThemeSliderRow(
            label: 'micaTintOpacity',
            value: backdrops.micaTintOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(backdrops: backdrops.copyWith(micaTintOpacity: v)),
            ),
          ),
          ThemeSliderRow(
            label: 'micaLuminosityOpacity',
            value: backdrops.micaLuminosityOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(micaLuminosityOpacity: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'acrylicBlurSigma',
            value: backdrops.acrylicBlurSigma,
            min: 0,
            max: 100,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(acrylicBlurSigma: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'acrylicTintOpacity (synced w/ theme.acrylicTintOpacity)',
            value: backdrops.acrylicTintOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(acrylicTintOpacity: v),
                acrylicTintOpacity: v,
              ),
            ),
          ),
          ThemeSliderRow(
            label:
                'acrylicLuminosityOpacity (synced w/ theme.acrylicLuminosityOpacity)',
            value: backdrops.acrylicLuminosityOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(acrylicLuminosityOpacity: v),
                acrylicLuminosityOpacity: v,
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'acrylicBaseTintOpacity',
            value: backdrops.acrylicBaseTintOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(acrylicBaseTintOpacity: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'acrylicBaseLuminosityOpacity',
            value: backdrops.acrylicBaseLuminosityOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(acrylicBaseLuminosityOpacity: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'accentAcrylicTintOpacity',
            value: backdrops.accentAcrylicTintOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(accentAcrylicTintOpacity: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'accentAcrylicLuminosityOpacity',
            value: backdrops.accentAcrylicLuminosityOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(
                  accentAcrylicLuminosityOpacity: v,
                ),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'thinAcrylicBlurSigma',
            value: backdrops.thinAcrylicBlurSigma,
            min: 0,
            max: 100,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(thinAcrylicBlurSigma: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'thinAcrylicTintOpacity',
            value: backdrops.thinAcrylicTintOpacity,
            min: 0,
            max: 1,
            decimals: 2,
            onChanged: (final v) => onChanged(
              theme.copyWith(
                backdrops: backdrops.copyWith(thinAcrylicTintOpacity: v),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'noiseOpacity',
            value: backdrops.noiseOpacity,
            min: 0,
            max: 1,
            decimals: 3,
            onChanged: (final v) => onChanged(
              theme.copyWith(backdrops: backdrops.copyWith(noiseOpacity: v)),
            ),
          ),
        ],
      ),
    );
  }
}
