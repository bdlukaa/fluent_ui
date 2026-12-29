import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../theme.dart';

/// Reusable collapsible theme customizer for individual widget pages.
///
/// Wraps [previewBuilder] in a scoped [FluentTheme] so users can adjust
/// widget-specific theme properties in isolation via [editorBuilder], and
/// click "Save to Theme Page" to merge those changes into [AppTheme] via
/// [patchExtractor].
class WidgetThemeCustomizer extends StatefulWidget {
  const WidgetThemeCustomizer({
    required this.title,
    required this.editorBuilder,
    required this.previewBuilder,
    required this.patchExtractor,
    super.key,
  });

  final String title;
  final Widget Function(
    FluentThemeData localTheme,
    ValueChanged<FluentThemeData> onChanged,
  ) editorBuilder;
  final Widget Function(BuildContext context) previewBuilder;
  final FluentThemeData Function(
    FluentThemeData target,
    FluentThemeData edited,
  ) patchExtractor;

  @override
  State<WidgetThemeCustomizer> createState() => _WidgetThemeCustomizerState();
}

class _WidgetThemeCustomizerState extends State<WidgetThemeCustomizer> {
  FluentThemeData? _localOverride;
  bool _savedFeedback = false;

  @override
  Widget build(final BuildContext context) {
    final inheritedTheme = FluentTheme.of(context);
    final effectiveTheme = _localOverride ?? inheritedTheme;
    final isModified = _localOverride != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        FluentTheme(
          data: effectiveTheme,
          child: Builder(builder: widget.previewBuilder),
        ),
        Expander(
          header: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  const Icon(FluentIcons.color, size: 16),
                  Text(widget.title),
                ],
              ),
              if (isModified)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: effectiveTheme.accentColor.normal.withValues(
                      alpha: 0.15,
                    ),
                    borderRadius: BorderRadius.circular(
                      effectiveTheme.radii.small,
                    ),
                  ),
                  child: Text(
                    'Customized',
                    style: effectiveTheme.typography.caption,
                  ),
                ),
            ],
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              widget.editorBuilder(
                effectiveTheme,
                (final next) => setState(() {
                  _localOverride = next;
                  _savedFeedback = false;
                }),
              ),
              const Divider(),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton(
                    onPressed: () {
                      context.read<AppTheme>().patchWorkingTheme(
                            (final target) =>
                                widget.patchExtractor(target, effectiveTheme),
                          );
                      setState(() => _savedFeedback = true);
                    },
                    child: const Text('Save to Theme Page'),
                  ),
                  Button(
                    onPressed: isModified
                        ? () => setState(() {
                              _localOverride = null;
                              _savedFeedback = false;
                            })
                        : null,
                    child: const Text('Reset Local Preview'),
                  ),
                  if (_savedFeedback)
                    Text(
                      'Saved to Theme Studio working theme.',
                      style: effectiveTheme.typography.caption?.copyWith(
                        color: effectiveTheme.colors.statusSuccessForeground1,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
