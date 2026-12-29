import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [ContentDialogThemeData] (all 10 properties)
/// and [TooltipThemeData] (all 9 properties), plus Dart serialization.
class OverlayThemeEditor extends StatelessWidget {
  const OverlayThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  void _mergeDialog(final ContentDialogThemeData patch) {
    onChanged(theme.copyWith(dialogTheme: theme.dialogTheme.merge(patch)));
  }

  void _mergeTooltip(final TooltipThemeData patch) {
    onChanged(theme.copyWith(tooltipTheme: theme.tooltipTheme.merge(patch)));
  }

  static List<String> serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];

    // 1. ContentDialogThemeData (all 10 properties)
    final dCur = current.dialogTheme;
    final dBase = base.dialogTheme;
    if (dCur != dBase) {
      final fields = <String>[];
      if (dCur.padding != dBase.padding && dCur.padding != null) {
        fields.add(
          '    padding: ${DartLiteralFormatters.formatEdgeInsets(dCur.padding!)},',
        );
      }
      if (dCur.titlePadding != dBase.titlePadding &&
          dCur.titlePadding != null) {
        fields.add(
          '    titlePadding: ${DartLiteralFormatters.formatEdgeInsets(dCur.titlePadding!)},',
        );
      }
      if (dCur.bodyPadding != dBase.bodyPadding && dCur.bodyPadding != null) {
        fields.add(
          '    bodyPadding: ${DartLiteralFormatters.formatEdgeInsets(dCur.bodyPadding!)},',
        );
      }
      if (dCur.decoration != dBase.decoration && dCur.decoration != null) {
        fields.add(
          '    decoration: ${DartLiteralFormatters.formatBoxDecoration(dCur.decoration!)},',
        );
      }
      if (dCur.barrierColor != dBase.barrierColor &&
          dCur.barrierColor != null) {
        fields.add(
          '    barrierColor: ${DartLiteralFormatters.formatColor(dCur.barrierColor!)},',
        );
      }
      if (dCur.titleStyle != dBase.titleStyle && dCur.titleStyle != null) {
        fields.add(
          '    titleStyle: ${DartLiteralFormatters.formatTextStyle(dCur.titleStyle!)},',
        );
      }
      if (dCur.bodyStyle != dBase.bodyStyle && dCur.bodyStyle != null) {
        fields.add(
          '    bodyStyle: ${DartLiteralFormatters.formatTextStyle(dCur.bodyStyle!)},',
        );
      }
      if (dCur.actionsDecoration != dBase.actionsDecoration &&
          dCur.actionsDecoration != null) {
        fields.add(
          '    actionsDecoration: ${DartLiteralFormatters.formatBoxDecoration(dCur.actionsDecoration!)},',
        );
      }
      if (dCur.actionsPadding != dBase.actionsPadding &&
          dCur.actionsPadding != null) {
        fields.add(
          '    actionsPadding: ${DartLiteralFormatters.formatEdgeInsets(dCur.actionsPadding!)},',
        );
      }
      if (dCur.actionsSpacing != dBase.actionsSpacing &&
          dCur.actionsSpacing != null) {
        fields.add(
          '    actionsSpacing: ${dCur.actionsSpacing!.toStringAsFixed(1)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  dialogTheme: ContentDialogThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    // 2. TooltipThemeData (all 9 properties)
    final tCur = current.tooltipTheme;
    final tBase = base.tooltipTheme;
    if (tCur != tBase) {
      final fields = <String>[];
      if (tCur.height != tBase.height && tCur.height != null) {
        fields.add('    height: ${tCur.height!.toStringAsFixed(1)},');
      }
      if (tCur.padding != tBase.padding && tCur.padding != null) {
        fields.add(
          '    padding: ${DartLiteralFormatters.formatEdgeInsets(tCur.padding!)},',
        );
      }
      if (tCur.margin != tBase.margin && tCur.margin != null) {
        fields.add(
          '    margin: ${DartLiteralFormatters.formatEdgeInsets(tCur.margin!)},',
        );
      }
      if (tCur.verticalOffset != tBase.verticalOffset &&
          tCur.verticalOffset != null) {
        fields.add(
          '    verticalOffset: ${tCur.verticalOffset!.toStringAsFixed(1)},',
        );
      }
      if (tCur.preferBelow != tBase.preferBelow && tCur.preferBelow != null) {
        fields.add('    preferBelow: ${tCur.preferBelow},');
      }
      if (tCur.decoration != tBase.decoration && tCur.decoration != null) {
        fields.add(
          '    decoration: ${DartLiteralFormatters.formatBoxDecoration(tCur.decoration!)},',
        );
      }
      if (tCur.textStyle != tBase.textStyle && tCur.textStyle != null) {
        fields.add(
          '    textStyle: ${DartLiteralFormatters.formatTextStyle(tCur.textStyle!)},',
        );
      }
      if (tCur.waitDuration != tBase.waitDuration &&
          tCur.waitDuration != null) {
        fields.add(
          '    waitDuration: ${DartLiteralFormatters.formatDuration(tCur.waitDuration!)},',
        );
      }
      if (tCur.showDuration != tBase.showDuration &&
          tCur.showDuration != null) {
        fields.add(
          '    showDuration: ${DartLiteralFormatters.formatDuration(tCur.showDuration!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  tooltipTheme: TooltipThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    return args;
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
                color:
                    dialog.barrierColor ??
                    Colors.grey[200].withValues(alpha: 0.8),
                onChanged: (final c) =>
                    _mergeDialog(ContentDialogThemeData(barrierColor: c)),
              ),
              ThemeSliderRow(
                label: 'actionsSpacing',
                value: dialog.actionsSpacing ?? 10.0,
                min: 0,
                max: 32,
                suffix: 'px',
                onChanged: (final v) =>
                    _mergeDialog(ContentDialogThemeData(actionsSpacing: v)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration:
                    dialog.decoration ??
                    BoxDecoration(
                      color: theme.menuColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                onChanged: (final box) =>
                    _mergeDialog(ContentDialogThemeData(decoration: box)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'actionsDecoration',
                decoration:
                    dialog.actionsDecoration ??
                    BoxDecoration(
                      color: theme.micaBackgroundColor,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(12),
                      ),
                    ),
                onChanged: (final box) => _mergeDialog(
                  ContentDialogThemeData(actionsDecoration: box),
                ),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'titleStyle',
                style: dialog.titleStyle ?? theme.typography.title,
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
                value: dialog.padding ?? const EdgeInsets.all(20),
                max: 48,
                onChanged: (final insets) =>
                    _mergeDialog(ContentDialogThemeData(padding: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'titlePadding',
                value: dialog.titlePadding ?? const EdgeInsets.only(bottom: 12),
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
                value: dialog.actionsPadding ?? const EdgeInsets.all(20),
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
                value: tooltip.padding ?? const EdgeInsets.fromLTRB(8, 5, 8, 7),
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
                      borderRadius: BorderRadius.circular(4),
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
                value: (tooltip.waitDuration?.inMilliseconds ?? 1000)
                    .toDouble(),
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
