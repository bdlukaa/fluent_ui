import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for all 8 properties of [SliderThemeData].
class SliderThemeEditor extends StatelessWidget {
  const SliderThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
  void _mergeSlider(final SliderThemeData patch) {
    onChanged(theme.copyWith(sliderTheme: theme.sliderTheme.merge(patch)));
  }

  @override
  Widget build(final BuildContext context) {
    final slider = theme.sliderTheme;
    final colors = theme.colors;
    final thumbRadius = slider.thumbRadius?.resolve({}) ?? 10.0;
    final trackHeight = slider.trackHeight?.resolve({}) ?? 4.0;
    final thumbColor =
        slider.thumbColor?.resolve({}) ?? theme.accentColor.normal;
    final activeColor =
        slider.activeColor?.resolve({}) ?? theme.accentColor.normal;
    final inactiveColor =
        slider.inactiveColor?.resolve({}) ?? colors.neutralStroke1;
    final disabledActiveColor =
        slider.disabledActiveColor?.resolve({}) ??
        colors.neutralForegroundDisabled;
    final disabledInactiveColor =
        slider.disabledInactiveColor?.resolve({}) ??
        colors.neutralBackgroundDisabled;
    final labelBackgroundColor =
        slider.labelBackgroundColor ?? colors.surfaceCardDefault;
    return Expander(
      header: const Text('SliderThemeData (All 8 properties)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ThemeSliderRow(
            label: 'thumbRadius',
            value: thumbRadius,
            min: 4,
            max: 20,
            suffix: 'px',
            onChanged: (final v) => _mergeSlider(
              SliderThemeData(thumbRadius: WidgetStatePropertyAll(v)),
            ),
          ),
          ThemeSliderRow(
            label: 'trackHeight',
            value: trackHeight,
            min: 2,
            max: 14,
            suffix: 'px',
            onChanged: (final v) => _mergeSlider(
              SliderThemeData(trackHeight: WidgetStatePropertyAll(v)),
            ),
          ),
          const Divider(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ThemeColorSlotButton(
                label: 'thumbColor',
                color: thumbColor,
                onChanged: (final c) => _mergeSlider(
                  SliderThemeData(thumbColor: WidgetStatePropertyAll(c)),
                ),
              ),
              ThemeColorSlotButton(
                label: 'activeColor',
                color: activeColor,
                onChanged: (final c) => _mergeSlider(
                  SliderThemeData(activeColor: WidgetStatePropertyAll(c)),
                ),
              ),
              ThemeColorSlotButton(
                label: 'inactiveColor',
                color: inactiveColor,
                onChanged: (final c) => _mergeSlider(
                  SliderThemeData(inactiveColor: WidgetStatePropertyAll(c)),
                ),
              ),
              ThemeColorSlotButton(
                label: 'labelBackgroundColor',
                color: labelBackgroundColor,
                onChanged: (final c) =>
                    _mergeSlider(SliderThemeData(labelBackgroundColor: c)),
              ),
              ThemeColorSlotButton(
                label: 'disabledActiveColor',
                color: disabledActiveColor,
                onChanged: (final c) => _mergeSlider(
                  SliderThemeData(
                    disabledActiveColor: WidgetStatePropertyAll(c),
                  ),
                ),
              ),
              ThemeColorSlotButton(
                label: 'disabledInactiveColor',
                color: disabledInactiveColor,
                onChanged: (final c) => _mergeSlider(
                  SliderThemeData(
                    disabledInactiveColor: WidgetStatePropertyAll(c),
                  ),
                ),
              ),
            ],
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
