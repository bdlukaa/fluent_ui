import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [CheckboxThemeData] (all 8 properties),
/// [RadioButtonThemeData] (all 3 properties),
/// and [ToggleSwitchThemeData] (all 8 properties), plus Dart serialization.
class SelectionThemeEditor extends StatelessWidget {
  const SelectionThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static const List<(String, IconData)> _checkIcons = [
    ('Checkmark (Default)', FluentIcons.check_mark),
    ('Accept', FluentIcons.accept),
    ('StatusCircleCheckmark', FluentIcons.status_circle_checkmark),
    ('CheckboxComposite', FluentIcons.checkbox_composite),
  ];

  static const List<(String, Curve)> _curvePresets = [
    ('Fast Out Slow In', Curves.fastOutSlowIn),
    ('Ease In Out', Curves.easeInOut),
    ('Linear', Curves.linear),
    ('Ease Out Cubic', Curves.easeOutCubic),
  ];

  static List<String> serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];

    // 1. CheckboxThemeData (all 8 properties)
    final cCur = current.checkboxTheme;
    final cBase = base.checkboxTheme;
    if (cCur != cBase) {
      final fields = <String>[];
      final fg = cCur.foregroundColor?.resolve({});
      if (fg != cBase.foregroundColor?.resolve({}) && fg != null) {
        fields.add(
          '    foregroundColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(fg)}),',
        );
      }
      final checkedIconColor = cCur.checkedIconColor?.resolve({});
      if (checkedIconColor != cBase.checkedIconColor?.resolve({}) &&
          checkedIconColor != null) {
        fields.add(
          '    checkedIconColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(checkedIconColor)}),',
        );
      }
      final uncheckedIconColor = cCur.uncheckedIconColor?.resolve({});
      if (uncheckedIconColor != cBase.uncheckedIconColor?.resolve({}) &&
          uncheckedIconColor != null) {
        fields.add(
          '    uncheckedIconColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(uncheckedIconColor)}),',
        );
      }
      final checked = cCur.checkedDecoration?.resolve({});
      if (checked != cBase.checkedDecoration?.resolve({}) && checked != null) {
        fields.add(
          '    checkedDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(checked)}),',
        );
      }
      final unchecked = cCur.uncheckedDecoration?.resolve({});
      if (unchecked != cBase.uncheckedDecoration?.resolve({}) &&
          unchecked != null) {
        fields.add(
          '    uncheckedDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(unchecked)}),',
        );
      }
      final thirdstate = cCur.thirdstateDecoration?.resolve({});
      if (thirdstate != cBase.thirdstateDecoration?.resolve({}) &&
          thirdstate != null) {
        fields.add(
          '    thirdstateDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(thirdstate)}),',
        );
      }
      if (cCur.icon != cBase.icon && cCur.icon != null) {
        fields.add(
          '    icon: ${DartLiteralFormatters.formatIconData(cCur.icon!)},',
        );
      }
      if (cCur.margin != cBase.margin && cCur.margin != null) {
        fields.add(
          '    margin: ${DartLiteralFormatters.formatEdgeInsets(cCur.margin!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  checkboxTheme: CheckboxThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    // 2. RadioButtonThemeData (all 3 properties)
    final rCur = current.radioButtonTheme;
    final rBase = base.radioButtonTheme;
    if (rCur != rBase) {
      final fields = <String>[];
      final checked = rCur.checkedDecoration?.resolve({});
      if (checked != rBase.checkedDecoration?.resolve({}) && checked != null) {
        fields.add(
          '    checkedDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(checked)}),',
        );
      }
      final unchecked = rCur.uncheckedDecoration?.resolve({});
      if (unchecked != rBase.uncheckedDecoration?.resolve({}) &&
          unchecked != null) {
        fields.add(
          '    uncheckedDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(unchecked)}),',
        );
      }
      final fg = rCur.foregroundColor?.resolve({});
      if (fg != rBase.foregroundColor?.resolve({}) && fg != null) {
        fields.add(
          '    foregroundColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(fg)}),',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  radioButtonTheme: RadioButtonThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    // 3. ToggleSwitchThemeData (all 8 properties)
    final tCur = current.toggleSwitchTheme;
    final tBase = base.toggleSwitchTheme;
    if (tCur != tBase) {
      final fields = <String>[];
      final fg = tCur.foregroundColor?.resolve({});
      if (fg != tBase.foregroundColor?.resolve({}) && fg != null) {
        fields.add(
          '    foregroundColor: WidgetStatePropertyAll(${DartLiteralFormatters.formatColor(fg)}),',
        );
      }
      final cKnob = tCur.checkedKnobDecoration?.resolve({});
      if (cKnob != tBase.checkedKnobDecoration?.resolve({}) && cKnob != null) {
        fields.add(
          '    checkedKnobDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(cKnob)}),',
        );
      }
      final uKnob = tCur.uncheckedKnobDecoration?.resolve({});
      if (uKnob != tBase.uncheckedKnobDecoration?.resolve({}) &&
          uKnob != null) {
        fields.add(
          '    uncheckedKnobDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(uKnob)}),',
        );
      }
      final cDec = tCur.checkedDecoration?.resolve({});
      if (cDec != tBase.checkedDecoration?.resolve({}) && cDec != null) {
        fields.add(
          '    checkedDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(cDec)}),',
        );
      }
      final uDec = tCur.uncheckedDecoration?.resolve({});
      if (uDec != tBase.uncheckedDecoration?.resolve({}) && uDec != null) {
        fields.add(
          '    uncheckedDecoration: WidgetStatePropertyAll(${DartLiteralFormatters.formatBoxDecoration(uDec)}),',
        );
      }
      if (tCur.animationDuration != tBase.animationDuration &&
          tCur.animationDuration != null) {
        fields.add(
          '    animationDuration: ${DartLiteralFormatters.formatDuration(tCur.animationDuration!)},',
        );
      }
      if (tCur.animationCurve != tBase.animationCurve &&
          tCur.animationCurve != null) {
        fields.add(
          '    animationCurve: ${DartLiteralFormatters.formatCurve(tCur.animationCurve!)},',
        );
      }
      if (tCur.margin != tBase.margin && tCur.margin != null) {
        fields.add(
          '    margin: ${DartLiteralFormatters.formatEdgeInsets(tCur.margin!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  toggleSwitchTheme: ToggleSwitchThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final checkbox = theme.checkboxTheme;
    final radio = theme.radioButtonTheme;
    final toggleSwitch = theme.toggleSwitchTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expander(
          header: const Text('CheckboxThemeData (All 8 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ThemeColorSlotButton(
                    label: 'foregroundColor',
                    color:
                        checkbox.foregroundColor?.resolve({}) ??
                        theme.colors.neutralForeground1,
                    onChanged: (final c) => onChanged(
                      theme.copyWith(
                        checkboxTheme: checkbox.merge(
                          CheckboxThemeData(
                            foregroundColor: WidgetStatePropertyAll(c),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'checkedIconColor',
                    color:
                        checkbox.checkedIconColor?.resolve({}) ??
                        theme.colors.neutralForegroundOnBrand,
                    onChanged: (final c) => onChanged(
                      theme.copyWith(
                        checkboxTheme: checkbox.merge(
                          CheckboxThemeData(
                            checkedIconColor: WidgetStatePropertyAll(c),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ThemeColorSlotButton(
                    label: 'uncheckedIconColor',
                    color:
                        checkbox.uncheckedIconColor?.resolve({}) ??
                        Colors.transparent,
                    onChanged: (final c) => onChanged(
                      theme.copyWith(
                        checkboxTheme: checkbox.merge(
                          CheckboxThemeData(
                            uncheckedIconColor: WidgetStatePropertyAll(c),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'checkedDecoration',
                decoration: checkbox.checkedDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    checkboxTheme: checkbox.merge(
                      CheckboxThemeData(
                        checkedDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'uncheckedDecoration',
                decoration: checkbox.uncheckedDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    checkboxTheme: checkbox.merge(
                      CheckboxThemeData(
                        uncheckedDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'thirdstateDecoration',
                decoration: checkbox.thirdstateDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    checkboxTheme: checkbox.merge(
                      CheckboxThemeData(
                        thirdstateDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              Text('icon', style: typography.bodyStrong),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, iconData) in _checkIcons)
                    ToggleButton(
                      checked: checkbox.icon == iconData,
                      onChanged: (_) => onChanged(
                        theme.copyWith(
                          checkboxTheme: checkbox.merge(
                            CheckboxThemeData(icon: iconData),
                          ),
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
              ThemeEdgeInsetsEditor(
                label: 'margin',
                value: checkbox.margin,
                max: 24,
                onChanged: (final insets) => onChanged(
                  theme.copyWith(
                    checkboxTheme: checkbox.merge(
                      CheckboxThemeData(margin: insets),
                    ),
                  ),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(checkboxTheme: const CheckboxThemeData()),
                ),
                child: const Text('Reset CheckboxThemeData'),
              ),
            ],
          ),
        ),
        Expander(
          header: const Text('RadioButtonThemeData (All 3 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeBoxDecorationEditor(
                label: 'checkedDecoration',
                decoration: radio.checkedDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    radioButtonTheme: radio.merge(
                      RadioButtonThemeData(
                        checkedDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'uncheckedDecoration',
                decoration: radio.uncheckedDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    radioButtonTheme: radio.merge(
                      RadioButtonThemeData(
                        uncheckedDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeColorSlotButton(
                label: 'foregroundColor',
                color:
                    radio.foregroundColor?.resolve({}) ??
                    theme.colors.neutralForeground1,
                onChanged: (final c) => onChanged(
                  theme.copyWith(
                    radioButtonTheme: radio.merge(
                      RadioButtonThemeData(
                        foregroundColor: WidgetStatePropertyAll(c),
                      ),
                    ),
                  ),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    radioButtonTheme: const RadioButtonThemeData(),
                  ),
                ),
                child: const Text('Reset RadioButtonThemeData'),
              ),
            ],
          ),
        ),
        Expander(
          header: const Text('ToggleSwitchThemeData (All 8 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeColorSlotButton(
                label: 'foregroundColor',
                color:
                    toggleSwitch.foregroundColor?.resolve({}) ??
                    theme.colors.neutralForeground1,
                onChanged: (final c) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        foregroundColor: WidgetStatePropertyAll(c),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'checkedKnobDecoration',
                decoration: toggleSwitch.checkedKnobDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        checkedKnobDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'uncheckedKnobDecoration',
                decoration: toggleSwitch.uncheckedKnobDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        uncheckedKnobDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'checkedDecoration',
                decoration: toggleSwitch.checkedDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        checkedDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'uncheckedDecoration',
                decoration: toggleSwitch.uncheckedDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        uncheckedDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeSliderRow(
                label: 'animationDuration',
                value:
                    (toggleSwitch.animationDuration?.inMilliseconds ??
                            theme.fasterAnimationDuration.inMilliseconds)
                        .toDouble(),
                min: 0,
                max: 800,
                decimals: 0,
                suffix: 'ms',
                onChanged: (final ms) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        animationDuration: Duration(milliseconds: ms.round()),
                      ),
                    ),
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
                      checked: toggleSwitch.animationCurve == curve,
                      onChanged: (_) => onChanged(
                        theme.copyWith(
                          toggleSwitchTheme: toggleSwitch.merge(
                            ToggleSwitchThemeData(animationCurve: curve),
                          ),
                        ),
                      ),
                      child: Text(label),
                    ),
                ],
              ),
              const Divider(),
              ThemeEdgeInsetsEditor(
                label: 'margin',
                value: toggleSwitch.margin,
                max: 24,
                onChanged: (final insets) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(margin: insets),
                    ),
                  ),
                ),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: const ToggleSwitchThemeData(),
                  ),
                ),
                child: const Text('Reset ToggleSwitchThemeData'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
