import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [InfoBarThemeData] (all 6 properties)
/// and [DividerThemeData] (all 4 properties).
class FeedbackLayoutThemeEditor extends StatelessWidget {
  const FeedbackLayoutThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('InfoBarThemeData (All 6 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration: currentDecoration,
                onChanged: (final box) =>
                    mergeInfoBar(InfoBarThemeData(decoration: () => box)),
              ),
              const Divider(),
              Text('icon', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, iconData) in infoIcons)
                    ToggleButton(
                      checked: currentIcon == iconData,
                      onChanged: () =>
                          mergeInfoBar(InfoBarThemeData(icon: () => iconData)),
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
                    mergeInfoBar(InfoBarThemeData(iconColor: () => c)),
              ),
              const Divider(),
              Text('closeIcon', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, iconData) in closeIcons)
                    ToggleButton(
                      checked: infoBar.closeIcon == iconData,
                      onChanged: () =>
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
