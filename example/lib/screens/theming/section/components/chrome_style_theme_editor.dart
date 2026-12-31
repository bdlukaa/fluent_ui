import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [ScrollbarThemeData] (all 18 properties),
/// [FocusThemeData] (all 6 properties), [IconThemeData] (all 9 properties),
/// and [Typography] + fontFamily (all 13 text slots + system presets),
/// plus Dart serialization.
class ChromeStyleThemeEditor extends StatelessWidget {
  const ChromeStyleThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static List<String> serialize(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];

    // 1. ScrollbarThemeData (all 18 properties)
    final sCur = current.scrollbarTheme;
    final sBase = base.scrollbarTheme;
    if (sCur != sBase) {
      final fields = <String>[];
      if (sCur.thickness != sBase.thickness && sCur.thickness != null) {
        fields.add('    thickness: ${sCur.thickness!.toStringAsFixed(1)},');
      }
      if (sCur.hoveringThickness != sBase.hoveringThickness &&
          sCur.hoveringThickness != null) {
        fields.add(
          '    hoveringThickness: ${sCur.hoveringThickness!.toStringAsFixed(1)},',
        );
      }
      if (sCur.backgroundColor != sBase.backgroundColor &&
          sCur.backgroundColor != null) {
        fields.add(
          '    backgroundColor: ${DartLiteralFormatters.formatColor(sCur.backgroundColor!)},',
        );
      }
      if (sCur.scrollbarColor != sBase.scrollbarColor &&
          sCur.scrollbarColor != null) {
        fields.add(
          '    scrollbarColor: ${DartLiteralFormatters.formatColor(sCur.scrollbarColor!)},',
        );
      }
      if (sCur.scrollbarPressingColor != sBase.scrollbarPressingColor &&
          sCur.scrollbarPressingColor != null) {
        fields.add(
          '    scrollbarPressingColor: ${DartLiteralFormatters.formatColor(sCur.scrollbarPressingColor!)},',
        );
      }
      if (sCur.radius != sBase.radius && sCur.radius != null) {
        fields.add(
          '    radius: Radius.circular(${sCur.radius!.x.toStringAsFixed(1)}),',
        );
      }
      if (sCur.hoveringRadius != sBase.hoveringRadius &&
          sCur.hoveringRadius != null) {
        fields.add(
          '    hoveringRadius: Radius.circular(${sCur.hoveringRadius!.x.toStringAsFixed(1)}),',
        );
      }
      if (sCur.mainAxisMargin != sBase.mainAxisMargin &&
          sCur.mainAxisMargin != null) {
        fields.add(
          '    mainAxisMargin: ${sCur.mainAxisMargin!.toStringAsFixed(1)},',
        );
      }
      if (sCur.hoveringMainAxisMargin != sBase.hoveringMainAxisMargin &&
          sCur.hoveringMainAxisMargin != null) {
        fields.add(
          '    hoveringMainAxisMargin: ${sCur.hoveringMainAxisMargin!.toStringAsFixed(1)},',
        );
      }
      if (sCur.crossAxisMargin != sBase.crossAxisMargin &&
          sCur.crossAxisMargin != null) {
        fields.add(
          '    crossAxisMargin: ${sCur.crossAxisMargin!.toStringAsFixed(1)},',
        );
      }
      if (sCur.hoveringCrossAxisMargin != sBase.hoveringCrossAxisMargin &&
          sCur.hoveringCrossAxisMargin != null) {
        fields.add(
          '    hoveringCrossAxisMargin: ${sCur.hoveringCrossAxisMargin!.toStringAsFixed(1)},',
        );
      }
      if (sCur.minThumbLength != sBase.minThumbLength &&
          sCur.minThumbLength != null) {
        fields.add(
          '    minThumbLength: ${sCur.minThumbLength!.toStringAsFixed(1)},',
        );
      }
      if (sCur.trackBorderColor != sBase.trackBorderColor &&
          sCur.trackBorderColor != null) {
        fields.add(
          '    trackBorderColor: ${DartLiteralFormatters.formatColor(sCur.trackBorderColor!)},',
        );
      }
      if (sCur.hoveringTrackBorderColor != sBase.hoveringTrackBorderColor &&
          sCur.hoveringTrackBorderColor != null) {
        fields.add(
          '    hoveringTrackBorderColor: ${DartLiteralFormatters.formatColor(sCur.hoveringTrackBorderColor!)},',
        );
      }
      if (sCur.padding != sBase.padding && sCur.padding != null) {
        fields.add(
          '    padding: ${DartLiteralFormatters.formatEdgeInsets(sCur.padding!)},',
        );
      }
      if (sCur.hoveringPadding != sBase.hoveringPadding &&
          sCur.hoveringPadding != null) {
        fields.add(
          '    hoveringPadding: ${DartLiteralFormatters.formatEdgeInsets(sCur.hoveringPadding!)},',
        );
      }
      if (sCur.expandContractAnimationDuration !=
              sBase.expandContractAnimationDuration &&
          sCur.expandContractAnimationDuration != null) {
        fields.add(
          '    expandContractAnimationDuration: ${DartLiteralFormatters.formatDuration(sCur.expandContractAnimationDuration!)},',
        );
      }
      if (sCur.contractDelay != sBase.contractDelay &&
          sCur.contractDelay != null) {
        fields.add(
          '    contractDelay: ${DartLiteralFormatters.formatDuration(sCur.contractDelay!)},',
        );
      }
      if (fields.isNotEmpty) {
        args.add(
          '  scrollbarTheme: ScrollbarThemeData(\n${fields.join('\n')}\n  ),',
        );
      }
    }

