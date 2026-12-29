import 'package:fluent_ui/fluent_ui.dart';
import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [NavigationPaneThemeData] (all 16 properties)
/// and [CommandBarThemeData] (all 3 properties), plus Dart serialization.
class NavigationThemeEditor extends StatelessWidget {
  const NavigationThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static const List<(String, Curve)> _curvePresets = [
    ('Ease In Out', Curves.easeInOut),
    ('Linear', Curves.linear),
    ('Fast Out Slow In', Curves.fastOutSlowIn),
    ('Ease Out Cubic', Curves.easeOutCubic),
  ];

  static const List<(String, IconData)> _navButtonIcons = [
    ('GlobalNavButton (Default)', FluentIcons.global_nav_button),
    ('CollapseMenu', FluentIcons.collapse_menu),
    ('ChevronRight', FluentIcons.chevron_right),
    ('AlignLeft', FluentIcons.align_left),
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

  BoxDecoration _shapeDecorationToBox(final Decoration? dec) {
    if (dec is BoxDecoration) return dec;
    if (dec is ShapeDecoration) {
      final shape = dec.shape;
      BorderRadiusGeometry? radius;
      Border? border;
      if (shape is RoundedRectangleBorder) {
        radius = shape.borderRadius;
        if (shape.side != BorderSide.none) {
          border = Border.fromBorderSide(shape.side);
        }
      }
      return BoxDecoration(
        color: dec.color,
        borderRadius: radius,
        border: border,
      );
    }
    return const BoxDecoration();
  }

  ShapeDecoration _boxToShapeDecoration(final BoxDecoration box) {
    final topSide = box.border?.top ?? BorderSide.none;
    final radius = box.borderRadius ?? BorderRadius.circular(6);
    return ShapeDecoration(
      color: box.color ?? Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: radius, side: topSide),
    );
  }

