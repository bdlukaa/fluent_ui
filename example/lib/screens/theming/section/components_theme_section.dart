import 'package:fluent_ui/fluent_ui.dart';
import 'components/button_theme_editor.dart';
import 'components/chrome_style_theme_editor.dart';
import 'components/feedback_layout_theme_editor.dart';
import 'components/navigation_theme_editor.dart';
import 'components/overlay_theme_editor.dart';
import 'components/selection_theme_editor.dart';
import 'components/slider_theme_editor.dart';

/// Master expandable container rendering all 7 exhaustive component and style
/// editors covering all 16 theme properties on [FluentThemeData].
class ComponentThemesSection extends StatelessWidget {
  const ComponentThemesSection({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;
  @override
  Widget build(final BuildContext context) {
    return Expander(
      header: const Text(
        'Component Sub-Themes (All 16 FluentThemeData Theme Properties)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ButtonThemeEditor(theme: theme, onChanged: onChanged),
          SelectionThemeEditor(theme: theme, onChanged: onChanged),
          SliderThemeEditor(theme: theme, onChanged: onChanged),
          NavigationThemeEditor(theme: theme, onChanged: onChanged),
          OverlayThemeEditor(theme: theme, onChanged: onChanged),
          FeedbackLayoutThemeEditor(theme: theme, onChanged: onChanged),
          ChromeStyleThemeEditor(theme: theme, onChanged: onChanged),
        ],
      ),
    );
  }
}