    // 2. FocusThemeData (all 6 properties)
    final fCur = current.focusTheme;
    final fBase = base.focusTheme;
    if (fCur != fBase) {
      final fields = <String>[];
      if (fCur.borderRadius != fBase.borderRadius &&
          fCur.borderRadius != null) {
        final r = fCur.borderRadius!.topLeft.x;
        fields.add(
          '    borderRadius: BorderRadius.circular(${r.toStringAsFixed(1)}),',
        );
      }
      if (fCur.primaryBorder != fBase.primaryBorder &&
          fCur.primaryBorder != null) {
        final side = fCur.primaryBorder!;
        fields.add(
          side == BorderSide.none
              ? '    primaryBorder: BorderSide.none,'
              : '    primaryBorder: BorderSide(color: ${DartLiteralFormatters.formatColor(side.color)}, width: ${side.width.toStringAsFixed(1)}),',
        );
      }
      if (fCur.secondaryBorder != fBase.secondaryBorder &&
          fCur.secondaryBorder != null) {
        final side = fCur.secondaryBorder!;
        fields.add(
          side == BorderSide.none
              ? '    secondaryBorder: BorderSide.none,'
              : '    secondaryBorder: BorderSide(color: ${DartLiteralFormatters.formatColor(side.color)}, width: ${side.width.toStringAsFixed(1)}),',
        );
      }
      if (fCur.glowColor != fBase.glowColor && fCur.glowColor != null) {
        fields.add(
          '    glowColor: ${DartLiteralFormatters.formatColor(fCur.glowColor!)},',
        );
      }
      if (fCur.glowFactor != fBase.glowFactor && fCur.glowFactor != null) {
        fields.add('    glowFactor: ${fCur.glowFactor!.toStringAsFixed(1)},');
      }
      if (fCur.renderOutside != fBase.renderOutside &&
          fCur.renderOutside != null) {
        fields.add('    renderOutside: ${fCur.renderOutside},');
      }
      if (fields.isNotEmpty) {
        args.add('  focusTheme: FocusThemeData(\n${fields.join('\n')}\n  ),');
      }
    }

