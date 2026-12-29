import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for all 9 properties of [SliderThemeData],
/// plus Dart serialization.
class SliderThemeEditor extends StatelessWidget {
  const SliderThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  void _mergeSlider(final SliderThemeData patch) {
    onChanged(theme.copyWith(sliderTheme: theme.sliderTheme.merge(patch)));
  }

  static String? serialize(
    final SliderThemeData current,
    final SliderThemeData base,
  ) {
    if (current == base) return null;
    final fields = <String>[];

    final thumbRadius = current.thumbRadius?.resolve({});
    if (thumbRadius != base.thumbRadius?.resolve({}) && thumbRadius != null) {
      fields.add(
        '    thumbRadius: WidgetStatePropertyAll(${thumbRadius.toStringAsFixed(1)}),',
      );
    }

    final trackHeight = current.trackHeight?.resolve({});
    if (trackHeight != base.trackHeight?.resolve({}) && trackHeight != null) {
      fields.add(
        '    trackHeight: WidgetStatePropertyAll(${trackHeight.toStringAsFixed(2)}),',
      );
    }

    if (current.useThumbBall != base.useThumbBall &&
        current.useThumbBall != null) {
      fields.add('    useThumbBall: ${current.useThumbBall},');
    }

    final innerFactor = current.thumbBallInnerFactor?.resolve({});
    if (innerFactor != base.thumbBallInnerFactor?.resolve({}) &&
        innerFactor != null) {
      fields.add(
        '    thumbBallInnerFactor: WidgetStatePropertyAll(${innerFactor.toStringAsFixed(2)}),',
      );
    }

    final thumbColor = current.thumbColor?.resolve({});
    if (thumbColor != base.thumbColor?.resolve({}) && thumbColor != null) {
      fields.add(
        '    thumbColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(thumbColor)}),',
      );
    }

    final activeColor = current.activeColor?.resolve({});
    if (activeColor != base.activeColor?.resolve({}) && activeColor != null) {
      fields.add(
        '    activeColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(activeColor)}),',
      );
    }

    final inactiveColor = current.inactiveColor?.resolve({});
    if (inactiveColor != base.inactiveColor?.resolve({}) &&
        inactiveColor != null) {
      fields.add(
        '    inactiveColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(inactiveColor)}),',
      );
    }

    if (current.labelBackgroundColor != base.labelBackgroundColor &&
        current.labelBackgroundColor != null) {
      fields.add(
        '    labelBackgroundColor: ${DartLiteralFormatters.formatColor(current.labelBackgroundColor!)},',
      );
    }

    if (current.labelForegroundColor != base.labelForegroundColor &&
        current.labelForegroundColor != null) {
      fields.add(
        '    labelForegroundColor: ${DartLiteralFormatters.formatColor(current.labelForegroundColor!)},',
      );
    }

    if (current.margin != base.margin && current.margin != null) {
      fields.add(
        '    margin: ${DartLiteralFormatters.formatEdgeInsets(current.margin!)},',
      );
    }

    if (fields.isEmpty) return null;
    return 'SliderThemeData(\n${fields.join('\n')}\n  )';
  }

  @override
  Widget build(final BuildContext context) {
    final slider = theme.sliderTheme;
    final colors = theme.colors;
    final thumbRadius = slider.thumbRadius?.resolve({}) ?? 10.0;
    final trackHeight = slider.trackHeight?.resolve({}) ?? 3.75;
    final thumbBallInnerFactor =
        slider.thumbBallInnerFactor?.resolve({}) ?? 0.5;
    final thumbColor =
        slider.thumbColor?.resolve({}) ?? theme.accentColor.normal;
    final activeColor =
        slider.activeColor?.resolve({}) ?? theme.accentColor.normal;
    final inactiveColor =
        slider.inactiveColor?.resolve({}) ?? colors.neutralStroke1;
    final labelBackgroundColor =
        slider.labelBackgroundColor ?? colors.surfaceCardDefault;
    final labelForegroundColor =
        slider.labelForegroundColor ?? colors.neutralForeground1;
    return Expander(
      header: const Text('SliderThemeData (All 9 properties)'),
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
            decimals: 2,
            suffix: 'px',
            onChanged: (final v) => _mergeSlider(
              SliderThemeData(trackHeight: WidgetStatePropertyAll(v)),
            ),
          ),
          ToggleSwitch(
            checked: slider.useThumbBall ?? true,
            content: const Text('useThumbBall'),
            onChanged: (final v) =>
                _mergeSlider(SliderThemeData(useThumbBall: v)),
          ),
          ThemeSliderRow(
            label: 'thumbBallInnerFactor',
            value: thumbBallInnerFactor,
            min: 0.1,
            max: 1,
            decimals: 2,
            onChanged: (final v) => _mergeSlider(
              SliderThemeData(thumbBallInnerFactor: WidgetStatePropertyAll(v)),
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
                label: 'labelForegroundColor',
                color: labelForegroundColor,
                onChanged: (final c) =>
                    _mergeSlider(SliderThemeData(labelForegroundColor: c)),
              ),
            ],
          ),
          const Divider(),
          ThemeEdgeInsetsEditor(
            label: 'margin',
            value: slider.margin,
            max: 24,
            onChanged: (final insets) =>
                _mergeSlider(SliderThemeData(margin: insets)),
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
