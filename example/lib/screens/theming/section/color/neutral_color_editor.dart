import 'package:fluent_ui/fluent_ui.dart';
import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Editor and Dart serializer for Groups 1–4 of [FluentColorTokens]
/// (all 49 neutral background, subtle/control fill, surface, and foreground slots).
class NeutralColorEditor extends StatelessWidget {
  const NeutralColorEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;
  void _updateColors(final FluentColorTokens nextColors) {
    onChanged(theme.copyWith(colors: nextColors));
  }

  static List<String> serializeFields(
    final FluentColorTokens current,
    final FluentColorTokens base,
  ) {
    final fields = <String>[];
    void diff(final String name, final Color a, final Color b) {
      if (a != b) {
        fields.add('    $name: ${DartLiteralFormatters.formatColor(a)},');
      }
    }


    // Group 1: Neutral Backgrounds (19)
    diff(
      'neutralBackground1',
      current.neutralBackground1,
      base.neutralBackground1,
    );
    diff(
      'neutralBackground1Hover',
      current.neutralBackground1Hover,
      base.neutralBackground1Hover,
    );
    diff(
      'neutralBackground1Pressed',
      current.neutralBackground1Pressed,
      base.neutralBackground1Pressed,
    );
    diff(
      'neutralBackground1Selected',
      current.neutralBackground1Selected,
      base.neutralBackground1Selected,
    );
    diff(
      'neutralBackground2',
      current.neutralBackground2,
      base.neutralBackground2,
    );
    diff(
      'neutralBackground2Hover',
      current.neutralBackground2Hover,
      base.neutralBackground2Hover,
    );
    diff(
      'neutralBackground2Pressed',
      current.neutralBackground2Pressed,
      base.neutralBackground2Pressed,
    );
    diff(
      'neutralBackground2Selected',
      current.neutralBackground2Selected,
      base.neutralBackground2Selected,
    );
    diff(
      'neutralBackground3',
      current.neutralBackground3,
      base.neutralBackground3,
    );
    diff(
      'neutralBackground3Hover',
      current.neutralBackground3Hover,
      base.neutralBackground3Hover,
    );
    diff(
      'neutralBackground3Pressed',
      current.neutralBackground3Pressed,
      base.neutralBackground3Pressed,
    );
    diff(
      'neutralBackground3Selected',
      current.neutralBackground3Selected,
      base.neutralBackground3Selected,
    );
    diff(
      'neutralBackground4',
      current.neutralBackground4,
      base.neutralBackground4,
    );
    diff(
      'neutralBackground5',
      current.neutralBackground5,
      base.neutralBackground5,
    );
    diff(
      'neutralBackground6',
      current.neutralBackground6,
      base.neutralBackground6,
    );
    diff(
      'neutralBackgroundDisabled',
      current.neutralBackgroundDisabled,
      base.neutralBackgroundDisabled,
    );
    diff(
      'neutralBackgroundInverted',
      current.neutralBackgroundInverted,
      base.neutralBackgroundInverted,
    );
    diff(
      'stencilBackground1',
      current.stencilBackground1,
      base.stencilBackground1,
    );
    diff(
      'stencilBackground2',
      current.stencilBackground2,
      base.stencilBackground2,
    );
    // Group 2: Subtle & Control Interaction Fills (10)
    diff('subtleBackground', current.subtleBackground, base.subtleBackground);
    diff(
      'subtleBackgroundHover',
      current.subtleBackgroundHover,
      base.subtleBackgroundHover,
    );
    diff(
      'subtleBackgroundPressed',
      current.subtleBackgroundPressed,
      base.subtleBackgroundPressed,
    );
    diff(
      'subtleBackgroundSelected',
      current.subtleBackgroundSelected,
      base.subtleBackgroundSelected,
    );
    diff(
      'subtleBackgroundDisabled',
      current.subtleBackgroundDisabled,
      base.subtleBackgroundDisabled,
    );
    diff(
      'controlFillDefault',
      current.controlFillDefault,
      base.controlFillDefault,
    );
    diff(
      'controlFillSecondary',
      current.controlFillSecondary,
      base.controlFillSecondary,
    );
    diff(
      'controlFillTertiary',
      current.controlFillTertiary,
      base.controlFillTertiary,
    );
    diff(
      'controlFillInputActive',
      current.controlFillInputActive,
      base.controlFillInputActive,
    );
    diff('scrollbarOverlay', current.scrollbarOverlay, base.scrollbarOverlay);
    // Group 3: Layered Cards, Surfaces & Smoke Overlay (6)
    diff(
      'surfaceCardDefault',
      current.surfaceCardDefault,
      base.surfaceCardDefault,
    );
    diff(
      'surfaceCardSecondary',
      current.surfaceCardSecondary,
      base.surfaceCardSecondary,
    );
    diff(
      'surfaceCardTertiary',
      current.surfaceCardTertiary,
      base.surfaceCardTertiary,
    );
    diff(
      'surfaceLayerDefault',
      current.surfaceLayerDefault,
      base.surfaceLayerDefault,
    );
    diff('surfaceLayerAlt', current.surfaceLayerAlt, base.surfaceLayerAlt);
    diff('smokeBackground', current.smokeBackground, base.smokeBackground);
    // Group 4: Foregrounds & Text Hierarchy (14)
    diff(
      'neutralForeground1',
      current.neutralForeground1,
      base.neutralForeground1,
    );
    diff(
      'neutralForeground1Hover',
      current.neutralForeground1Hover,
      base.neutralForeground1Hover,
    );
    diff(
      'neutralForeground1Pressed',
      current.neutralForeground1Pressed,
      base.neutralForeground1Pressed,
    );
    diff(
      'neutralForeground1Selected',
      current.neutralForeground1Selected,
      base.neutralForeground1Selected,
    );
    diff(
      'neutralForeground2',
      current.neutralForeground2,
      base.neutralForeground2,
    );
    diff(
      'neutralForeground2Hover',
      current.neutralForeground2Hover,
      base.neutralForeground2Hover,
    );
    diff(
      'neutralForeground2Pressed',
      current.neutralForeground2Pressed,
      base.neutralForeground2Pressed,
    );
    diff(
      'neutralForeground2Selected',
      current.neutralForeground2Selected,
      base.neutralForeground2Selected,
    );
    diff(
      'neutralForeground3',
      current.neutralForeground3,
      base.neutralForeground3,
    );
    diff(
      'neutralForeground4',
      current.neutralForeground4,
      base.neutralForeground4,
    );
    diff(
      'neutralForegroundDisabled',
      current.neutralForegroundDisabled,
      base.neutralForegroundDisabled,
    );
    diff(
      'neutralForegroundInverted',
      current.neutralForegroundInverted,
      base.neutralForegroundInverted,
    );
    diff(
      'neutralForegroundOnBrand',
      current.neutralForegroundOnBrand,
      base.neutralForegroundOnBrand,
    );
    diff(
      'neutralForegroundOnBrandSecondary',
      current.neutralForegroundOnBrandSecondary,
      base.neutralForegroundOnBrandSecondary,
    );
    return fields;
  }