    // 3. IconThemeData (all 9 properties)
    final iCur = current.iconTheme;
    final iBase = base.iconTheme;
    if (iCur != iBase) {
      final fields = <String>[];
      if (iCur.size != iBase.size && iCur.size != null) {
        fields.add('    size: ${iCur.size!.toStringAsFixed(1)},');
      }
      if (iCur.fill != iBase.fill && iCur.fill != null) {
        fields.add('    fill: ${iCur.fill!.toStringAsFixed(2)},');
      }
      if (iCur.weight != iBase.weight && iCur.weight != null) {
        fields.add('    weight: ${iCur.weight!.toStringAsFixed(0)},');
      }
      if (iCur.grade != iBase.grade && iCur.grade != null) {
        fields.add('    grade: ${iCur.grade!.toStringAsFixed(0)},');
      }
      if (iCur.opticalSize != iBase.opticalSize && iCur.opticalSize != null) {
        fields.add('    opticalSize: ${iCur.opticalSize!.toStringAsFixed(0)},');
      }
      if (iCur.color != iBase.color && iCur.color != null) {
        fields.add(
          '    color: ${DartLiteralFormatters.formatColor(iCur.color!)},',
        );
      }
      if (iCur.opacity != iBase.opacity && iCur.opacity != null) {
        fields.add('    opacity: ${iCur.opacity!.toStringAsFixed(2)},');
      }
      if (!listEquals(iCur.shadows, iBase.shadows) && iCur.shadows != null) {
        final shadowStrs = iCur.shadows!.map(
          (final s) =>
              'Shadow(color: ${DartLiteralFormatters.formatColor(s.color)}, offset: Offset(${s.offset.dx.toStringAsFixed(1)}, ${s.offset.dy.toStringAsFixed(1)}), blurRadius: ${s.blurRadius.toStringAsFixed(1)})',
        );
        fields.add('    shadows: <Shadow>[${shadowStrs.join(', ')}],');
      }
      if (iCur.applyTextScaling != iBase.applyTextScaling &&
          iCur.applyTextScaling != null) {
        fields.add('    applyTextScaling: ${iCur.applyTextScaling},');
      }
      if (fields.isNotEmpty) {
        args.add('  iconTheme: IconThemeData(\n${fields.join('\n')}\n  ),');
      }
    }

    // 4. Typography (all 13 text slots)
    final tCur = current.typography;
    final tBase = base.typography;
    if (tCur != tBase) {
      final fields = <String>[];
      void addSlot(final String name, final TextStyle? c, final TextStyle? b) {
        if (c != b && c != null) {
          fields.add('    $name: ${DartLiteralFormatters.formatTextStyle(c)},');
        }
      }

      addSlot('display', tCur.display, tBase.display);
      addSlot('hero', tCur.hero, tBase.hero);
      addSlot('titleLarge', tCur.titleLarge, tBase.titleLarge);
      addSlot('title1', tCur.title1, tBase.title1);
      addSlot('title', tCur.title, tBase.title);
      addSlot('title3', tCur.title3, tBase.title3);
      addSlot('subtitle', tCur.subtitle, tBase.subtitle);
      addSlot('subtitle2', tCur.subtitle2, tBase.subtitle2);
      addSlot('bodyLarge', tCur.bodyLarge, tBase.bodyLarge);
      addSlot('bodyStrong', tCur.bodyStrong, tBase.bodyStrong);
      addSlot('body', tCur.body, tBase.body);
      addSlot('caption', tCur.caption, tBase.caption);
      addSlot('caption2', tCur.caption2, tBase.caption2);
      if (fields.isNotEmpty) {
        args.add('  typography: Typography.raw(\n${fields.join('\n')}\n  ),');
      }
    }
    return args;
  }

  @override
  Widget build(final BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        _ScrollbarThemeExpander(theme: theme, onChanged: onChanged),
        _FocusThemeExpander(theme: theme, onChanged: onChanged),
        _IconThemeExpander(theme: theme, onChanged: onChanged),
        _TypographyThemeExpander(theme: theme, onChanged: onChanged),
      ],
    );
  }
}

class _ScrollbarThemeExpander extends StatelessWidget {
  const _ScrollbarThemeExpander({required this.theme, required this.onChanged});
  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;
  void _mergeScrollbar(final ScrollbarThemeData patch) {
    onChanged(
      theme.copyWith(scrollbarTheme: theme.scrollbarTheme.merge(patch)),
    );
  }

