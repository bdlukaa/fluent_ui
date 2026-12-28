import 'package:fluent_ui/fluent_ui.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for [ScrollbarThemeData] (all 11 properties),
/// [FocusThemeData] (all 6 properties), [IconThemeData] (all 4 properties),
/// and [Typography] + fontFamily (all 8 text slots + system presets).
class ChromeStyleThemeEditor extends StatelessWidget {
  const ChromeStyleThemeEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });
  final FluentThemeData theme;
  final ValueChanged onChanged;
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
  final ValueChanged onChanged;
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
      header: const Text('ScrollbarThemeData (All 11 properties)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ThemeSliderRow(
            label: 'thickness',
            value: scrollbar.thickness ?? 6.0,
            min: 2,
            max: 20,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(thickness: v)),
          ),
          ThemeSliderRow(
            label: 'hoveringThickness',
            value: scrollbar.hoveringThickness ?? 10.0,
            min: 2,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(hoveringThickness: v)),
          ),
          ThemeSliderRow(
            label: 'radius',
            value: scrollbar.radius?.x ?? 4.0,
            min: 0,
            max: 16,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(radius: Radius.circular(v))),
          ),
          ThemeSliderRow(
            label: 'minThumbLength',
            value: scrollbar.minThumbLength ?? 24.0,
            min: 12,
            max: 96,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(minThumbLength: v)),
          ),
          ThemeSliderRow(
            label: 'expandContractDuration',
            value: (scrollbar.expandContractDuration?.inMilliseconds ?? 100)
                .toDouble(),
            min: 0,
            max: 600,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _mergeScrollbar(
              ScrollbarThemeData(
                expandContractDuration: Duration(milliseconds: ms.round()),
              ),
            ),
          ),
          const Divider(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ThemeColorSlotButton(
                label: 'scrollbarColor',
                color: scrollbar.scrollbarColor ?? colors.neutralStroke1,
                onChanged: (final c) =>
                    _mergeScrollbar(ScrollbarThemeData(scrollbarColor: c)),
              ),
              ThemeColorSlotButton(
                label: 'trackColor',
                color: scrollbar.trackColor ?? colors.subtleBackground,
                onChanged: (final c) =>
                    _mergeScrollbar(ScrollbarThemeData(trackColor: c)),
              ),
              ThemeColorSlotButton(
                label: 'hoveringTrackColor',
                color:
                    scrollbar.hoveringTrackColor ??
                    colors.subtleBackgroundHover,
                onChanged: (final c) =>
                    _mergeScrollbar(ScrollbarThemeData(hoveringTrackColor: c)),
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
            label: 'crossAxisMargin',
            value: scrollbar.crossAxisMargin ?? 2.0,
            min: 0,
            max: 24,
            suffix: 'px',
            onChanged: (final v) =>
                _mergeScrollbar(ScrollbarThemeData(crossAxisMargin: v)),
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
  final ValueChanged onChanged;
  void _mergeFocus(final FocusThemeData patch) {
    onChanged(theme.copyWith(focusTheme: theme.focusTheme.merge(patch)));
  }

  @override
  Widget build(final BuildContext context) {
    final focus = theme.focusTheme;
    final colors = theme.colors;
    final primary =
        focus.primaryBorder ??
        BorderSide(color: colors.neutralForeground1, width: 2.0);
    final secondary =
        focus.secondaryBorder ??
        BorderSide(color: colors.neutralBackground1, width: 1.0);
    return Expander(
      header: const Text('FocusThemeData (All 6 properties)'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ThemeBorderRadiusEditor(
            label: 'borderRadius',
            value:
                focus.borderRadius ??
                BorderRadius.circular(theme.radii.control),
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
            color: focus.glowColor ?? theme.accentColor.normal,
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
  final ValueChanged onChanged;
  static const List<(String, List?)> _shadowPresets = [
    ('None', null),
    (
      'Subtle Drop',
      [Shadow(color: Color(0x40000000), offset: Offset(0, 1), blurRadius: 3)],
    ),
    (
      'Strong Glow',
      [Shadow(color: Color(0x800078D4), offset: Offset(0, 0), blurRadius: 8)],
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
      header: const Text('IconThemeData (All 4 properties)'),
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
          Text('shadows', style: typography.bodyStrong),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, shadows) in shadowPresets)
                ToggleButton(
                  checked:
                      (iconTheme.shadows?.length ?? 0) ==
                      (shadows?.length ?? 0),
                  onChanged: () => onChanged(
                    theme.copyWith(
                      iconTheme: IconThemeData(
                        color: iconTheme.color,
                        opacity: iconTheme.opacity,
                        size: iconTheme.size,
                        shadows: shadows,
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
  final ValueChanged onChanged;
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

  @override
  Widget build(final BuildContext context) {
    final theme = widget.theme;
    final typo = theme.typography;
    final fg = theme.colors.neutralForeground1;
    return Expander(
      header: const Text(
        'Typography & fontFamily (All 8 text slots + Presets)',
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
          Expander(
            header: const Text('display'),
            content: ThemeTextStyleEditor(
              label: 'display',
              style: typo.display,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: s,
                  titleLarge: typo.titleLarge,
                  title: typo.title,
                  subtitle: typo.subtitle,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: typo.bodyStrong,
                  body: typo.body,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('titleLarge'),
            content: ThemeTextStyleEditor(
              label: 'titleLarge',
              style: typo.titleLarge,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: s,
                  title: typo.title,
                  subtitle: typo.subtitle,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: typo.bodyStrong,
                  body: typo.body,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('title'),
            content: ThemeTextStyleEditor(
              label: 'title',
              style: typo.title,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: typo.titleLarge,
                  title: s,
                  subtitle: typo.subtitle,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: typo.bodyStrong,
                  body: typo.body,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('subtitle'),
            content: ThemeTextStyleEditor(
              label: 'subtitle',
              style: typo.subtitle,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: typo.titleLarge,
                  title: typo.title,
                  subtitle: s,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: typo.bodyStrong,
                  body: typo.body,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('bodyLarge'),
            content: ThemeTextStyleEditor(
              label: 'bodyLarge',
              style: typo.bodyLarge,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: typo.titleLarge,
                  title: typo.title,
                  subtitle: typo.subtitle,
                  bodyLarge: s,
                  bodyStrong: typo.bodyStrong,
                  body: typo.body,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('bodyStrong'),
            content: ThemeTextStyleEditor(
              label: 'bodyStrong',
              style: typo.bodyStrong,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: typo.titleLarge,
                  title: typo.title,
                  subtitle: typo.subtitle,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: s,
                  body: typo.body,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('body'),
            content: ThemeTextStyleEditor(
              label: 'body',
              style: typo.body,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: typo.titleLarge,
                  title: typo.title,
                  subtitle: typo.subtitle,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: typo.bodyStrong,
                  body: s,
                  caption: typo.caption,
                ),
              ),
            ),
          ),
          Expander(
            header: const Text('caption'),
            content: ThemeTextStyleEditor(
              label: 'caption',
              style: typo.caption,
              onChanged: (final s) => _updateTypography(
                Typography.raw(
                  display: typo.display,
                  titleLarge: typo.titleLarge,
                  title: typo.title,
                  subtitle: typo.subtitle,
                  bodyLarge: typo.bodyLarge,
                  bodyStrong: typo.bodyStrong,
                  body: typo.body,
                  caption: s,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
