import 'package:fluent_ui/fluent_ui.dart';

/// Expandable sub-theme editors for individual component theme overrides
/// (`ButtonThemeData`, `CheckboxThemeData`, `ToggleSwitchThemeData`,
/// `SliderThemeData`, `NavigationPaneThemeData`, `ContentDialogThemeData`,
/// and `TooltipThemeData`).
class ComponentThemesSection extends StatelessWidget {
  const ComponentThemesSection({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    return Expander(
      header: const Text(
        'Component Sub-Themes (Button, Controls, Navigation, Popups)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          _ButtonThemeEditor(theme: theme, onChanged: onChanged),
          _CheckboxAndToggleEditor(theme: theme, onChanged: onChanged),
          _SliderThemeEditor(theme: theme, onChanged: onChanged),
          _NavigationPaneThemeEditor(theme: theme, onChanged: onChanged),
          _DialogAndTooltipEditor(theme: theme, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _ButtonThemeEditor extends StatelessWidget {
  const _ButtonThemeEditor({required this.theme, required this.onChanged});

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    final defaultStyle = theme.buttonTheme.defaultButtonStyle;
    final currentShape = defaultStyle?.shape?.resolve({});
    final currentRadius = currentShape is RoundedRectangleBorder
        ? (currentShape.borderRadius.resolve(TextDirection.ltr).topLeft.x)
        : theme.radii.control;

    final currentPadding = defaultStyle?.padding?.resolve({});
    final horizontalPadding = currentPadding is EdgeInsets
        ? currentPadding.left
        : 12.0;

    return Expander(
      header: const Text('ButtonThemeData'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          _SliderRow(
            label: 'Default Button Corner Radius',
            value: currentRadius.clamp(0.0, 24.0),
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final radius) {
              final nextStyle = (defaultStyle ?? const ButtonStyle()).copyWith(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(radius),
                  ),
                ),
              );
              onChanged(
                theme.copyWith(
                  buttonTheme: theme.buttonTheme.merge(
                    ButtonThemeData(defaultButtonStyle: nextStyle),
                  ),
                ),
              );
            },
          ),
          _SliderRow(
            label: 'Horizontal Padding',
            value: horizontalPadding.clamp(4.0, 32.0),
            min: 4,
            max: 32,
            suffix: 'px',
            onChanged: (final pad) {
              final nextStyle = (defaultStyle ?? const ButtonStyle()).copyWith(
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: pad, vertical: 6),
                ),
              );
              onChanged(
                theme.copyWith(
                  buttonTheme: theme.buttonTheme.merge(
                    ButtonThemeData(defaultButtonStyle: nextStyle),
                  ),
                ),
              );
            },
          ),
          Button(
            onPressed: () =>
                onChanged(theme.copyWith(buttonTheme: const ButtonThemeData())),
            child: const Text('Reset ButtonThemeData'),
          ),
        ],
      ),
    );
  }
}