  @override
  Widget build(final BuildContext context) {
    final scrollbar = theme.scrollbarTheme;
    final colors = theme.colors;
    return Expander(
      header: const Text('ScrollbarThemeData (All 18 properties)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ThemeSliderRow(
            label: 'thickness',
            value: scrollbar.thickness ?? 2.0,
            min: 1,
            max: 20,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(thickness: v)),
          ),
          ThemeSliderRow(
            label: 'hoveringThickness',
            value: scrollbar.hoveringThickness ?? 6.0,
            min: 1,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(hoveringThickness: v)),
          ),
          ThemeSliderRow(
            label: 'radius',
            value: scrollbar.radius?.x ?? 100.0,
            min: 0,
            max: 100,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(radius: Radius.circular(v))),
          ),
          ThemeSliderRow(
            label: 'hoveringRadius',
            value: scrollbar.hoveringRadius?.x ?? 100.0,
            min: 0,
            max: 100,
            suffix: 'px',
            onChanged: (final v) => _mergeScrollbar(
              ScrollbarThemeData(hoveringRadius: Radius.circular(v)),
            ),
          ),
          ThemeSliderRow(
            label: 'minThumbLength',
            value: scrollbar.minThumbLength ?? 48.0,
            min: 12,
            max: 96,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(minThumbLength: v)),
          ),
          ThemeSliderRow(
            label: 'expandContractAnimationDuration',
            value:
                (scrollbar.expandContractAnimationDuration?.inMilliseconds ??
                        theme.fasterAnimationDuration.inMilliseconds)
                    .toDouble(),
            min: 0,
            max: 600,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _mergeScrollbar(
              ScrollbarThemeData(
                expandContractAnimationDuration: Duration(
                  milliseconds: ms.round(),
                ),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'contractDelay',
            value: (scrollbar.contractDelay?.inMilliseconds ?? 500).toDouble(),
            min: 0,
            max: 2000,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _mergeScrollbar(
              ScrollbarThemeData(
                contractDelay: Duration(milliseconds: ms.round()),
              ),
            ),
          ),
          const Divider(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ThemeColorSlotButton(
                label: 'backgroundColor',
                color: scrollbar.backgroundColor ?? colors.subtleBackground,
                onChanged: (final c) =>
                    _mergeScrollbar(ScrollbarThemeData(backgroundColor: c)),
              ),
              ThemeColorSlotButton(
                label: 'scrollbarColor',
                color: scrollbar.scrollbarColor ?? colors.neutralStroke1,
                onChanged: (final c) =>
                    _mergeScrollbar(ScrollbarThemeData(scrollbarColor: c)),
              ),
              ThemeColorSlotButton(
                label: 'scrollbarPressingColor',
                color:
                    scrollbar.scrollbarPressingColor ??
                    colors.neutralForeground2,
                onChanged: (final c) => _mergeScrollbar(
                  ScrollbarThemeData(scrollbarPressingColor: c),
                ),
              ),
              ThemeColorSlotButton(
                label: 'trackBorderColor',
                color: scrollbar.trackBorderColor ?? Colors.transparent,
                onChanged: (final c) =>
                    _mergeScrollbar(ScrollbarThemeData(trackBorderColor: c)),
              ),
              ThemeColorSlotButton(
                label: 'hoveringTrackBorderColor',
                color: scrollbar.hoveringTrackBorderColor ?? Colors.transparent,
                onChanged: (final c) => _mergeScrollbar(
                  ScrollbarThemeData(hoveringTrackBorderColor: c),
                ),
              ),
            ],
          ),
          const Divider(),
          ThemeEdgeInsetsEditor(
            label: 'padding',
            value: scrollbar.padding,
            max: 24,
            onChanged: (final insets) =>
                _mergeScrollbar(ScrollbarThemeData(padding: insets)),
          ),
          ThemeEdgeInsetsEditor(
            label: 'hoveringPadding',
            value: scrollbar.hoveringPadding,
            max: 24,
            onChanged: (final insets) =>
                _mergeScrollbar(ScrollbarThemeData(hoveringPadding: insets)),
          ),
          ThemeSliderRow(
            label: 'mainAxisMargin',
            value: scrollbar.mainAxisMargin ?? 0.0,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(mainAxisMargin: v)),
          ),
          ThemeSliderRow(
            label: 'hoveringMainAxisMargin',
            value: scrollbar.hoveringMainAxisMargin ?? 0.0,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(hoveringMainAxisMargin: v)),
          ),
          ThemeSliderRow(
            label: 'crossAxisMargin',
            value: scrollbar.crossAxisMargin ?? 0.0,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(crossAxisMargin: v)),
          ),
          ThemeSliderRow(
            label: 'hoveringCrossAxisMargin',
            value: scrollbar.hoveringCrossAxisMargin ?? 3.0,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(hoveringCrossAxisMargin: v)),
          ),
          Button(
            onPressed: () => onChanged(
              theme.copyWith(scrollbarTheme: const ScrollbarThemeData()),
            ),
            child: const Text('Reset ScrollbarThemeData'),
          ),
        ],
      ),
    );
  }
}

