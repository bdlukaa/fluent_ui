import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [InfoBarThemeData] (all 7 properties including
/// `closeButtonStyle`) and [DividerThemeData] (all 4 properties), plus Dart serialization.
class FeedbackLayoutThemeEditor extends StatelessWidget {
  const FeedbackLayoutThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static const List<(String, IconData)> _infoIcons = [
    ('Info (Default)', FluentIcons.info),
    ('StatusCircleInfo', FluentIcons.status_circle_info),
    ('Warning', FluentIcons.warning),
    ('ErrorBadge', FluentIcons.error_badge),
  ];

  static const List<(String, IconData)> _closeIcons = [
    ('ChromeClose (Default)', FluentIcons.chrome_close),
    ('Cancel', FluentIcons.cancel),
    ('Clear', FluentIcons.clear),
  ];

  void _mergeInfoBar(final InfoBarThemeData patch) {
    onChanged(theme.copyWith(infoBarTheme: theme.infoBarTheme.merge(patch)));
  }

  void _mergeDivider(final DividerThemeData patch) {
    onChanged(theme.copyWith(dividerTheme: theme.dividerTheme.merge(patch)));
  }

  static List<String> serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];

    // 1. InfoBarThemeData (all 7 properties)
    final iCur = current.infoBarTheme;
    final iBase = base.infoBarTheme;
    if (iCur != iBase) {
      final fields = <String>[];
      final dec = iCur.decoration?.call(InfoBarSeverity.info);
      if (dec != iBase.decoration?.call(InfoBarSeverity.info) && dec != null) {
        fields.add(
          '    decoration: (_) => ${DartLiteralFormatters.formatBoxDecoration(dec)},',
        );
      }
      final icon = iCur.icon?.call(InfoBarSeverity.info);
      if (icon != iBase.icon?.call(InfoBarSeverity.info) && icon != null) {
        fields.add(
          '    icon: (_) => ${DartLiteralFormatters.formatIconData(icon)},',
        );
      }
      final iconColor = iCur.iconColor?.call(InfoBarSeverity.info);
      if (iconColor != iBase.iconColor?.call(InfoBarSeverity.info) &&
          iconColor != null) {
        fields.add(
          '    iconColor: (_) => ${DartLiteralFormatters.formatColor(iconColor)},',
        );
      }
      if (iCur.closeIcon != iBase.closeIcon && iCur.closeIcon != null) {
        fields.add(
          '    closeIcon: ${DartLiteralFormatters.formatIconData(iCur.closeIcon!)},',
        );
      }
      final actionStr = DartLiteralFormatters.formatButtonStyle(
        iCur.actionStyle,
        iBase.actionStyle,
      );
      if (actionStr != null) {
        fields.add('    actionStyle: $actionStr,');
      }
      final closeBtnStr = DartLiteralFormatters.formatButtonStyle(
        iCur.closeButtonStyle,
        iBase.closeButtonStyle,
      );
      if (closeBtnStr != null) {
        fields.add('    closeButtonStyle: $closeBtnStr,');
      }
      if (iCur.padding != iBase.padding && iCur.padding != null) {
        fields.add(
          '    padding: ${DartLiteralFormatters.formatEdgeInsets(iCur.padding!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  infoBarTheme: InfoBarThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    // 2. DividerThemeData (all 4 properties)
    final dCur = current.dividerTheme;
    final dBase = base.dividerTheme;
    if (dCur != dBase) {
      final fields = <String>[];
      if (dCur.thickness != dBase.thickness && dCur.thickness != null) {
        fields.add('    thickness: ${dCur.thickness!.toStringAsFixed(1)},');
      }
      if (dCur.decoration != dBase.decoration && dCur.decoration != null) {
        fields.add(
          '    decoration: ${DartLiteralFormatters.formatBoxDecoration(dCur.decoration!)},',
        );
      }
      if (dCur.verticalMargin != dBase.verticalMargin &&
          dCur.verticalMargin != null) {
        fields.add(
          '    verticalMargin: ${DartLiteralFormatters.formatEdgeInsets(dCur.verticalMargin!)},',
        );
      }
      if (dCur.horizontalMargin != dBase.horizontalMargin &&
          dCur.horizontalMargin != null) {
        fields.add(
          '    horizontalMargin: ${DartLiteralFormatters.formatEdgeInsets(dCur.horizontalMargin!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  dividerTheme: DividerThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final colors = theme.colors;
    final infoBar = theme.infoBarTheme;
    final divider = theme.dividerTheme;
    final currentIcon = infoBar.icon?.call(InfoBarSeverity.info);
    final currentIconColor =
        infoBar.iconColor?.call(InfoBarSeverity.info) ??
        theme.accentColor.normal;
    final currentDecoration = infoBar.decoration?.call(InfoBarSeverity.info);
    final actionBase = infoBar.actionStyle ?? const ButtonStyle();
    final actionBg =
        actionBase.backgroundColor?.resolve({}) ?? colors.surfaceCardDefault;
    final actionFg =
        actionBase.foregroundColor?.resolve({}) ?? colors.neutralForeground1;
    final actionShape = actionBase.shape?.resolve({});
    final actionRadius = actionShape is RoundedRectangleBorder
        ? actionShape.borderRadius.resolve(TextDirection.ltr)
        : BorderRadius.circular(theme.radii.control);
    final closeBtnBase = infoBar.closeButtonStyle ?? const ButtonStyle();
    final closeBtnBg =
        closeBtnBase.backgroundColor?.resolve({}) ?? Colors.transparent;
    final closeBtnFg =
        closeBtnBase.foregroundColor?.resolve({}) ?? colors.neutralForeground1;
    final closeBtnIconSize = closeBtnBase.iconSize?.resolve({}) ?? 16.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('InfoBarThemeData (All 7 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration: currentDecoration,
                onChanged: (final box) =>
                    _mergeInfoBar(InfoBarThemeData(decoration: (_) => box)),
              ),
              const Divider(),
              Text('icon', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, iconData) in _infoIcons)
                    ToggleButton(
                      checked: currentIcon == iconData,
                      onChanged: (_) => _mergeInfoBar(
                        InfoBarThemeData(icon: (_) => iconData),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 6,
                        children: [Icon(iconData, size: 14), Text(label)],
                      ),
                    ),
                ],
              ),
              ThemeColorSlotButton(
                label: 'iconColor',
                color: currentIconColor,
                onChanged: (final c) =>
                    _mergeInfoBar(InfoBarThemeData(iconColor: (_) => c)),
              ),
              const Divider(),
              Text('closeIcon', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, iconData) in _closeIcons)
                    ToggleButton(
                      checked: infoBar.closeIcon == iconData,
                      onChanged: (_) =>
                          _mergeInfoBar(InfoBarThemeData(closeIcon: iconData)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 6,
                        children: [Icon(iconData, size: 14), Text(label)],
                      ),
                    ),
                ],
              ),
              const Divider(),
              Text('actionStyle (ButtonStyle)', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ThemeColorSlotButton(
                    label: 'action backgroundColor',
                    color: actionBg,
                    onChanged: (final c) => _mergeInfoBar(
                      InfoBarThemeData(
                        actionStyle: actionBase.copyWith(
                          backgroundColor: WidgetStatePropertyAll(c),
                        ),
                      ),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'action foregroundColor',
                    color: actionFg,
                    onChanged: (final c) => _mergeInfoBar(
                      InfoBarThemeData(
                        actionStyle: actionBase.copyWith(
                          foregroundColor: WidgetStatePropertyAll(c),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ThemeBorderRadiusEditor(
                label: 'action corner radius',
                value: actionRadius,
                onChanged: (final r) => _mergeInfoBar(
                  InfoBarThemeData(
                    actionStyle: actionBase.copyWith(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(borderRadius: r),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              Text(
                'closeButtonStyle (ButtonStyle)',
                style: typography.bodyStrong,
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ThemeColorSlotButton(
                    label: 'closeButton backgroundColor',
                    color: closeBtnBg,
                    onChanged: (final c) => _mergeInfoBar(
                      InfoBarThemeData(
                        closeButtonStyle: closeBtnBase.copyWith(
                          backgroundColor: WidgetStatePropertyAll(c),
                        ),
                      ),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'closeButton foregroundColor',
                    color: closeBtnFg,
                    onChanged: (final c) => _mergeInfoBar(
                      InfoBarThemeData(
                        closeButtonStyle: closeBtnBase.copyWith(
                          foregroundColor: WidgetStatePropertyAll(c),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ThemeSliderRow(
                label: 'closeButton iconSize',
                value: closeBtnIconSize,
                min: 10,
                max: 28,
                suffix: 'px',
                onChanged: (final s) => _mergeInfoBar(
                  InfoBarThemeData(
                    closeButtonStyle: closeBtnBase.copyWith(
                      iconSize: WidgetStatePropertyAll(s),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'padding',
                value: infoBar.padding,
                max: 32,
                onChanged: (final insets) =>
                    _mergeInfoBar(InfoBarThemeData(padding: insets)),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(infoBarTheme: const InfoBarThemeData()),
                ),
                child: const Text('Reset InfoBarThemeData'),
              ),
            ],
          ),
        ),
        Expander(
          header: const Text('DividerThemeData (All 4 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeSliderRow(
                label: 'thickness',
                value: divider.thickness ?? 1.0,
                min: 1,
                max: 8,
                suffix: 'px',
                onChanged: (final v) =>
                    _mergeDivider(DividerThemeData(thickness: v)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration: divider.decoration,
                onChanged: (final box) =>
                    _mergeDivider(DividerThemeData(decoration: box)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'verticalMargin',
                value: divider.verticalMargin,
                max: 32,
                onChanged: (final insets) =>
                    _mergeDivider(DividerThemeData(verticalMargin: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'horizontalMargin',
                value: divider.horizontalMargin,
                max: 32,
                onChanged: (final insets) =>
                    _mergeDivider(DividerThemeData(horizontalMargin: insets)),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(dividerTheme: const DividerThemeData()),
                ),
                child: const Text('Reset DividerThemeData'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