class _CheckboxAndToggleEditor extends StatelessWidget {
  const _CheckboxAndToggleEditor({
    required this.theme,
    required this.onChanged,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    final checkMargin = theme.checkboxTheme.margin?.horizontal ?? 0.0;
    final toggleMargin = theme.toggleSwitchTheme.margin?.horizontal ?? 0.0;

    return Expander(
      header: const Text('CheckboxThemeData & ToggleSwitchThemeData'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          _SliderRow(
            label: 'Checkbox Horizontal Margin',
            value: (checkMargin / 2).clamp(0.0, 16.0),
            min: 0,
            max: 16,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(
                checkboxTheme: theme.checkboxTheme.merge(
                  CheckboxThemeData(
                    margin: EdgeInsets.symmetric(horizontal: v),
                  ),
                ),
              ),
            ),
          ),
          _SliderRow(
            label: 'ToggleSwitch Horizontal Margin',
            value: (toggleMargin / 2).clamp(0.0, 16.0),
            min: 0,
            max: 16,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(
                toggleSwitchTheme: theme.toggleSwitchTheme.merge(
                  ToggleSwitchThemeData(
                    margin: EdgeInsets.symmetric(horizontal: v),
                  ),
                ),
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(checkboxTheme: const CheckboxThemeData()),
                ),
                child: const Text('Reset CheckboxThemeData'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: const ToggleSwitchThemeData(),
                  ),
                ),
                child: const Text('Reset ToggleSwitchThemeData'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SliderThemeEditor extends StatelessWidget {
  const _SliderThemeEditor({required this.theme, required this.onChanged});

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    final thumbRadius = theme.sliderTheme.thumbRadius?.resolve({}) ?? 10.0;
    final trackHeight = theme.sliderTheme.trackHeight?.resolve({}) ?? 4.0;

    return Expander(
      header: const Text('SliderThemeData'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          _SliderRow(
            label: 'Thumb Radius',
            value: thumbRadius.clamp(4.0, 18.0),
            min: 4,
            max: 18,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(
                sliderTheme: theme.sliderTheme.merge(
                  SliderThemeData(thumbRadius: WidgetStatePropertyAll(v)),
                ),
              ),
            ),
          ),
          _SliderRow(
            label: 'Track Height',
            value: trackHeight.clamp(2.0, 12.0),
            min: 2,
            max: 12,
            suffix: 'px',
            onChanged: (final v) => onChanged(
              theme.copyWith(
                sliderTheme: theme.sliderTheme.merge(
                  SliderThemeData(trackHeight: WidgetStatePropertyAll(v)),
                ),
              ),
            ),
          ),
          Button(
            onPressed: () =>
                onChanged(theme.copyWith(sliderTheme: const SliderThemeData())),
            child: const Text('Reset SliderThemeData'),
          ),
        ],
      ),
    );
  }
}

class _NavigationPaneThemeEditor extends StatelessWidget {
  const _NavigationPaneThemeEditor({
    required this.theme,
    required this.onChanged,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    final bgColor =
        theme.navigationPaneTheme.backgroundColor ??
        theme.colors.neutralBackground2;

    return Expander(
      header: const Text('NavigationPaneThemeData'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    navigationPaneTheme: theme.navigationPaneTheme.merge(
                      NavigationPaneThemeData(
                        backgroundColor: theme.colors.neutralBackground1,
                      ),
                    ),
                  ),
                ),
                child: const Text('Use Background 1'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    navigationPaneTheme: theme.navigationPaneTheme.merge(
                      NavigationPaneThemeData(
                        backgroundColor: theme.colors.neutralBackground3,
                      ),
                    ),
                  ),
                ),
                child: const Text('Use Background 3'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    navigationPaneTheme: theme.navigationPaneTheme.merge(
                      NavigationPaneThemeData(
                        backgroundColor: bgColor.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
                ),
                child: const Text('Translucent Pane'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    navigationPaneTheme: const NavigationPaneThemeData(),
                  ),
                ),
                child: const Text('Reset NavigationPaneThemeData'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DialogAndTooltipEditor extends StatelessWidget {
  const _DialogAndTooltipEditor({
    required this.theme,
    required this.onChanged,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  @override
  Widget build(final BuildContext context) {
    final waitMs =
        theme.tooltipTheme.waitDuration?.inMilliseconds.toDouble() ?? 500.0;
    return Expander(
      header: const Text('ContentDialogThemeData & TooltipThemeData'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          _SliderRow(
            label: 'Tooltip Wait Duration',
            value: waitMs.clamp(0.0, 1500.0),
            min: 0,
            max: 1500,
            suffix: 'ms',
            decimals: 0,
            onChanged: (final ms) => onChanged(
              theme.copyWith(
                tooltipTheme: theme.tooltipTheme.merge(
                  TooltipThemeData(
                    waitDuration: Duration(milliseconds: ms.round()),
                  ),
                ),
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    dialogTheme: theme.dialogTheme.merge(
                      ContentDialogThemeData(
                        barrierColor: Colors.black.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                ),
                child: const Text('Stronger Dialog Barrier'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    dialogTheme: const ContentDialogThemeData(),
                    tooltipTheme: const TooltipThemeData(),
                  ),
                ),
                child: const Text('Reset Dialog & Tooltip Themes'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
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
  final ValueChanged<double> onChanged;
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