class _FocusThemeExpander extends StatelessWidget {
  const _FocusThemeExpander({required this.theme, required this.onChanged});
  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;
  void _mergeFocus(final FocusThemeData patch) {
    onChanged(theme.copyWith(focusTheme: theme.focusTheme.merge(patch)));
  }

  @override
  Widget build(final BuildContext context) {
    final focus = theme.focusTheme;
    final primary =
        focus.primaryBorder ??
        BorderSide(width: 2, color: theme.resources.focusStrokeColorOuter);
    final secondary =
        focus.secondaryBorder ??
        BorderSide(color: theme.resources.focusStrokeColorInner);
    return Expander(
      header: const Text('FocusThemeData (All 6 properties)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ThemeBorderRadiusEditor(
            label: 'borderRadius',
            value: focus.borderRadius ?? BorderRadius.circular(6),
            onChanged: (final r) =>
                _mergeFocus(FocusThemeData(borderRadius: r)),
          ),
          ToggleSwitch(
            checked: focus.renderOutside ?? true,
            content: const Text('renderOutside'),
            onChanged: (final v) =>
                _mergeFocus(FocusThemeData(renderOutside: v)),
          ),
          const Divider(),
          ThemeColorSlotButton(
            label: 'primaryBorder color',
            color: primary.color,
            onChanged: (final c) => _mergeFocus(
              FocusThemeData(
                primaryBorder: BorderSide(color: c, width: primary.width),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'primaryBorder width',
            value: primary.width,
            min: 0,
            max: 6,
            suffix: 'px',
            onChanged: (final w) => _mergeFocus(
              FocusThemeData(
                primaryBorder: w <= 0
                    ? BorderSide.none
                    : BorderSide(color: primary.color, width: w),
              ),
            ),
          ),
          const Divider(),
          ThemeColorSlotButton(
            label: 'secondaryBorder color',
            color: secondary.color,
            onChanged: (final c) => _mergeFocus(
              FocusThemeData(
                secondaryBorder: BorderSide(color: c, width: secondary.width),
              ),
            ),
          ),
          ThemeSliderRow(
            label: 'secondaryBorder width',
            value: secondary.width,
            min: 0,
            max: 6,
            suffix: 'px',
            onChanged: (final w) => _mergeFocus(
              FocusThemeData(
                secondaryBorder: w <= 0
                    ? BorderSide.none
                    : BorderSide(color: secondary.color, width: w),
              ),
            ),
          ),
          const Divider(),
          ThemeColorSlotButton(
            label: 'glowColor',
            color: focus.glowColor ?? theme.accentColor.withValues(alpha: 0.15),
            onChanged: (final c) => _mergeFocus(FocusThemeData(glowColor: c)),
          ),
          ThemeSliderRow(
            label: 'glowFactor',
            value: focus.glowFactor ?? 0.0,
            min: 0,
            max: 4,
            decimals: 1,
            onChanged: (final g) => _mergeFocus(FocusThemeData(glowFactor: g)),
          ),
          Button(
            onPressed: () =>
                onChanged(theme.copyWith(focusTheme: const FocusThemeData())),
            child: const Text('Reset FocusThemeData'),
          ),
        ],
      ),
    );
  }
}

