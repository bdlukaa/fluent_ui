import 'package:fluent_ui/fluent_ui.dart';

import 'color/accent_tint_editor.dart';
import 'color/neutral_color_editor.dart';
import 'color/semantic_color_editor.dart';

/// Master expandable container rendering the 3 modular color editors
/// (`AccentTintEditor`, `NeutralColorEditor`, and `SemanticColorEditor`)
/// and serializing modified [FluentColorTokens] slots.
class ColorTokensSection extends StatelessWidget {
  const ColorTokensSection({
    required this.theme,
    required this.baseSystem,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final FluentDesignSystem baseSystem;
  final ValueChanged<FluentThemeData> onChanged;

  static String? serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final fields = <String>[
      ...NeutralColorEditor.serializeFields(current.colors, base.colors),
      ...SemanticColorEditor.serializeFields(current.colors, base.colors),
    ];
    if (fields.isEmpty) return null;
    return 'theme.colors.copyWith(\n${fields.join('\n')}\n  )';
  }

  @override
  Widget build(final BuildContext context) {
    return Expander(
      initiallyExpanded: true,
      header: const Text(
        'Colors, Accent Shades & Neutral Tinting (All 101 FluentColorTokens)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          AccentTintEditor(
            theme: theme,
            baseSystem: baseSystem,
            onChanged: onChanged,
          ),
          const Divider(),
          NeutralColorEditor(theme: theme, onChanged: onChanged),
          SemanticColorEditor(theme: theme, onChanged: onChanged),
        ],
      ),
    );
  }
}
