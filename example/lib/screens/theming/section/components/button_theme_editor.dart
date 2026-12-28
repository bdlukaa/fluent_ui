import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [ButtonThemeData] (all 5 [ButtonStyle] variants)
/// and [ToggleButtonThemeData].
class ButtonThemeEditor extends StatelessWidget {
  const ButtonThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
  @override
  Widget build(final BuildContext context) {
    final buttonTheme = theme.buttonTheme;
    final defaultRadius = theme.radii.control;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('ButtonThemeData (All 5 ButtonStyle Variants)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              _ButtonStyleVariantExpander(
                title: 'defaultButtonStyle',
                style: buttonTheme.defaultButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    buttonTheme: buttonTheme.merge(
                      ButtonThemeData(defaultButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    buttonTheme: ButtonThemeData(
                      defaultButtonStyle: null,
                      filledButtonStyle: buttonTheme.filledButtonStyle,
                      hyperlinkButtonStyle: buttonTheme.hyperlinkButtonStyle,
                      outlinedButtonStyle: buttonTheme.outlinedButtonStyle,
                      iconButtonStyle: buttonTheme.iconButtonStyle,
                    ),
                  ),
                ),
              ),
              _ButtonStyleVariantExpander(
                title: 'filledButtonStyle',
                style: buttonTheme.filledButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    buttonTheme: buttonTheme.merge(
                      ButtonThemeData(filledButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    buttonTheme: ButtonThemeData(
                      defaultButtonStyle: buttonTheme.defaultButtonStyle,
                      filledButtonStyle: null,
                      hyperlinkButtonStyle: buttonTheme.hyperlinkButtonStyle,
                      outlinedButtonStyle: buttonTheme.outlinedButtonStyle,
                      iconButtonStyle: buttonTheme.iconButtonStyle,
                    ),
                  ),
                ),
              ),
              _ButtonStyleVariantExpander(
                title: 'hyperlinkButtonStyle',
                style: buttonTheme.hyperlinkButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    buttonTheme: buttonTheme.merge(
                      ButtonThemeData(hyperlinkButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    buttonTheme: ButtonThemeData(
                      defaultButtonStyle: buttonTheme.defaultButtonStyle,
                      filledButtonStyle: buttonTheme.filledButtonStyle,
                      hyperlinkButtonStyle: null,
                      outlinedButtonStyle: buttonTheme.outlinedButtonStyle,
                      iconButtonStyle: buttonTheme.iconButtonStyle,
                    ),
                  ),
                ),
              ),
              _ButtonStyleVariantExpander(
                title: 'outlinedButtonStyle',
                style: buttonTheme.outlinedButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    buttonTheme: buttonTheme.merge(
                      ButtonThemeData(outlinedButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    buttonTheme: ButtonThemeData(
                      defaultButtonStyle: buttonTheme.defaultButtonStyle,
                      filledButtonStyle: buttonTheme.filledButtonStyle,
                      hyperlinkButtonStyle: buttonTheme.hyperlinkButtonStyle,
                      outlinedButtonStyle: null,
                      iconButtonStyle: buttonTheme.iconButtonStyle,
                    ),
                  ),
                ),
              ),
              _ButtonStyleVariantExpander(
                title: 'iconButtonStyle',
                style: buttonTheme.iconButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    buttonTheme: buttonTheme.merge(
                      ButtonThemeData(iconButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    buttonTheme: ButtonThemeData(
                      defaultButtonStyle: buttonTheme.defaultButtonStyle,
                      filledButtonStyle: buttonTheme.filledButtonStyle,
                      hyperlinkButtonStyle: buttonTheme.hyperlinkButtonStyle,
                      outlinedButtonStyle: buttonTheme.outlinedButtonStyle,
                      iconButtonStyle: null,
                    ),
                  ),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(buttonTheme: const ButtonThemeData()),
                ),
                child: const Text('Reset All ButtonThemeData'),
              ),
            ],
          ),
        ),
        Expander(
          header: const Text('ToggleButtonThemeData'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              _ButtonStyleVariantExpander(
                title: 'defaultButtonStyle',
                style: theme.toggleButtonTheme.defaultButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: theme.toggleButtonTheme.merge(
                      ToggleButtonThemeData(defaultButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: const ToggleButtonThemeData(),
                  ),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: const ToggleButtonThemeData(),
                  ),
                ),
                child: const Text('Reset ToggleButtonThemeData'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ButtonStyleVariantExpander extends StatelessWidget {
  const _ButtonStyleVariantExpander({
    required this.title,
    required this.style,
    required this.fallbackRadius,
    required this.onStyleChanged,
    required this.onReset,
  });
  final String title;
  final ButtonStyle? style;
  final double fallbackRadius;
  final ValueChanged onStyleChanged;
  final VoidCallback onReset;
  @override
  Widget build(final BuildContext context) {
    final theme = FluentTheme.of(context);
    final base = style ?? const ButtonStyle();
    final bgColor =
        base.backgroundColor?.resolve({}) ?? theme.colors.surfaceCardDefault;
    final fgColor =
        base.foregroundColor?.resolve({}) ?? theme.colors.neutralForeground1;
    final side = base.shape?.resolve({})?.side ?? BorderSide.none;
    final borderColor = side == BorderSide.none
        ? theme.colors.neutralStroke1
        : side.color;
    final borderWidth = side == BorderSide.none ? 1.0 : side.width;
    final currentShape = base.shape?.resolve({});
    final currentRadius = currentShape is RoundedRectangleBorder
        ? currentShape.borderRadius.resolve(TextDirection.ltr)
        : BorderRadius.circular(fallbackRadius);
    final currentPadding = base.padding?.resolve({});
    final currentElevation = base.elevation?.resolve({}) ?? 0.0;
    return Expander(
      header: Text(title),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ThemeColorSlotButton(
                label: 'backgroundColor',
                color: bgColor,
                onChanged: (final c) => onStyleChanged(
                  base.copyWith(backgroundColor: WidgetStatePropertyAll(c)),
                ),
              ),
              ThemeColorSlotButton(
                label: 'foregroundColor',
                color: fgColor,
                onChanged: (final c) => onStyleChanged(
                  base.copyWith(foregroundColor: WidgetStatePropertyAll(c)),
                ),
              ),
              ThemeColorSlotButton(
                label: 'border / side color',
                color: borderColor,
                onChanged: (final c) => onStyleChanged(
                  base.copyWith(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: currentRadius,
                        side: BorderSide(color: c, width: borderWidth),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          ThemeSliderRow(
            label: 'border / side width',
            value: borderWidth,
            min: 0,
            max: 6,
            suffix: 'px',
            onChanged: (final w) => onStyleChanged(
              base.copyWith(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: currentRadius,
                    side: w <= 0
                        ? BorderSide.none
                        : BorderSide(color: borderColor, width: w),
                  ),
                ),
              ),
            ),
          ),
          ThemeBorderRadiusEditor(
            label: 'shape / borderRadius',
            value: currentRadius,
            onChanged: (final r) => onStyleChanged(
              base.copyWith(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(borderRadius: r, side: side),
                ),
              ),
            ),
          ),
          ThemeEdgeInsetsEditor(
            label: 'padding',
            value:
                currentPadding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            max: 32,
            onChanged: (final insets) => onStyleChanged(
              base.copyWith(padding: WidgetStatePropertyAll(insets)),
            ),
          ),
          ThemeSliderRow(
            label: 'elevation',
            value: currentElevation,
            min: 0,
            max: 24,
            onChanged: (final e) => onStyleChanged(
              base.copyWith(elevation: WidgetStatePropertyAll(e)),
            ),
          ),
          Button(onPressed: onReset, child: Text('Reset $title')),
        ],
      ),
    );
  }
}
