import 'package:fluent_ui/fluent_ui.dart';

import 'scale/backdrop_scale_editor.dart';
import 'scale/elevation_scale_editor.dart';
import 'scale/geometry_scale_editor.dart';
import 'scale/motion_scale_editor.dart';
import 'scale/spacing_scale_editor.dart';

/// Master expandable container rendering all 5 modular scale editors
/// covering all Layer 1 & Layer 2 non-color tokens on [FluentThemeData].
class ScaleTokensSection extends StatelessWidget {
  const ScaleTokensSection({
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
        'Geometry, Spacing, Elevation, Motion & Backdrops (All Layer 1–2 Scales)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          GeometryScaleEditor(theme: theme, onChanged: onChanged),
          SpacingScaleEditor(theme: theme, onChanged: onChanged),
          ElevationScaleEditor(theme: theme, onChanged: onChanged),
          MotionScaleEditor(theme: theme, onChanged: onChanged),
          BackdropScaleEditor(theme: theme, onChanged: onChanged),
        ],
      ),
    );
  }
}
