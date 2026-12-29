import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [ButtonThemeData] (all 6 [ButtonStyle] variants)
/// and [ToggleButtonThemeData] (both [ButtonStyle] variants), exposing all 8
/// [ButtonStyle] properties (textStyle, backgroundColor, foregroundColor,
/// shadowColor, elevation, padding, shape, and iconSize), plus Dart serialization.
class ButtonThemeEditor extends StatelessWidget {
  const ButtonThemeEditor({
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

    final bCur = current.buttonTheme;
    final bBase = base.buttonTheme;
    if (bCur != bBase) {
      final fields = <String>[];
      void addStyle(
        final String name,
        final ButtonStyle? c,
        final ButtonStyle? b,
      ) {
        final serialized = DartLiteralFormatters.formatButtonStyle(c, b);
        if (serialized != null) {
          fields.add('    $name: $serialized,');
        }
      }

      addStyle(
        'defaultButtonStyle',
        bCur.defaultButtonStyle,
        bBase.defaultButtonStyle,
      );
      addStyle(
        'filledButtonStyle',
        bCur.filledButtonStyle,
        bBase.filledButtonStyle,
      );
      addStyle(
        'hyperlinkButtonStyle',
        bCur.hyperlinkButtonStyle,
        bBase.hyperlinkButtonStyle,
      );
      addStyle(
        'outlinedButtonStyle',
        bCur.outlinedButtonStyle,
        bBase.outlinedButtonStyle,
      );
      addStyle(
        'iconButtonStyle',
        bCur.iconButtonStyle,
        bBase.iconButtonStyle,
      );
      addStyle(
        'smallIconButtonStyle',
        bCur.smallIconButtonStyle,
        bBase.smallIconButtonStyle,
      );

      if (fields.isNotEmpty) {
        args.add('  buttonTheme: ButtonThemeData(\n${fields.join('\n')}\n  ),');
      }
    }

    final tCur = current.toggleButtonTheme;
    final tBase = base.toggleButtonTheme;
    if (tCur != tBase) {
      final fields = <String>[];
      final checkedStr = DartLiteralFormatters.formatButtonStyle(
        tCur.checkedButtonStyle,
        tBase.checkedButtonStyle,
      );
      if (checkedStr != null) {
        fields.add('    checkedButtonStyle: $checkedStr,');
      }
      final uncheckedStr = DartLiteralFormatters.formatButtonStyle(
        tCur.uncheckedButtonStyle,
        tBase.uncheckedButtonStyle,
      );
      if (uncheckedStr != null) {
        fields.add('    uncheckedButtonStyle: $uncheckedStr,');
      }

      if (fields.isNotEmpty) {
        args.add(
          '  toggleButtonTheme: ToggleButtonThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final buttonTheme = theme.buttonTheme;
    final defaultRadius = theme.radii.control;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('ButtonThemeData (All 6 ButtonStyle Variants)'),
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
                      smallIconButtonStyle: buttonTheme.smallIconButtonStyle,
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
                      smallIconButtonStyle: buttonTheme.smallIconButtonStyle,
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
                      smallIconButtonStyle: buttonTheme.smallIconButtonStyle,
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
                      smallIconButtonStyle: buttonTheme.smallIconButtonStyle,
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
                      smallIconButtonStyle: buttonTheme.smallIconButtonStyle,
                    ),
                  ),
                ),
              ),
              _ButtonStyleVariantExpander(
                title: 'smallIconButtonStyle',
                style: buttonTheme.smallIconButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    buttonTheme: buttonTheme.merge(
                      ButtonThemeData(smallIconButtonStyle: next),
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
                      iconButtonStyle: buttonTheme.iconButtonStyle,
                      smallIconButtonStyle: null,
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
          header: const Text('ToggleButtonThemeData (Both Variants)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              _ButtonStyleVariantExpander(
                title: 'checkedButtonStyle',
                style: theme.toggleButtonTheme.checkedButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: theme.toggleButtonTheme.merge(
                      ToggleButtonThemeData(checkedButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: ToggleButtonThemeData(
                      checkedButtonStyle: null,
                      uncheckedButtonStyle:
                          theme.toggleButtonTheme.uncheckedButtonStyle,
                    ),
                  ),
                ),
              ),
              _ButtonStyleVariantExpander(
                title: 'uncheckedButtonStyle',
                style: theme.toggleButtonTheme.uncheckedButtonStyle,
                fallbackRadius: defaultRadius,
                onStyleChanged: (final next) => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: theme.toggleButtonTheme.merge(
                      ToggleButtonThemeData(uncheckedButtonStyle: next),
                    ),
                  ),
                ),
                onReset: () => onChanged(
                  theme.copyWith(
                    toggleButtonTheme: ToggleButtonThemeData(
                      checkedButtonStyle:
                          theme.toggleButtonTheme.checkedButtonStyle,
                      uncheckedButtonStyle: null,
                    ),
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
  final ValueChanged<ButtonStyle> onStyleChanged;
  final VoidCallback onReset;
  @override
  Widget build(final BuildContext context) {
    final theme = FluentTheme.of(context);
    final base = style ?? const ButtonStyle();
    final bgColor =
        base.backgroundColor?.resolve({}) ?? theme.colors.surfaceCardDefault;
    final fgColor =
        base.foregroundColor?.resolve({}) ?? theme.colors.neutralForeground1;
    final shadowColor = base.shadowColor?.resolve({}) ?? theme.shadowColor;
    final currentShape = base.shape?.resolve({});
    final side = currentShape is OutlinedBorder
        ? currentShape.side
        : BorderSide.none;
    final borderColor = side == BorderSide.none
        ? theme.colors.neutralStroke1
        : side.color;
    final borderWidth = side == BorderSide.none ? 1.0 : side.width;
    final currentRadius = currentShape is RoundedRectangleBorder
        ? currentShape.borderRadius.resolve(TextDirection.ltr)
        : BorderRadius.circular(fallbackRadius);
    final currentPadding = base.padding?.resolve({});
    final currentElevation = base.elevation?.resolve({}) ?? 0.0;
    final currentIconSize = base.iconSize?.resolve({}) ?? 16.0;
    final currentTextStyle = base.textStyle?.resolve({});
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
                label: 'shadowColor',
                color: shadowColor,
                onChanged: (final c) => onStyleChanged(
                  base.copyWith(shadowColor: WidgetStatePropertyAll(c)),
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
          ThemeSliderRow(
            label: 'iconSize',
            value: currentIconSize,
            min: 8,
            max: 32,
            suffix: 'px',
            onChanged: (final s) => onStyleChanged(
              base.copyWith(iconSize: WidgetStatePropertyAll(s)),
            ),
          ),
          const Divider(),
          ThemeTextStyleEditor(
            label: 'textStyle',
            style: currentTextStyle,
            onChanged: (final ts) => onStyleChanged(
              base.copyWith(textStyle: WidgetStatePropertyAll(ts)),
            ),
          ),
          Button(onPressed: onReset, child: Text('Reset $title')),
        ],
      ),
    );
  }
}
