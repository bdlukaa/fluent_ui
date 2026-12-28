import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [CheckboxThemeData], [RadioButtonThemeData],
/// and [ToggleSwitchThemeData].
class SelectionThemeEditor extends StatelessWidget {
  const SelectionThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
  static const List<(String, IconData)> _checkIcons = [
    ('Checkmark (Default)', FluentIcons.check_mark),
    ('Accept', FluentIcons.accept),
    ('StatusCircleCheckmark', FluentIcons.status_circle_checkmark),
    ('CheckboxComposite', FluentIcons.checkbox_composite),
  ];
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
          header: const Text('CheckboxThemeData (All 5 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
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
                  for (final (label, iconData) in checkIcons)
                    ToggleButton(
                      checked: checkbox.icon == iconData,
                      onChanged: () => onChanged(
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
          header: const Text('ToggleSwitchThemeData (All 5 properties)'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ThemeBoxDecorationEditor(
                label: 'checkedThumbDecoration',
                decoration: toggleSwitch.checkedThumbDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        checkedThumbDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'uncheckedThumbDecoration',
                decoration: toggleSwitch.uncheckedThumbDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        uncheckedThumbDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'checkedTrackDecoration',
                decoration: toggleSwitch.checkedTrackDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        checkedTrackDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(),
              ThemeBoxDecorationEditor(
                label: 'uncheckedTrackDecoration',
                decoration: toggleSwitch.uncheckedTrackDecoration?.resolve({}),
                onChanged: (final box) => onChanged(
                  theme.copyWith(
                    toggleSwitchTheme: toggleSwitch.merge(
                      ToggleSwitchThemeData(
                        uncheckedTrackDecoration: WidgetStatePropertyAll(box),
                      ),
                    ),
                  ),
                ),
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
