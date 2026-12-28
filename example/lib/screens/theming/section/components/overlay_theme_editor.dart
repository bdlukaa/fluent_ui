import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [ContentDialogThemeData] (all 10 properties)
/// and [TooltipThemeData] (all 9 properties).
class OverlayThemeEditor extends StatelessWidget {
  const OverlayThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
  void _mergeDialog(final ContentDialogThemeData patch) {
    onChanged(theme.copyWith(dialogTheme: theme.dialogTheme.merge(patch)));
  }

  void _mergeTooltip(final TooltipThemeData patch) {
    onChanged(theme.copyWith(tooltipTheme: theme.tooltipTheme.merge(patch)));
  }

  @override
  Widget build(final BuildContext context) {
    final dialog = theme.dialogTheme;
    final tooltip = theme.tooltipTheme;
    final colors = theme.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('ContentDialogThemeData (All 10 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeColorSlotButton(
                label: 'barrierColor',
                color: dialog.barrierColor ?? const Color(0x4D000000),
                onChanged: (final c) =>
                    _mergeDialog(ContentDialogThemeData(barrierColor: c)),
              ),
              ThemeSliderRow(
                label: 'actionsSpacing',
                value: dialog.actionsSpacing ?? 8.0,
                min: 0,
                max: 32,
                suffix: 'px',
                onChanged: (final v) =>
                    _mergeDialog(ContentDialogThemeData(actionsSpacing: v)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration: dialog.decoration,
                onChanged: (final box) =>
                    _mergeDialog(ContentDialogThemeData(decoration: box)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'actionsDecoration',
                decoration: dialog.actionsDecoration,
                onChanged: (final box) => _mergeDialog(
                  ContentDialogThemeData(actionsDecoration: box),
                ),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'titleStyle',
                style: dialog.titleStyle ?? theme.typography.subtitle,
                onChanged: (final s) =>
                    _mergeDialog(ContentDialogThemeData(titleStyle: s)),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'bodyStyle',
                style: dialog.bodyStyle ?? theme.typography.body,
                onChanged: (final s) =>
                    _mergeDialog(ContentDialogThemeData(bodyStyle: s)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'padding',
                value: dialog.padding,
                max: 48,
                onChanged: (final insets) =>
                    _mergeDialog(ContentDialogThemeData(padding: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'titlePadding',
                value: dialog.titlePadding,
                max: 36,
                onChanged: (final insets) =>
                    _mergeDialog(ContentDialogThemeData(titlePadding: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'bodyPadding',
                value: dialog.bodyPadding,
                max: 36,
                onChanged: (final insets) =>
                    _mergeDialog(ContentDialogThemeData(bodyPadding: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'actionsPadding',
                value: dialog.actionsPadding,
                max: 36,
                onChanged: (final insets) => _mergeDialog(
                  ContentDialogThemeData(actionsPadding: insets),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(dialogTheme: const ContentDialogThemeData()),
                ),
                child: const Text('Reset ContentDialogThemeData'),
              ),
            ],
          ),
        ),
        Expander(
          header: const Text('TooltipThemeData (All 9 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeSliderRow(
                label: 'height',
                value: tooltip.height ?? 32.0,
                min: 16,
                max: 80,
                suffix: 'px',
                onChanged: (final v) =>
                    _mergeTooltip(TooltipThemeData(height: v)),
              ),
              ThemeSliderRow(
                label: 'verticalOffset',
                value: tooltip.verticalOffset ?? 24.0,
                min: 0,
                max: 48,
                suffix: 'px',
                onChanged: (final v) =>
                    _mergeTooltip(TooltipThemeData(verticalOffset: v)),
              ),
              ToggleSwitch(
                checked: tooltip.preferBelow ?? false,
                content: const Text('preferBelow'),
                onChanged: (final v) =>
                    _mergeTooltip(TooltipThemeData(preferBelow: v)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'padding',
                value: tooltip.padding,
                max: 24,
                onChanged: (final insets) =>
                    _mergeTooltip(TooltipThemeData(padding: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'margin',
                value: tooltip.margin,
                max: 24,
                onChanged: (final insets) =>
                    _mergeTooltip(TooltipThemeData(margin: insets)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration:
                    tooltip.decoration ??
                    BoxDecoration(
                      color: colors.surfaceCardDefault,
                      borderRadius: BorderRadius.circular(theme.radii.overlay),
                    ),
                onChanged: (final box) =>
                    _mergeTooltip(TooltipThemeData(decoration: box)),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'textStyle',
                style: tooltip.textStyle ?? theme.typography.caption,
                onChanged: (final s) =>
                    _mergeTooltip(TooltipThemeData(textStyle: s)),
              ),
              const Divider(),
              ThemeSliderRow(
                label: 'waitDuration',
                value: (tooltip.waitDuration?.inMilliseconds ?? 500).toDouble(),
                min: 0,
                max: 2000,
                decimals: 0,
                suffix: 'ms',
                onChanged: (final ms) => _mergeTooltip(
                  TooltipThemeData(
                    waitDuration: Duration(milliseconds: ms.round()),
                  ),
                ),
              ),
              ThemeSliderRow(
                label: 'showDuration',
                value: (tooltip.showDuration?.inMilliseconds ?? 1500)
                    .toDouble(),
                min: 200,
                max: 5000,
                decimals: 0,
                suffix: 'ms',
                onChanged: (final ms) => _mergeTooltip(
                  TooltipThemeData(
                    showDuration: Duration(milliseconds: ms.round()),
                  ),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(tooltipTheme: const TooltipThemeData()),
                ),
                child: const Text('Reset TooltipThemeData'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