  @override
  Widget build(final BuildContext context) {
    final colors = theme.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        ColorGroupExpander(
          title: '1. Neutral Backgrounds (19 slots)',
          slots: [
            (
              'neutralBackground1',
              colors.neutralBackground1,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground1: c)),
            ),
            (
              'neutralBackground1Hover',
              colors.neutralBackground1Hover,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground1Hover: c)),
            ),
            (
              'neutralBackground1Pressed',
              colors.neutralBackground1Pressed,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground1Pressed: c)),
            ),
            (
              'neutralBackground1Selected',
              colors.neutralBackground1Selected,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground1Selected: c)),
            ),
            (
              'neutralBackground2',
              colors.neutralBackground2,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground2: c)),
            ),
            (
              'neutralBackground2Hover',
              colors.neutralBackground2Hover,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground2Hover: c)),
            ),
            (
              'neutralBackground2Pressed',
              colors.neutralBackground2Pressed,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground2Pressed: c)),
            ),
            (
              'neutralBackground2Selected',
              colors.neutralBackground2Selected,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground2Selected: c)),
            ),
            (
              'neutralBackground3',
              colors.neutralBackground3,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground3: c)),
            ),
            (
              'neutralBackground3Hover',
              colors.neutralBackground3Hover,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground3Hover: c)),
            ),
            (
              'neutralBackground3Pressed',
              colors.neutralBackground3Pressed,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground3Pressed: c)),
            ),
            (
              'neutralBackground3Selected',
              colors.neutralBackground3Selected,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground3Selected: c)),
            ),
            (
              'neutralBackground4',
              colors.neutralBackground4,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground4: c)),
            ),
            (
              'neutralBackground5',
              colors.neutralBackground5,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground5: c)),
            ),
            (
              'neutralBackground6',
              colors.neutralBackground6,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackground6: c)),
            ),
            (
              'neutralBackgroundDisabled',
              colors.neutralBackgroundDisabled,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackgroundDisabled: c)),
            ),
            (
              'neutralBackgroundInverted',
              colors.neutralBackgroundInverted,
              (final c) =>
                  _updateColors(colors.copyWith(neutralBackgroundInverted: c)),
            ),
            (
              'stencilBackground1',
              colors.stencilBackground1,
              (final c) =>
                  _updateColors(colors.copyWith(stencilBackground1: c)),
            ),
            (
              'stencilBackground2',
              colors.stencilBackground2,
              (final c) =>
                  _updateColors(colors.copyWith(stencilBackground2: c)),
            ),
          ],
        ),
        ColorGroupExpander(
          title: '2. Subtle & Control Interaction Fills (10 slots)',
          slots: [
            (
              'subtleBackground',
              colors.subtleBackground,
              (final c) => _updateColors(colors.copyWith(subtleBackground: c)),
            ),
            (
              'subtleBackgroundHover',
              colors.subtleBackgroundHover,
              (final c) =>
                  _updateColors(colors.copyWith(subtleBackgroundHover: c)),
            ),
            (
              'subtleBackgroundPressed',
              colors.subtleBackgroundPressed,
              (final c) =>
                  _updateColors(colors.copyWith(subtleBackgroundPressed: c)),
            ),
            (
              'subtleBackgroundSelected',
              colors.subtleBackgroundSelected,
              (final c) =>
                  _updateColors(colors.copyWith(subtleBackgroundSelected: c)),
            ),
            (
              'subtleBackgroundDisabled',
              colors.subtleBackgroundDisabled,
              (final c) =>
                  _updateColors(colors.copyWith(subtleBackgroundDisabled: c)),
            ),
            (
              'controlFillDefault',
              colors.controlFillDefault,
              (final c) =>
                  _updateColors(colors.copyWith(controlFillDefault: c)),
            ),
            (
              'controlFillSecondary',
              colors.controlFillSecondary,
              (final c) =>
                  _updateColors(colors.copyWith(controlFillSecondary: c)),
            ),
            (
              'controlFillTertiary',
              colors.controlFillTertiary,
              (final c) =>
                  _updateColors(colors.copyWith(controlFillTertiary: c)),
            ),
            (
              'controlFillInputActive',
              colors.controlFillInputActive,
              (final c) =>
                  _updateColors(colors.copyWith(controlFillInputActive: c)),
            ),
            (
              'scrollbarOverlay',
              colors.scrollbarOverlay,
              (final c) => _updateColors(colors.copyWith(scrollbarOverlay: c)),
            ),
          ],
        ),
        ColorGroupExpander(
          title: '3. Layered Cards, Surfaces & Smoke Overlay (6 slots)',
          slots: [
            (
              'surfaceCardDefault',
              colors.surfaceCardDefault,
              (final c) =>
                  _updateColors(colors.copyWith(surfaceCardDefault: c)),
            ),
            (
              'surfaceCardSecondary',
              colors.surfaceCardSecondary,
              (final c) =>
                  _updateColors(colors.copyWith(surfaceCardSecondary: c)),
            ),
            (
              'surfaceCardTertiary',
              colors.surfaceCardTertiary,
              (final c) =>
                  _updateColors(colors.copyWith(surfaceCardTertiary: c)),
            ),
            (
              'surfaceLayerDefault',
              colors.surfaceLayerDefault,
              (final c) =>
                  _updateColors(colors.copyWith(surfaceLayerDefault: c)),
            ),
            (
              'surfaceLayerAlt',
              colors.surfaceLayerAlt,
              (final c) => _updateColors(colors.copyWith(surfaceLayerAlt: c)),
            ),
            (
              'smokeBackground',
              colors.smokeBackground,
              (final c) => _updateColors(colors.copyWith(smokeBackground: c)),
            ),
          ],
        ),
        ColorGroupExpander(
          title: '4. Foregrounds & Text Hierarchy (14 slots)',
          slots: [
            (
              'neutralForeground1',
              colors.neutralForeground1,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground1: c)),
            ),
            (
              'neutralForeground1Hover',
              colors.neutralForeground1Hover,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground1Hover: c)),
            ),
            (
              'neutralForeground1Pressed',
              colors.neutralForeground1Pressed,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground1Pressed: c)),
            ),
            (
              'neutralForeground1Selected',
              colors.neutralForeground1Selected,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground1Selected: c)),
            ),
            (
              'neutralForeground2',
              colors.neutralForeground2,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground2: c)),
            ),
            (
              'neutralForeground2Hover',
              colors.neutralForeground2Hover,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground2Hover: c)),
            ),
            (
              'neutralForeground2Pressed',
              colors.neutralForeground2Pressed,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground2Pressed: c)),
            ),
            (
              'neutralForeground2Selected',
              colors.neutralForeground2Selected,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground2Selected: c)),
            ),
            (
              'neutralForeground3',
              colors.neutralForeground3,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground3: c)),
            ),
            (
              'neutralForeground4',
              colors.neutralForeground4,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForeground4: c)),
            ),
            (
              'neutralForegroundDisabled',
              colors.neutralForegroundDisabled,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForegroundDisabled: c)),
            ),
            (
              'neutralForegroundInverted',
              colors.neutralForegroundInverted,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForegroundInverted: c)),
            ),
            (
              'neutralForegroundOnBrand',
              colors.neutralForegroundOnBrand,
              (final c) =>
                  _updateColors(colors.copyWith(neutralForegroundOnBrand: c)),
            ),
            (
              'neutralForegroundOnBrandSecondary',
              colors.neutralForegroundOnBrandSecondary,
              (final c) => _updateColors(
                colors.copyWith(neutralForegroundOnBrandSecondary: c),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Reusable collapsible group of color token slots shared by
/// [NeutralColorEditor] and [SemanticColorEditor].
class ColorGroupExpander extends StatelessWidget {
  const ColorGroupExpander({
    required this.title,
    required this.slots,
    super.key,
  });
  final String title;
  final List<(String, Color, ValueChanged<Color>)> slots;
  @override
  Widget build(final BuildContext context) {
    return Expander(
      header: Text(title),
      content: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final (label, color, onColorChanged) in slots)
            ThemeColorSlotButton(
              label: label,
              color: color,
              onChanged: onColorChanged,
            ),
        ],
      ),
    );
  }
}