  static List<String> serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];

    // 1. NavigationPaneThemeData (all 16 properties)
    final pCur = current.navigationPaneTheme;
    final pBase = base.navigationPaneTheme;
    if (pCur != pBase) {
      final fields = <String>[];
      if (pCur.backgroundColor != pBase.backgroundColor &&
          pCur.backgroundColor != null) {
        fields.add(
          '    backgroundColor: ${DartLiteralFormatters.formatColor(pCur.backgroundColor!)},',
        );
      }
      if (pCur.overlayBackgroundColor != pBase.overlayBackgroundColor &&
          pCur.overlayBackgroundColor != null) {
        fields.add(
          '    overlayBackgroundColor: ${DartLiteralFormatters.formatColor(pCur.overlayBackgroundColor!)},',
        );
      }
      if (pCur.highlightColor != pBase.highlightColor &&
          pCur.highlightColor != null) {
        fields.add(
          '    highlightColor: ${DartLiteralFormatters.formatColor(pCur.highlightColor!)},',
        );
      }
      final tile = pCur.tileColor?.resolve({});
      if (tile != pBase.tileColor?.resolve({}) && tile != null) {
        fields.add(
          '    tileColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(tile)}),',
        );
      }
      final selIcon = pCur.selectedIconColor?.resolve({});
      if (selIcon != pBase.selectedIconColor?.resolve({}) && selIcon != null) {
        fields.add(
          '    selectedIconColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(selIcon)}),',
        );
      }
      final unselIcon = pCur.unselectedIconColor?.resolve({});
      if (unselIcon != pBase.unselectedIconColor?.resolve({}) &&
          unselIcon != null) {
        fields.add(
          '    unselectedIconColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(unselIcon)}),',
        );
      }
      final selText = pCur.selectedTextStyle?.resolve({});
      if (selText != pBase.selectedTextStyle?.resolve({}) && selText != null) {
        fields.add(
          '    selectedTextStyle: WidgetStatePropertyAll(${DartLiteralFormatters.formatTextStyle(selText)}),',
        );
      }
      final unselText = pCur.unselectedTextStyle?.resolve({});
      if (unselText != pBase.unselectedTextStyle?.resolve({}) &&
          unselText != null) {
        fields.add(
          '    unselectedTextStyle: WidgetStatePropertyAll(${DartLiteralFormatters.formatTextStyle(unselText)}),',
        );
      }
      final selTopText = pCur.selectedTopTextStyle?.resolve({});
      if (selTopText != pBase.selectedTopTextStyle?.resolve({}) &&
          selTopText != null) {
        fields.add(
          '    selectedTopTextStyle: WidgetStatePropertyAll(${DartLiteralFormatters.formatTextStyle(selTopText)}),',
        );
      }
      final unselTopText = pCur.unselectedTopTextStyle?.resolve({});
      if (unselTopText != pBase.unselectedTopTextStyle?.resolve({}) &&
          unselTopText != null) {
        fields.add(
          '    unselectedTopTextStyle: WidgetStatePropertyAll(${DartLiteralFormatters.formatTextStyle(unselTopText)}),',
        );
      }
      if (pCur.itemHeaderTextStyle != pBase.itemHeaderTextStyle &&
          pCur.itemHeaderTextStyle != null) {
        fields.add(
          '    itemHeaderTextStyle: ${DartLiteralFormatters.formatTextStyle(pCur.itemHeaderTextStyle!)},',
        );
      }
      if (pCur.labelPadding != pBase.labelPadding &&
          pCur.labelPadding != null) {
        fields.add(
          '    labelPadding: ${DartLiteralFormatters.formatEdgeInsets(pCur.labelPadding!)},',
        );
      }
      if (pCur.iconPadding != pBase.iconPadding && pCur.iconPadding != null) {
        fields.add(
          '    iconPadding: ${DartLiteralFormatters.formatEdgeInsets(pCur.iconPadding!)},',
        );
      }
      if (pCur.headerPadding != pBase.headerPadding &&
          pCur.headerPadding != null) {
        fields.add(
          '    headerPadding: ${DartLiteralFormatters.formatEdgeInsets(pCur.headerPadding!)},',
        );
      }
      if (pCur.paneNavigationButtonIcon != pBase.paneNavigationButtonIcon &&
          pCur.paneNavigationButtonIcon != null) {
        fields.add(
          '    paneNavigationButtonIcon: ${DartLiteralFormatters.formatIconData(pCur.paneNavigationButtonIcon!)},',
        );
      }
      if (pCur.animationDuration != pBase.animationDuration &&
          pCur.animationDuration != null) {
        fields.add(
          '    animationDuration: ${DartLiteralFormatters.formatDuration(pCur.animationDuration!)},',
        );
      }
      if (pCur.animationCurve != pBase.animationCurve &&
          pCur.animationCurve != null) {
        fields.add(
          '    animationCurve: ${DartLiteralFormatters.formatCurve(pCur.animationCurve!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  navigationPaneTheme: NavigationPaneThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    // 2. CommandBarThemeData (all 3 properties)
    final cCur = current.commandBarTheme;
    final cBase = base.commandBarTheme;
    if (cCur != cBase) {
      final fields = <String>[];
      if (cCur.padding != cBase.padding && cCur.padding != null) {
        fields.add(
          '    padding: ${DartLiteralFormatters.formatEdgeInsets(cCur.padding!)},',
        );
      }
      if (cCur.decoration != cBase.decoration && cCur.decoration != null) {
        fields.add(
          '    decoration: ${DartLiteralFormatters.formatBoxDecoration(cCur.decoration!)},',
        );
      }
      if (cCur.openDecoration != cBase.openDecoration &&
          cCur.openDecoration != null) {
        fields.add(
          '    openDecoration: ${DartLiteralFormatters.formatBoxDecoration(cCur.openDecoration!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  commandBarTheme: CommandBarThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    return args;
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
          header: const Text('NavigationPaneThemeData (All 16 properties)'),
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
                label: 'selectedTopTextStyle',
                style: pane.selectedTopTextStyle?.resolve({}),
                onChanged: (final s) => _mergePane(
                  NavigationPaneThemeData(
                    selectedTopTextStyle: WidgetStatePropertyAll(s),
                  ),
                ),
              ),
              const Divider(),
              ThemeTextStyleEditor(
                label: 'unselectedTopTextStyle',
                style: pane.unselectedTopTextStyle?.resolve({}),
                onChanged: (final s) => _mergePane(
                  NavigationPaneThemeData(
                    unselectedTopTextStyle: WidgetStatePropertyAll(s),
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
              ThemeEdgeInsetsEditor(
                label: 'headerPadding',
                value: pane.headerPadding,
                max: 24,
                onChanged: (final insets) =>
                    _mergePane(NavigationPaneThemeData(headerPadding: insets)),
              ),
              const Divider(),
              Text('paneNavigationButtonIcon', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, iconData) in _navButtonIcons)
                    ToggleButton(
                      checked: pane.paneNavigationButtonIcon == iconData,
                      onChanged: (_) => _mergePane(
                        NavigationPaneThemeData(
                          paneNavigationButtonIcon: iconData,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 6,
                        children: [Icon(iconData, size: 14), Text(label)],
                      ),
                    ),
                ],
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
                  for (final (label, curve) in _curvePresets)
                    ToggleButton(
                      checked: pane.animationCurve == curve,
                      onChanged: (_) => _mergePane(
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
          header: const Text('CommandBarThemeData (All 3 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeEdgeInsetsEditor(
                label: 'padding',
                value: cmd.padding,
                max: 24,
                onChanged: (final insets) =>
                    _mergeCommandBar(CommandBarThemeData(padding: insets)),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'decoration',
                decoration: _shapeDecorationToBox(cmd.decoration),
                onChanged: (final box) => _mergeCommandBar(
                  CommandBarThemeData(decoration: _boxToShapeDecoration(box)),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'openDecoration',
                decoration: _shapeDecorationToBox(cmd.openDecoration),
                onChanged: (final box) => _mergeCommandBar(
                  CommandBarThemeData(
                    openDecoration: _boxToShapeDecoration(box),
                  ),
                ),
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
