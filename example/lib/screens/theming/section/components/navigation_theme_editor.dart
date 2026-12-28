import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [NavigationPaneThemeData] (all 13 properties)
/// and [CommandBarThemeData] (all 5 properties).
class NavigationThemeEditor extends StatelessWidget {
  const NavigationThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
  static const List<(String, Curve)> _curvePresets = [
    ('Ease In Out', Curves.easeInOut),
    ('Linear', Curves.linear),
    ('Fast Out Slow In', Curves.fastOutSlowIn),
    ('Ease Out Cubic', Curves.easeOutCubic),
  ];
  void _mergePane(final NavigationPaneThemeData patch) {
    onChanged(
      theme.copyWith(
        navigationPaneTheme: theme.navigationPaneTheme.merge(patch),
      ),
    );
  }

  void _mergeCommandBar(final CommandBarThemeData patch) {
    onChanged(
      theme.copyWith(commandBarTheme: theme.commandBarTheme.merge(patch)),
    );
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final colors = theme.colors;
    final pane = theme.navigationPaneTheme;
    final cmd = theme.commandBarTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('NavigationPaneThemeData (All 13 properties)'),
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
                    color: pane.backgroundColor ?? colors.neutralBackground2,
                    onChanged: (final c) =>
                        _mergePane(NavigationPaneThemeData(backgroundColor: c)),
                  ),
                  ThemeColorSlotButton(
                    label: 'overlayBackgroundColor',
                    color:
                        pane.overlayBackgroundColor ??
                        colors.surfaceCardDefault,
                    onChanged: (final c) => _mergePane(
                      NavigationPaneThemeData(overlayBackgroundColor: c),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'highlightColor',
                    color: pane.highlightColor ?? theme.accentColor.normal,
                    onChanged: (final c) =>
                        _mergePane(NavigationPaneThemeData(highlightColor: c)),
                  ),
                  ThemeColorSlotButton(
                    label: 'tileColor',
                    color:
                        pane.tileColor?.resolve({}) ??
                        colors.subtleBackgroundHover,
                    onChanged: (final c) => _mergePane(
                      NavigationPaneThemeData(
                        tileColor: WidgetStatePropertyAll(c),
                      ),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'selectedIconColor',
                    color:
                        pane.selectedIconColor?.resolve({}) ??
                        colors.neutralForeground1,
                    onChanged: (final c) => _mergePane(
                      NavigationPaneThemeData(
                        selectedIconColor: WidgetStatePropertyAll(c),
                      ),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'unselectedIconColor',
                    color:
                        pane.unselectedIconColor?.resolve({}) ??
                        colors.neutralForeground2,
                    onChanged: (final c) => _mergePane(
                      NavigationPaneThemeData(
                        unselectedIconColor: WidgetStatePropertyAll(c),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'selectedTextStyle',
                style: pane.selectedTextStyle?.resolve({}),
                onChanged: (final s) => _mergePane(
                  NavigationPaneThemeData(
                    selectedTextStyle: WidgetStatePropertyAll(s),
                  ),
                ),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'unselectedTextStyle',
                style: pane.unselectedTextStyle?.resolve({}),
                onChanged: (final s) => _mergePane(
                  NavigationPaneThemeData(
                    unselectedTextStyle: WidgetStatePropertyAll(s),
                  ),
                ),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'itemHeaderTextStyle',
                style: pane.itemHeaderTextStyle,
                onChanged: (final s) =>
                    _mergePane(NavigationPaneThemeData(itemHeaderTextStyle: s)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'labelPadding',
                value: pane.labelPadding,
                max: 24,
                onChanged: (final insets) =>
                    _mergePane(NavigationPaneThemeData(labelPadding: insets)),
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'iconPadding',
                value: pane.iconPadding,
                max: 24,
                onChanged: (final insets) =>
                    _mergePane(NavigationPaneThemeData(iconPadding: insets)),
              ),
              const Divider(),
              ThemeSliderRow(
                label: 'animationDuration',
                value: (pane.animationDuration?.inMilliseconds ?? 167)
                    .toDouble(),
                min: 0,
                max: 800,
                decimals: 0,
                suffix: 'ms',
                onChanged: (final ms) => _mergePane(
                  NavigationPaneThemeData(
                    animationDuration: Duration(milliseconds: ms.round()),
                  ),
                ),
              ),
              Text('animationCurve', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, curve) in curvePresets)
                    ToggleButton(
                      checked: pane.animationCurve == curve,
                      onChanged: () => _mergePane(
                        NavigationPaneThemeData(animationCurve: curve),
                      ),
                      child: Text(label),
                    ),
                ],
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
        ),
        Expander(
          header: const Text('CommandBarThemeData (All 5 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeSliderRow(
                label: 'iconSize',
                value: cmd.iconSize ?? 16.0,
                min: 12,
                max: 32,
                suffix: 'px',
                onChanged: (final v) =>
                    mergeCommandBar(CommandBarThemeData(iconSize: v)),
              ),
              Text('overflowBehavior', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final behavior in CommandBarOverflowBehavior.values)
                    ToggleButton(
                      checked: cmd.overflowBehavior == behavior,
                      onChanged: () => mergeCommandBar(
                        CommandBarThemeData(overflowBehavior: behavior),
                      ),
                      child: Text(behavior.name),
                    ),
                ],
              ),
              Text('overflowItemAlignment', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final align in MainAxisAlignment.values)
                    ToggleButton(
                      checked: cmd.overflowItemAlignment == align,
                      onChanged: () => mergeCommandBar(
                        CommandBarThemeData(overflowItemAlignment: align),
                      ),
                      child: Text(align.name),
                    ),
                ],
              ),
              Text('primaryItemsAlignment', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final align in MainAxisAlignment.values)
                    ToggleButton(
                      checked: cmd.primaryItemsAlignment == align,
                      onChanged: () => mergeCommandBar(
                        CommandBarThemeData(primaryItemsAlignment: align),
                      ),
                      child: Text(align.name),
                    ),
                ],
              ),
              Text('crossAxisAlignment', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final align in CrossAxisAlignment.values)
                    ToggleButton(
                      checked: cmd.crossAxisAlignment == align,
                      onChanged: () => _mergeCommandBar(
                        CommandBarThemeData(crossAxisAlignment: align),
                      ),
                      child: Text(align.name),
                    ),
                ],
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(commandBarTheme: const CommandBarThemeData()),
                ),
                child: const Text('Reset CommandBarThemeData'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