class _IconThemeExpander extends StatelessWidget {
  const _IconThemeExpander({required this.theme, required this.onChanged});
  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;
  static const List<(String, List<Shadow>?)> _shadowPresets = [
    ('None', null),
    (
      'Subtle Drop',
      <Shadow>[
        Shadow(color: Color(0x40000000), offset: Offset(0, 1), blurRadius: 3),
      ],
    ),
    (
      'Strong Glow',
      <Shadow>[
        Shadow(color: Color(0x800078D4), offset: Offset(0, 0), blurRadius: 8),
      ],
    ),
  ];
  void _mergeIcon(final IconThemeData patch) {
    onChanged(theme.copyWith(iconTheme: theme.iconTheme.merge(patch)));
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final iconTheme = theme.iconTheme;
    return Expander(
      header: const Text('IconThemeData (All 9 properties)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ThemeColorSlotButton(
            label: 'color',
            color: iconTheme.color ?? theme.colors.neutralForeground1,
            onChanged: (final c) => _mergeIcon(IconThemeData(color: c)),
          ),
          ThemeSliderRow(
            label: 'opacity',
            value: iconTheme.opacity ?? 1.0,
            min: 0.0,
            max: 1.0,
            decimals: 2,
            onChanged: (final o) => _mergeIcon(IconThemeData(opacity: o)),
          ),
          ThemeSliderRow(
            label: 'size',
            value: iconTheme.size ?? 18.0,
            min: 10,
            max: 36,
            suffix: 'px',
            onChanged: (final s) => _mergeIcon(IconThemeData(size: s)),
          ),
          ThemeSliderRow(
            label: 'fill',
            value: iconTheme.fill ?? 0.0,
            min: 0.0,
            max: 1.0,
            decimals: 2,
            onChanged: (final f) => _mergeIcon(IconThemeData(fill: f)),
          ),
          ThemeSliderRow(
            label: 'weight',
            value: iconTheme.weight ?? 400.0,
            min: 100,
            max: 700,
            decimals: 0,
            onChanged: (final w) => _mergeIcon(IconThemeData(weight: w)),
          ),
          ThemeSliderRow(
            label: 'grade',
            value: iconTheme.grade ?? 0.0,
            min: -25,
            max: 200,
            decimals: 0,
            onChanged: (final g) => _mergeIcon(IconThemeData(grade: g)),
          ),
          ThemeSliderRow(
            label: 'opticalSize',
            value: iconTheme.opticalSize ?? 24.0,
            min: 20,
            max: 48,
            decimals: 0,
            onChanged: (final os) => _mergeIcon(IconThemeData(opticalSize: os)),
          ),
          ToggleSwitch(
            checked: iconTheme.applyTextScaling ?? false,
            content: const Text('applyTextScaling'),
            onChanged: (final v) =>
                _mergeIcon(IconThemeData(applyTextScaling: v)),
          ),
          Text('shadows', style: typography.bodyStrong),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, shadows) in _shadowPresets)
                ToggleButton(
                  checked:
                      (iconTheme.shadows?.length ?? 0) ==
                      (shadows?.length ?? 0),
                  onChanged: (_) => onChanged(
                    theme.copyWith(
                      iconTheme: IconThemeData(
                        size: iconTheme.size,
                        fill: iconTheme.fill,
                        weight: iconTheme.weight,
                        grade: iconTheme.grade,
                        opticalSize: iconTheme.opticalSize,
                        color: iconTheme.color,
                        opacity: iconTheme.opacity,
                        shadows: shadows,
                        applyTextScaling: iconTheme.applyTextScaling,
                      ),
                    ),
                  ),
                  child: Text(label),
                ),
            ],
          ),
          Button(
            onPressed: () => onChanged(
              theme.copyWith(
                iconTheme: IconThemeData(
                  color: theme.colors.neutralForeground1,
                  size: 18,
                ),
              ),
            ),
            child: const Text('Reset IconThemeData'),
          ),
        ],
      ),
    );
  }
}

class _TypographyThemeExpander extends StatefulWidget {
  const _TypographyThemeExpander({
    required this.theme,
    required this.onChanged,
  });
  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;
  @override
  State<_TypographyThemeExpander> createState() =>
      _TypographyThemeExpanderState();
}

class _TypographyThemeExpanderState extends State<_TypographyThemeExpander> {
  final _fontController = TextEditingController();
  @override
  void dispose() {
    _fontController.dispose();
    super.dispose();
  }

  void _updateTypography(final Typography next) {
    widget.onChanged(widget.theme.copyWith(typography: next));
  }

