import 'package:fluent_ui/fluent_ui.dart';

/// A labeled horizontal slider row displaying the current formatted value.
class ThemeSliderRow extends StatelessWidget {
  const ThemeSliderRow({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.suffix = '',
    this.decimals = 1,
    super.key,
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
    final clamped = value.clamp(min, max);
    final formatted = '${clamped.toStringAsFixed(decimals)}$suffix';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: Text(label, style: typography.body)),
            Text(formatted, style: typography.caption),
          ],
        ),
        Slider(
          value: clamped,
          min: min,
          max: max,
          label: formatted,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

/// A compact button showing a color swatch, label, and hex code that opens
/// a [Flyout] containing a [ColorPicker] and an optional reset action.
class ThemeColorSlotButton extends StatefulWidget {
  const ThemeColorSlotButton({
    required this.label,
    required this.color,
    required this.onChanged,
    this.onClear,
    super.key,
  });

  final String label;
  final Color color;
  final ValueChanged<Color> onChanged;
  final VoidCallback? onClear;

  @override
  State<ThemeColorSlotButton> createState() => _ThemeColorSlotButtonState();
}

class _ThemeColorSlotButtonState extends State<ThemeColorSlotButton> {
  final _flyoutController = FlyoutController();

  @override
  void dispose() {
    _flyoutController.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    final theme = FluentTheme.of(context);
    final hex = widget.color
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .toUpperCase();

    return FlyoutTarget(
      controller: _flyoutController,
      child: Button(
        onPressed: () {
          _flyoutController.showFlyout<void>(
            builder: (final flyoutContext) {
              return FlyoutContent(
                child: SizedBox(
                  width: 312,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              widget.label,
                              style: FluentTheme.of(
                                flyoutContext,
                              ).typography.bodyStrong,
                            ),
                          ),
                          if (widget.onClear != null)
                            Button(
                              onPressed: () {
                                widget.onClear!();
                                Navigator.of(flyoutContext).pop();
                              },
                              child: const Text('Reset'),
                            ),
                        ],
                      ),
                      ColorPicker(
                        color: widget.color,
                        onChanged: widget.onChanged,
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
                border: Border.all(color: theme.colors.neutralStroke1),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(widget.label),
                Text('#$hex', style: theme.typography.caption),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Edits an [EdgeInsetsGeometry] with individual Left, Top, Right, and Bottom
/// sliders plus quick-sync buttons.
class ThemeEdgeInsetsEditor extends StatelessWidget {
  const ThemeEdgeInsetsEditor({
    required this.label,
    required this.value,
    required this.onChanged,
    this.max = 48.0,
    super.key,
  });

  final String label;
  final EdgeInsetsGeometry? value;
  final ValueChanged<EdgeInsets> onChanged;
  final double max;

  @override
  Widget build(final BuildContext context) {
    final resolved = (value ?? EdgeInsets.zero).resolve(TextDirection.ltr);
    final typography = FluentTheme.of(context).typography;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: typography.bodyStrong),
            Wrap(
              spacing: 6,
              children: [
                Button(
                  onPressed: () => onChanged(EdgeInsets.zero),
                  child: const Text('Zero'),
                ),
                Button(
                  onPressed: () => onChanged(EdgeInsets.all(resolved.left)),
                  child: const Text('Sync All'),
                ),
              ],
            ),
          ],
        ),
        ThemeSliderRow(
          label: 'Left',
          value: resolved.left,
          min: 0,
          max: max,
          suffix: 'px',
          onChanged: (final v) => onChanged(resolved.copyWith(left: v)),
        ),
        ThemeSliderRow(
          label: 'Top',
          value: resolved.top,
          min: 0,
          max: max,
          suffix: 'px',
          onChanged: (final v) => onChanged(resolved.copyWith(top: v)),
        ),
        ThemeSliderRow(
          label: 'Right',
          value: resolved.right,
          min: 0,
          max: max,
          suffix: 'px',
          onChanged: (final v) => onChanged(resolved.copyWith(right: v)),
        ),
        ThemeSliderRow(
          label: 'Bottom',
          value: resolved.bottom,
          min: 0,
          max: max,
          suffix: 'px',
          onChanged: (final v) => onChanged(resolved.copyWith(bottom: v)),
        ),
      ],
    );
  }
}

/// Edits a uniform [BorderRadiusGeometry] with a slider and quick preset chips.
class ThemeBorderRadiusEditor extends StatelessWidget {
  const ThemeBorderRadiusEditor({
    required this.label,
    required this.value,
    required this.onChanged,
    this.max = 32.0,
    super.key,
  });

  final String label;
  final BorderRadiusGeometry? value;
  final ValueChanged<BorderRadius> onChanged;
  final double max;

  @override
  Widget build(final BuildContext context) {
    final resolved = (value ?? BorderRadius.zero).resolve(TextDirection.ltr);
    final current = resolved.topLeft.x;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        ThemeSliderRow(
          label: label,
          value: current,
          min: 0,
          max: max,
          suffix: 'px',
          onChanged: (final r) => onChanged(BorderRadius.circular(r)),
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final preset in const [0.0, 2.0, 4.0, 8.0, 12.0])
              Button(
                onPressed: () => onChanged(BorderRadius.circular(preset)),
                child: Text('${preset.toInt()}px'),
              ),
            Button(
              onPressed: () => onChanged(BorderRadius.circular(999)),
              child: const Text('Pill'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Edits a [Decoration] (treated as [BoxDecoration]) including fill color,
/// corner radius, border color, and border width.
class ThemeBoxDecorationEditor extends StatelessWidget {
  const ThemeBoxDecorationEditor({
    required this.label,
    required this.decoration,
    required this.onChanged,
    super.key,
  });

  final String label;
  final Decoration? decoration;
  final ValueChanged<BoxDecoration> onChanged;

  @override
  Widget build(final BuildContext context) {
    final theme = FluentTheme.of(context);
    final box = decoration is BoxDecoration
        ? decoration! as BoxDecoration
        : const BoxDecoration();

    final fillColor = box.color ?? theme.colors.surfaceCardDefault;
    final topBorder = box.border?.top ?? BorderSide.none;
    final borderColor = topBorder == BorderSide.none
        ? theme.colors.neutralStroke1
        : topBorder.color;
    final borderWidth = topBorder == BorderSide.none ? 0.0 : topBorder.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(label, style: theme.typography.bodyStrong),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ThemeColorSlotButton(
              label: 'Fill Color',
              color: fillColor,
              onChanged: (final c) => onChanged(box.copyWith(color: c)),
            ),
            ThemeColorSlotButton(
              label: 'Border Color',
              color: borderColor,
              onChanged: (final c) => onChanged(
                box.copyWith(
                  border: Border.all(
                    color: c,
                    width: borderWidth <= 0 ? 1.0 : borderWidth,
                  ),
                ),
              ),
            ),
          ],
        ),
        ThemeSliderRow(
          label: 'Border Width',
          value: borderWidth,
          min: 0,
          max: 6,
          suffix: 'px',
          onChanged: (final w) => onChanged(
            box.copyWith(
              border: w <= 0
                  ? const Border()
                  : Border.all(color: borderColor, width: w),
            ),
          ),
        ),
        ThemeBorderRadiusEditor(
          label: 'Corner Radius',
          value: box.borderRadius,
          onChanged: (final r) => onChanged(box.copyWith(borderRadius: r)),
        ),
      ],
    );
  }
}

/// Edits a [TextStyle] including font size, font weight, color, and letter spacing.
class ThemeTextStyleEditor extends StatelessWidget {
  const ThemeTextStyleEditor({
    required this.label,
    required this.style,
    required this.onChanged,
    super.key,
  });
  final String label;
  final TextStyle? style;
  final ValueChanged<TextStyle> onChanged;
  static const List<(String, FontWeight)> _weights = [
    ('Light (300)', FontWeight.w300),
    ('Regular (400)', FontWeight.w400),
    ('Medium (500)', FontWeight.w500),
    ('SemiBold (600)', FontWeight.w600),
    ('Bold (700)', FontWeight.w700),
  ];
  @override
  Widget build(final BuildContext context) {
    final theme = FluentTheme.of(context);
    final base =
        style ?? theme.typography.body ?? const TextStyle(fontSize: 14);
    final currentSize = base.fontSize ?? 14.0;
    final currentWeight = base.fontWeight ?? FontWeight.w400;
    final currentColor = base.color ?? theme.colors.neutralForeground1;
    final currentSpacing = base.letterSpacing ?? 0.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(label, style: theme.typography.bodyStrong),
        Row(
          spacing: 12,
          children: [
            ThemeColorSlotButton(
              label: 'Text Color',
              color: currentColor,
              onChanged: (final c) => onChanged(base.copyWith(color: c)),
            ),
            ComboBox(
              value: _weights.any((final w) => w.$2 == currentWeight)
                  ? currentWeight
                  : FontWeight.w400,
              onChanged: (final w) {
                if (w != null) {
                  onChanged(base.copyWith(fontWeight: w));
                }
              },
              items: [
                for (final (weightLabel, weightValue) in _weights)
                  ComboBoxItem(value: weightValue, child: Text(weightLabel)),
              ],
            ),
          ],
        ),
        ThemeSliderRow(
          label: 'Font Size',
          value: currentSize,
          min: 10,
          max: 48,
          suffix: 'px',
          onChanged: (final s) => onChanged(base.copyWith(fontSize: s)),
        ),
        ThemeSliderRow(
          label: 'Letter Spacing',
          value: currentSpacing,
          min: -1.0,
          max: 4.0,
          decimals: 2,
          onChanged: (final ls) => onChanged(base.copyWith(letterSpacing: ls)),
        ),
      ],
    );
  }
}
