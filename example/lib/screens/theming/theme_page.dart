import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../theme.dart';
import '../../widgets/code_snippet_card.dart';
import '../../widgets/page.dart';
import 'dart_theme_serializer.dart';
import 'section/color_tokens_section.dart';
import 'section/components_theme_section.dart';
import 'section/scale_tokens_section.dart';

/// Interactive Theme Studio for inspecting and customizing every layer of
/// [FluentThemeData], previewing changes live, applying them app-wide, and
/// copying the generated Dart configuration.
class ThemePage extends StatefulWidget {
  const ThemePage({super.key});

  @override
  State<ThemePage> createState() => _ThemePageState();
}

class _ThemePageState extends State<ThemePage> with PageMixin {
  Brightness? _previewBrightness;
  FluentDesignSystem? _basePreset;

  static const List<(String, FluentDesignSystem)> _presetOptions = [
    ('WinUI 3', FluentDesignSystem.winUI3),
    ('Fluent 2', FluentDesignSystem.fluent2),
    ('Fluent 1', FluentDesignSystem.fluent1),
  ];

  @override
  Widget build(final BuildContext context) {
    final appTheme = context.watch<AppTheme>();
    final brightness = _previewBrightness ?? FluentTheme.of(context).brightness;
    final baseSystem = _basePreset ?? appTheme.designSystem.resolve();
    final workingTheme = appTheme.getWorkingTheme(brightness);
    final generatedCode = DartThemeSerializer.serialize(
      workingTheme,
      baseSystemOverride: baseSystem,
    );

    return ScaffoldPage.scrollable(
      header: const PageHeader(title: Text('Design Principles')),
      children: [
        const Text(
          'Start from a WinUI 3, Fluent 2, or Fluent 1 preset, customize any '
          'design token or component sub-theme below, preview changes live, '
          'and optionally apply them across the entire example app.',
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Base Preset & App Application',
                    style: FluentTheme.of(context).typography.subtitle,
                  ),
                  Button(
                    onPressed: () {
                      setState(() => _basePreset = baseSystem);
                      appTheme.resetWorkingThemeToPreset(baseSystem);
                    },
                    child: const Text('Reset to Preset'),
                  ),
                ],
              ),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: [
                      const Text('Base Preset:'),
                      for (final (label, system) in _presetOptions)
                        ToggleButton(
                          checked: baseSystem == system,
                          onChanged: (_) {
                            setState(() => _basePreset = system);
                            appTheme.resetWorkingThemeToPreset(system);
                          },
                          child: Text(label),
                        ),
                    ],
                  ),
                  ToggleSwitch(
                    checked: brightness == Brightness.dark,
                    content: Text(
                      brightness == Brightness.dark
                          ? 'Preview: Dark'
                          : 'Preview: Light',
                    ),
                    onChanged: (final isDark) {
                      setState(() {
                        _previewBrightness = isDark
                            ? Brightness.dark
                            : Brightness.light;
                      });
                    },
                  ),
                  ToggleSwitch(
                    checked: appTheme.applyCustomThemeToApp,
                    content: const Text('Apply to Whole App'),
                    onChanged: (final apply) {
                      if (apply) {
                        appTheme.updateWorkingTheme(
                          workingTheme,
                          applyToApp: true,
                        );
                      } else {
                        appTheme.applyCustomThemeToApp = false;
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _ThemeLivePreviewCard(theme: workingTheme),
        const SizedBox(height: 16),
        ColorTokensSection(
          theme: workingTheme,
          baseSystem: baseSystem,
          onChanged: appTheme.updateWorkingTheme,
        ),
        const SizedBox(height: 12),
        ScaleTokensSection(
          theme: workingTheme,
          onChanged: appTheme.updateWorkingTheme,
        ),
        const SizedBox(height: 12),
        ComponentThemesSection(
          theme: workingTheme,
          onChanged: appTheme.updateWorkingTheme,
        ),
        const SizedBox(height: 16),
        CodeSnippetCard(
          codeSnippet: generatedCode,
          child: const Text(
            'Generated FluentThemeData Dart Code (expand below to view & copy)',
          ),
        ),
      ],
    );
  }
}

class _ThemeLivePreviewCard extends StatefulWidget {
  const _ThemeLivePreviewCard({required this.theme});

  final FluentThemeData theme;

  @override
  State<_ThemeLivePreviewCard> createState() => _ThemeLivePreviewCardState();
}

class _ThemeLivePreviewCardState extends State<_ThemeLivePreviewCard> {
  final _textController = TextEditingController(text: 'Sample Fluent input');
  double _sliderValue = 45;
  bool _checked = true;
  bool _toggleValue = true;
  int _radioIndex = 0;
  String _comboValue = 'Option A';

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    final previewTheme = widget.theme;

    return FluentTheme(
      data: previewTheme,
      child: Builder(
        builder: (final scopedContext) {
          final colors = previewTheme.colors;
          final radii = previewTheme.radii;
          final shadows = previewTheme.shadows;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.neutralBackground2,
              borderRadius: BorderRadius.circular(radii.large),
              border: Border.all(color: colors.neutralStroke1),
              boxShadow: shadows.elevation4,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                Text(
                  'Live Theme Preview (${previewTheme.designSystem.name})',
                  style: previewTheme.typography.subtitle,
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Button(
                      onPressed: () {},
                      child: const Text('Standard Button'),
                    ),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Filled Button'),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Outlined Button'),
                    ),
                    ToggleButton(
                      checked: _toggleValue,
                      onChanged: (final v) => setState(() => _toggleValue = v),
                      child: const Text('Toggle Button'),
                    ),
                    HyperlinkButton(
                      onPressed: () {},
                      child: const Text('Hyperlink'),
                    ),
                  ],
                ),
                RadioGroup<int>(
                  groupValue: _radioIndex,
                  onChanged: (final v) {
                    if (v != null) setState(() => _radioIndex = v);
                  },
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Checkbox(
                        checked: _checked,
                        content: const Text('Checkbox'),
                        onChanged: (final v) =>
                            setState(() => _checked = v ?? false),
                      ),
                      const RadioButton<int>(
                        value: 0,
                        content: Text('Radio A'),
                      ),
                      const RadioButton<int>(
                        value: 1,
                        content: Text('Radio B'),
                      ),
                      ToggleSwitch(
                        checked: _toggleValue,
                        content: const Text('Toggle Switch'),
                        onChanged: (final v) =>
                            setState(() => _toggleValue = v),
                      ),
                    ],
                  ),
                ),
                Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      child: TextBox(
                        controller: _textController,
                        placeholder: 'TextBox preview',
                      ),
                    ),
                    ComboBox<String>(
                      value: _comboValue,
                      onChanged: (final v) {
                        if (v != null) setState(() => _comboValue = v);
                      },
                      items: const [
                        ComboBoxItem(
                          value: 'Option A',
                          child: Text('Option A'),
                        ),
                        ComboBoxItem(
                          value: 'Option B',
                          child: Text('Option B'),
                        ),
                      ],
                    ),
                  ],
                ),
                Slider(
                  value: _sliderValue,
                  min: 0,
                  max: 100,
                  label: '${_sliderValue.round()}',
                  onChanged: (final v) => setState(() => _sliderValue = v),
                ),
                InfoBar(
                  title: const Text('InfoBar Surface & Accent Preview'),
                  content: const Text(
                    'Reflects active InfoBarThemeData, colors, radii, and typography.',
                  ),
                  action: Button(onPressed: () {}, child: const Text('Action')),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