  Typography _copyTypography(
    final Typography typo, {
    final TextStyle? display,
    final TextStyle? hero,
    final TextStyle? titleLarge,
    final TextStyle? title1,
    final TextStyle? title,
    final TextStyle? title3,
    final TextStyle? subtitle,
    final TextStyle? subtitle2,
    final TextStyle? bodyLarge,
    final TextStyle? bodyStrong,
    final TextStyle? body,
    final TextStyle? caption,
    final TextStyle? caption2,
  }) {
    return Typography.raw(
      display: display ?? typo.display,
      hero: hero ?? typo.hero,
      titleLarge: titleLarge ?? typo.titleLarge,
      title1: title1 ?? typo.title1,
      title: title ?? typo.title,
      title3: title3 ?? typo.title3,
      subtitle: subtitle ?? typo.subtitle,
      subtitle2: subtitle2 ?? typo.subtitle2,
      bodyLarge: bodyLarge ?? typo.bodyLarge,
      bodyStrong: bodyStrong ?? typo.bodyStrong,
      body: body ?? typo.body,
      caption: caption ?? typo.caption,
      caption2: caption2 ?? typo.caption2,
    );
  }

  @override
  Widget build(final BuildContext context) {
    final theme = widget.theme;
    final typo = theme.typography;
    final fg = theme.colors.neutralForeground1;
    final slots = <(String, TextStyle?, ValueChanged<TextStyle>)>[
      (
        'display',
        typo.display,
        (final s) => _updateTypography(_copyTypography(typo, display: s)),
      ),
      (
        'hero',
        typo.hero,
        (final s) => _updateTypography(_copyTypography(typo, hero: s)),
      ),
      (
        'titleLarge',
        typo.titleLarge,
        (final s) => _updateTypography(_copyTypography(typo, titleLarge: s)),
      ),
      (
        'title1',
        typo.title1,
        (final s) => _updateTypography(_copyTypography(typo, title1: s)),
      ),
      (
        'title',
        typo.title,
        (final s) => _updateTypography(_copyTypography(typo, title: s)),
      ),
      (
        'title3',
        typo.title3,
        (final s) => _updateTypography(_copyTypography(typo, title3: s)),
      ),
      (
        'subtitle',
        typo.subtitle,
        (final s) => _updateTypography(_copyTypography(typo, subtitle: s)),
      ),
      (
        'subtitle2',
        typo.subtitle2,
        (final s) => _updateTypography(_copyTypography(typo, subtitle2: s)),
      ),
      (
        'bodyLarge',
        typo.bodyLarge,
        (final s) => _updateTypography(_copyTypography(typo, bodyLarge: s)),
      ),
      (
        'bodyStrong',
        typo.bodyStrong,
        (final s) => _updateTypography(_copyTypography(typo, bodyStrong: s)),
      ),
      (
        'body',
        typo.body,
        (final s) => _updateTypography(_copyTypography(typo, body: s)),
      ),
      (
        'caption',
        typo.caption,
        (final s) => _updateTypography(_copyTypography(typo, caption: s)),
      ),
      (
        'caption2',
        typo.caption2,
        (final s) => _updateTypography(_copyTypography(typo, caption2: s)),
      ),
    ];
    return Expander(
      header: const Text(
        'Typography & fontFamily (All 13 text slots + Presets)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Button(
                onPressed: () => _updateTypography(
                  Typography.winUI3(brightness: theme.brightness, color: fg),
                ),
                child: const Text('WinUI 3 Typography'),
              ),
              Button(
                onPressed: () => _updateTypography(
                  Typography.fluent2(brightness: theme.brightness, color: fg),
                ),
                child: const Text('Fluent 2 Typography'),
              ),
              Button(
                onPressed: () => _updateTypography(
                  Typography.fluent1(brightness: theme.brightness, color: fg),
                ),
                child: const Text('Fluent 1 Typography'),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: TextBox(
                  controller: _fontController,
                  placeholder:
                      'Custom fontFamily (e.g. Segoe UI, Inter, Roboto)',
                ),
              ),
              Button(
                onPressed: () {
                  final family = _fontController.text.trim();
                  if (family.isEmpty) return;
                  _updateTypography(typo.apply(fontFamily: family));
                },
                child: const Text('Apply Font'),
              ),
            ],
          ),
          const Divider(),
          for (final (slotLabel, style, onStyleChanged) in slots)
            Expander(
              header: Text(slotLabel),
              content: ThemeTextStyleEditor(
                label: slotLabel,
                style: style,
                onChanged: onStyleChanged,
              ),
            ),
        ],
      ),
    );
  }
}
