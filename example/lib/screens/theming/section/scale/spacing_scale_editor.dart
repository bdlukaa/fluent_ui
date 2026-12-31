import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for all 12 properties of [FluentSpacingTokens]
/// (`none` through `xxxl` plus `textControlPadding`), plus Dart serialization.
class SpacingScaleEditor extends StatelessWidget {
  const SpacingScaleEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static String? serialize(
    final FluentSpacingTokens current,
    final FluentSpacingTokens base,
  ) {
    final fields = <String>[];
    void diff(final String name, final double a, final double b) {
      if ((a - b).abs() > 0.01) {
        fields.add('    $name: ${a.toStringAsFixed(1)},');
      }
    }

    diff('none', current.none, base.none);
    diff('xxs', current.xxs, base.xxs);
    diff('xs', current.xs, base.xs);
    diff('sNudge', current.sNudge, base.sNudge);
    diff('s', current.s, base.s);
    diff('mNudge', current.mNudge, base.mNudge);
    diff('m', current.m, base.m);
    diff('l', current.l, base.l);
    diff('xl', current.xl, base.xl);
    diff('xxl', current.xxl, base.xxl);
    diff('xxxl', current.xxxl, base.xxxl);

    if (current.textControlPadding != base.textControlPadding) {
      fields.add(
        '    textControlPadding: ${DartLiteralFormatters.formatEdgeInsets(current.textControlPadding)},',
      );
    }

    if (fields.isEmpty) return null;
    return 'theme.spacing.copyWith(\n${fields.join('\n')}\n  )';
  }

  @override
  Widget build(final BuildContext context) {
    final spacing = theme.spacing;

    return Expander(
      header: const Text(
        'Spacing Scale — FluentSpacingTokens (All 12 properties)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Wrap(
            spacing: 6,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(spacing: FluentSpacingTokens.winUI3),
                ),
                child: const Text('WinUI 3'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(spacing: FluentSpacingTokens.fluent2),
                ),
                child: const Text('Fluent 2'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(spacing: FluentSpacingTokens.fluent1),
                ),
                child: const Text('Fluent 1'),
              ),
            ],
          ),
          ThemeSliderRow(
            label: 'none',
            value: spacing.none,
            min: 0,
            max: 8,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(none: v))),
          ),
          ThemeSliderRow(
            label: 'xxs',
            value: spacing.xxs,
            min: 0,
            max: 12,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(xxs: v))),
          ),
          ThemeSliderRow(
            label: 'xs',
            value: spacing.xs,
            min: 0,
            max: 16,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(xs: v))),
          ),
          ThemeSliderRow(
            label: 'sNudge',
            value: spacing.sNudge,
            min: 0,
            max: 20,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(sNudge: v))),
          ),
          ThemeSliderRow(
            label: 's',
            value: spacing.s,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(s: v))),
          ),
          ThemeSliderRow(
            label: 'mNudge',
            value: spacing.mNudge,
            min: 0,
            max: 28,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(mNudge: v))),
          ),
          ThemeSliderRow(
            label: 'm',
            value: spacing.m,
            min: 0,
            max: 32,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(m: v))),
          ),
          ThemeSliderRow(
            label: 'l',
            value: spacing.l,
            min: 0,
            max: 40,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(l: v))),
          ),
          ThemeSliderRow(
            label: 'xl',
            value: spacing.xl,
            min: 0,
            max: 48,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(xl: v))),
          ),
          ThemeSliderRow(
            label: 'xxl',
            value: spacing.xxl,
            min: 0,
            max: 64,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(xxl: v))),
          ),
          ThemeSliderRow(
            label: 'xxxl',
            value: spacing.xxxl,
            min: 0,
            max: 80,
            suffix: 'px',
            onChanged: (final v) =>
                onChanged(theme.copyWith(spacing: spacing.copyWith(xxxl: v))),
          ),
          const Divider(),
          ThemeEdgeInsetsEditor(
            label: 'textControlPadding',
            value: spacing.textControlPadding,
            max: 32,
            onChanged: (final insets) => onChanged(
              theme.copyWith(
                spacing: spacing.copyWith(textControlPadding: insets),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
