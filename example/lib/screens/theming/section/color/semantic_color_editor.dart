import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import 'neutral_color_editor.dart';

/// Editor and Dart serializer for Groups 5–8 of [FluentColorTokens]
/// (all 52 brand, stroke/focus, semantic status, and ambient glow slots).
class SemanticColorEditor extends StatelessWidget {
  const SemanticColorEditor({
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

    // Group 5: Brand, Compound Brand & Inverted Brand Slots (22)
    diff('brandBackground', current.brandBackground, base.brandBackground);
    diff('brandBackgroundHover', current.brandBackgroundHover, base.brandBackgroundHover);
    diff('brandBackgroundPressed', current.brandBackgroundPressed, base.brandBackgroundPressed);
    diff('brandBackgroundSelected', current.brandBackgroundSelected, base.brandBackgroundSelected);
    diff('brandBackgroundDisabled', current.brandBackgroundDisabled, base.brandBackgroundDisabled);
    diff('brandBackground2', current.brandBackground2, base.brandBackground2);
    diff('brandBackground2Hover', current.brandBackground2Hover, base.brandBackground2Hover);
    diff('brandBackground2Pressed', current.brandBackground2Pressed, base.brandBackground2Pressed);
    diff('brandBackgroundInverted', current.brandBackgroundInverted, base.brandBackgroundInverted);
    diff('brandForegroundInverted', current.brandForegroundInverted, base.brandForegroundInverted);
    diff('brandForeground1', current.brandForeground1, base.brandForeground1);
    diff('brandForeground2', current.brandForeground2, base.brandForeground2);
    diff('brandForegroundLink', current.brandForegroundLink, base.brandForegroundLink);
    diff('brandForegroundLinkHover', current.brandForegroundLinkHover, base.brandForegroundLinkHover);
    diff('brandForegroundLinkPressed', current.brandForegroundLinkPressed, base.brandForegroundLinkPressed);
    diff('brandStroke1', current.brandStroke1, base.brandStroke1);
    diff('brandStroke2', current.brandStroke2, base.brandStroke2);
    diff('compoundBrandBackground', current.compoundBrandBackground, base.compoundBrandBackground);
    diff('compoundBrandBackgroundHover', current.compoundBrandBackgroundHover, base.compoundBrandBackgroundHover);
    diff('compoundBrandBackgroundPressed', current.compoundBrandBackgroundPressed, base.compoundBrandBackgroundPressed);
    diff('compoundBrandForeground', current.compoundBrandForeground, base.compoundBrandForeground);
    diff('compoundBrandStroke', current.compoundBrandStroke, base.compoundBrandStroke);

    // Group 6: Strokes, Dividers & Focus Rings (12)
    diff('neutralStroke1', current.neutralStroke1, base.neutralStroke1);
    diff('neutralStroke1Hover', current.neutralStroke1Hover, base.neutralStroke1Hover);
    diff('neutralStroke1Pressed', current.neutralStroke1Pressed, base.neutralStroke1Pressed);
    diff('neutralStroke1Selected', current.neutralStroke1Selected, base.neutralStroke1Selected);
    diff('neutralStroke2', current.neutralStroke2, base.neutralStroke2);
    diff('neutralStroke3', current.neutralStroke3, base.neutralStroke3);
    diff('neutralStrokeAccessible', current.neutralStrokeAccessible, base.neutralStrokeAccessible);
    diff('neutralStrokeDisabled', current.neutralStrokeDisabled, base.neutralStrokeDisabled);
    diff('dividerStroke', current.dividerStroke, base.dividerStroke);
    diff('controlElevationBorder', current.controlElevationBorder, base.controlElevationBorder);
    diff('focusStrokeOuter', current.focusStrokeOuter, base.focusStrokeOuter);
    diff('focusStrokeInner', current.focusStrokeInner, base.focusStrokeInner);

    // Group 7: Semantic Status Tokens (16)
    diff('statusSuccessBackground1', current.statusSuccessBackground1, base.statusSuccessBackground1);
    diff('statusSuccessBackground2', current.statusSuccessBackground2, base.statusSuccessBackground2);
    diff('statusSuccessForeground1', current.statusSuccessForeground1, base.statusSuccessForeground1);
    diff('statusSuccessBorder1', current.statusSuccessBorder1, base.statusSuccessBorder1);
    diff('statusWarningBackground1', current.statusWarningBackground1, base.statusWarningBackground1);
    diff('statusWarningBackground2', current.statusWarningBackground2, base.statusWarningBackground2);
    diff('statusWarningForeground1', current.statusWarningForeground1, base.statusWarningForeground1);
    diff('statusWarningBorder1', current.statusWarningBorder1, base.statusWarningBorder1);
    diff('statusDangerBackground1', current.statusDangerBackground1, base.statusDangerBackground1);
    diff('statusDangerBackground2', current.statusDangerBackground2, base.statusDangerBackground2);
    diff('statusDangerForeground1', current.statusDangerForeground1, base.statusDangerForeground1);
    diff('statusDangerBorder1', current.statusDangerBorder1, base.statusDangerBorder1);
    diff('statusInfoBackground1', current.statusInfoBackground1, base.statusInfoBackground1);
    diff('statusInfoBackground2', current.statusInfoBackground2, base.statusInfoBackground2);
    diff('statusInfoForeground1', current.statusInfoForeground1, base.statusInfoForeground1);
    diff('statusInfoBorder1', current.statusInfoBorder1, base.statusInfoBorder1);

    // Group 8: Expressive Ambient Glows (2)
    diff('ambientGlowPrimary', current.ambientGlowPrimary, base.ambientGlowPrimary);
    diff('ambientGlowSecondary', current.ambientGlowSecondary, base.ambientGlowSecondary);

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
          title: '5. Brand, Compound Brand & Inverted Brand (22 slots)',
          slots: [
            ('brandBackground', colors.brandBackground, (final c) =>
                _updateColors(colors.copyWith(brandBackground: c))),
            ('brandBackgroundHover', colors.brandBackgroundHover,
                (final c) => _updateColors(
                    colors.copyWith(brandBackgroundHover: c))),
            ('brandBackgroundPressed', colors.brandBackgroundPressed,
                (final c) => _updateColors(
                    colors.copyWith(brandBackgroundPressed: c))),
            ('brandBackgroundSelected', colors.brandBackgroundSelected,
                (final c) => _updateColors(
                    colors.copyWith(brandBackgroundSelected: c))),
            ('brandBackgroundDisabled', colors.brandBackgroundDisabled,
                (final c) => _updateColors(
                    colors.copyWith(brandBackgroundDisabled: c))),
            ('brandBackground2', colors.brandBackground2, (final c) =>
                _updateColors(colors.copyWith(brandBackground2: c))),
            ('brandBackground2Hover', colors.brandBackground2Hover,
                (final c) => _updateColors(
                    colors.copyWith(brandBackground2Hover: c))),
            ('brandBackground2Pressed', colors.brandBackground2Pressed,
                (final c) => _updateColors(
                    colors.copyWith(brandBackground2Pressed: c))),
            ('brandBackgroundInverted', colors.brandBackgroundInverted,
                (final c) => _updateColors(
                    colors.copyWith(brandBackgroundInverted: c))),
            ('brandForegroundInverted', colors.brandForegroundInverted,
                (final c) => _updateColors(
                    colors.copyWith(brandForegroundInverted: c))),
            ('brandForeground1', colors.brandForeground1, (final c) =>
                _updateColors(colors.copyWith(brandForeground1: c))),
            ('brandForeground2', colors.brandForeground2, (final c) =>
                _updateColors(colors.copyWith(brandForeground2: c))),
            ('brandForegroundLink', colors.brandForegroundLink, (final c) =>
                _updateColors(colors.copyWith(brandForegroundLink: c))),
            ('brandForegroundLinkHover', colors.brandForegroundLinkHover,
                (final c) => _updateColors(
                    colors.copyWith(brandForegroundLinkHover: c))),
            ('brandForegroundLinkPressed', colors.brandForegroundLinkPressed,
                (final c) => _updateColors(
                    colors.copyWith(brandForegroundLinkPressed: c))),
            ('brandStroke1', colors.brandStroke1, (final c) =>
                _updateColors(colors.copyWith(brandStroke1: c))),
            ('brandStroke2', colors.brandStroke2, (final c) =>
                _updateColors(colors.copyWith(brandStroke2: c))),
            ('compoundBrandBackground', colors.compoundBrandBackground,
                (final c) => _updateColors(
                    colors.copyWith(compoundBrandBackground: c))),
            ('compoundBrandBackgroundHover',
                colors.compoundBrandBackgroundHover, (final c) =>
                    _updateColors(colors.copyWith(
                        compoundBrandBackgroundHover: c))),
            ('compoundBrandBackgroundPressed',
                colors.compoundBrandBackgroundPressed, (final c) =>
                    _updateColors(colors.copyWith(
                        compoundBrandBackgroundPressed: c))),
            ('compoundBrandForeground', colors.compoundBrandForeground,
                (final c) => _updateColors(
                    colors.copyWith(compoundBrandForeground: c))),
            ('compoundBrandStroke', colors.compoundBrandStroke, (final c) =>












































(final c) => _updateColors(
colors.copyWith(statusSuccessBackground2: c))),
('statusSuccessForeground1', colors.statusSuccessForeground1,
(final c) => _updateColors(
colors.copyWith(statusSuccessForeground1: c))),
('statusSuccessBorder1', colors.statusSuccessBorder1, (final c) =>
_updateColors(colors.copyWith(statusSuccessBorder1: c))),
('statusWarningBackground1', colors.statusWarningBackground1,
(final c) => _updateColors(
colors.copyWith(statusWarningBackground1: c))),
('statusWarningBackground2', colors.statusWarningBackground2,
(final c) => _updateColors(
colors.copyWith(statusWarningBackground2: c))),
('statusWarningForeground1', colors.statusWarningForeground1,
(final c) => _updateColors(
colors.copyWith(statusWarningForeground1: c))),
('statusWarningBorder1', colors.statusWarningBorder1, (final c) =>
_updateColors(colors.copyWith(statusWarningBorder1: c))),
('statusDangerBackground1', colors.statusDangerBackground1,
(final c) => _updateColors(
colors.copyWith(statusDangerBackground1: c))),
('statusDangerBackground2', colors.statusDangerBackground2,
(final c) => _updateColors(
colors.copyWith(statusDangerBackground2: c))),
('statusDangerForeground1', colors.statusDangerForeground1,
(final c) => _updateColors(
colors.copyWith(statusDangerForeground1: c))),
('statusDangerBorder1', colors.statusDangerBorder1, (final c) =>
_updateColors(colors.copyWith(statusDangerBorder1: c))),
('statusInfoBackground1', colors.statusInfoBackground1,
(final c) => _updateColors(
colors.copyWith(statusInfoBackground1: c))),
('statusInfoBackground2', colors.statusInfoBackground2,
(final c) => _updateColors(
colors.copyWith(statusInfoBackground2: c))),
('statusInfoForeground1', colors.statusInfoForeground1,
(final c) => _updateColors(
colors.copyWith(statusInfoForeground1: c))),
('statusInfoBorder1', colors.statusInfoBorder1, (final c) =>
_updateColors(colors.copyWith(statusInfoBorder1: c))),
],
),
ColorGroupExpander(
title: '8. Expressive Ambient Glows (2 slots)',
slots: [
('ambientGlowPrimary', colors.ambientGlowPrimary, (final c) =>
_updateColors(colors.copyWith(ambientGlowPrimary: c))),
('ambientGlowSecondary', colors.ambientGlowSecondary, (final c) =>
_updateColors(colors.copyWith(ambientGlowSecondary: c))),
],
),
],
);
}
}
