import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';

import '../shared/dart_literal_formatters.dart';

/// Exhaustive editor and live preview for all 6 elevation levels of
/// [FluentShadowTokens] (`elevation2` through `elevation64`), plus Dart serialization.
class ElevationScaleEditor extends StatelessWidget {
  const ElevationScaleEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static FluentShadowTokens _scaleShadows(
    final FluentShadowTokens base, {
    final double blurMultiplier = 1.0,
    final double opacityMultiplier = 1.0,
  }) {
    List<BoxShadow> scaleList(final List<BoxShadow> list) {
      return <BoxShadow>[
        for (final s in list)
          s.copyWith(
            blurRadius: (s.blurRadius * blurMultiplier).clamp(0.0, 128.0),
            color: s.color.withValues(
              alpha: (s.color.a * opacityMultiplier).clamp(0.0, 1.0),
            ),
          ),
      ];
    }

    return FluentShadowTokens(
      elevation2: scaleList(base.elevation2),
      elevation4: scaleList(base.elevation4),
      elevation8: scaleList(base.elevation8),
      elevation16: scaleList(base.elevation16),
      elevation28: scaleList(base.elevation28),
      elevation64: scaleList(base.elevation64),
    );
  }

  static String? serialize(
    final FluentShadowTokens current,
    final FluentShadowTokens base,
  ) {
    if (current == base) return null;

    String formatShadowList(final List<BoxShadow> list) {
      if (list.isEmpty) return 'const <BoxShadow>[]';
      final items = list.map(
        (final s) =>
            'BoxShadow(color: ${DartLiteralFormatters.formatColor(s.color)}, offset: Offset(${s.offset.dx.toStringAsFixed(1)}, ${s.offset.dy.toStringAsFixed(1)}), blurRadius: ${s.blurRadius.toStringAsFixed(1)})',
      );
      return '<BoxShadow>[${items.join(', ')}]';
    }

    final fields = <String>[];
    if (!listEquals(current.elevation2, base.elevation2)) {
      fields.add('    elevation2: ${formatShadowList(current.elevation2)},');
    }
    if (!listEquals(current.elevation4, base.elevation4)) {
      fields.add('    elevation4: ${formatShadowList(current.elevation4)},');
    }
    if (!listEquals(current.elevation8, base.elevation8)) {
      fields.add('    elevation8: ${formatShadowList(current.elevation8)},');
    }
    if (!listEquals(current.elevation16, base.elevation16)) {
      fields.add('    elevation16: ${formatShadowList(current.elevation16)},');
    }
    if (!listEquals(current.elevation28, base.elevation28)) {
      fields.add('    elevation28: ${formatShadowList(current.elevation28)},');
    }
    if (!listEquals(current.elevation64, base.elevation64)) {
      fields.add('    elevation64: ${formatShadowList(current.elevation64)},');
    }

    if (fields.isEmpty) return null;
    return 'theme.shadows.copyWith(\n${fields.join('\n')}\n  )';
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final shadows = theme.shadows;
    return Expander(
      header: const Text(
        'Elevation Shadows — FluentShadowTokens (All 6 levels)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Wrap(
            spacing: 6,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    shadows: theme.brightness == Brightness.dark
                        ? FluentShadowTokens.winUI3Dark
                        : FluentShadowTokens.winUI3Light,
                  ),
                ),
                child: const Text('WinUI 3'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    shadows: theme.brightness == Brightness.dark
                        ? FluentShadowTokens.fluent2Dark
                        : FluentShadowTokens.fluent2Light,
                  ),
                ),
                child: const Text('Fluent 2'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(shadows: FluentShadowTokens.fluent1),
                ),
                child: const Text('Fluent 1'),
              ),
            ],
          ),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final (label, elevationList) in [
                ('elevation2', shadows.elevation2),
                ('elevation4', shadows.elevation4),
                ('elevation8', shadows.elevation8),
                ('elevation16', shadows.elevation16),
                ('elevation28', shadows.elevation28),
                ('elevation64', shadows.elevation64),
              ])
                Container(
                  width: 112,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: theme.colors.surfaceCardDefault,
                    borderRadius: BorderRadius.circular(theme.radii.medium),
                    border: Border.all(color: theme.colors.neutralStroke2),
                    boxShadow: elevationList,
                  ),
                  child: Text(label, style: typography.caption),
                ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    shadows: _scaleShadows(shadows, blurMultiplier: 0.75),
                  ),
                ),
                child: const Text('Tighter Blur (0.75x)'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    shadows: _scaleShadows(shadows, blurMultiplier: 1.35),
                  ),
                ),
                child: const Text('Softer Blur (1.35x)'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    shadows: _scaleShadows(shadows, opacityMultiplier: 0.75),
                  ),
                ),
                child: const Text('Subtler Opacity (0.75x)'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    shadows: _scaleShadows(shadows, opacityMultiplier: 1.35),
                  ),
                ),
                child: const Text('Deeper Opacity (1.35x)'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
