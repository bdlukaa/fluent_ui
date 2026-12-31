import 'package:example/widgets/code_snippet_card.dart';
import 'package:example/widgets/page.dart';
import 'package:fluent_ui/fluent_ui.dart';

class PipsPagerPage extends StatefulWidget {
  const PipsPagerPage({super.key});

  @override
  State<PipsPagerPage> createState() => _PipsPagerPageState();
}

class _PipsPagerPageState extends State<PipsPagerPage> with PageMixin {
  static final colors = <(String, AccentColor)>[
    ('Yellow', Colors.yellow),
    ('Orange', Colors.orange),
    ('Red', Colors.red),
    ('Magenta', Colors.magenta),
    ('Purple', Colors.purple),
    ('Blue', Colors.blue),
    ('Teal', Colors.teal),
    ('Green', Colors.green),
  ];

  static const numberOfPages = 10;

  final controller = PageController();
  int colorIndex = 0;

  int index = 0;
  bool enabled = true;
  bool wrap = false;
  Axis direction = Axis.horizontal;
  PipsPagerButtonVisibility previousButtonVisibility =
      PipsPagerButtonVisibility.visible;
  PipsPagerButtonVisibility nextButtonVisibility =
      PipsPagerButtonVisibility.visible;

  int styledIndex = 0;

  int unknownIndex = 0;
  int? knownNumberOfPages;

  int manyIndex = 0;
  double maxVisiblePips = 7;

  /// Pretends to load a page, and to find out that the eighth one is the last.
  void loadPage(int index) {
    setState(() {
      unknownIndex = index;
      if (index == 7) knownNumberOfPages = 8;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final buttonStyle = ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(theme.accentColor),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        return states.isHovered
            ? theme.resources.subtleFillColorSecondary
            : theme.resources.subtleFillColorTransparent;
      }),
      shape: const WidgetStatePropertyAll(CircleBorder()),
    );

    return ScaffoldPage.scrollable(
      header: const PageHeader(title: Text('PipsPager')),
      children: [
        description(
          content: const Text(
            'The PipsPager displays the pages of a collection as dots, called '
            'pips. Use it when the pages do not need to be numbered, such as '
            'below the photos of an album.',
          ),
        ),
        description(
          content: const Text(
            'Click a pip to navigate to its page, or focus the pager, move '
            'between the pips with the arrow keys and press Enter or Space.',
          ),
        ),
        subtitle(content: const Text('A PipsPager with a FlipView')),
        CodeSnippetCard(
          codeSnippet:
              '''
final controller = PageController();
int index = 0;

Column(
  children: [
    SizedBox(
      height: 180,
      width: 400,
      child: FlipView(
        controller: controller,
        onPageChanged: (value) => setState(() => index = value),
        children: [...],
      ),
    ),
    PipsPager(
      numberOfPages: ${colors.length},
      selectedIndex: index,
      onChanged: (value) => controller.animateToPage(
        value,
        duration: theme.slowAnimationDuration,
        curve: theme.animationCurve,
      ),
    ),
  ],
)''',
          child: Column(
            children: [
              SizedBox(
                height: 180,
                width: 400,
                child: FlipView(
                  controller: controller,
                  onPageChanged: (value) => setState(() => colorIndex = value),
                  children: [
                    for (final (name, color) in colors)
                      ColoredBox(
                        color: color,
                        child: Center(
                          child: Text(
                            name,
                            style: theme.typography.subtitle?.copyWith(
                              color: color.basedOnLuminance(),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              PipsPager(
                numberOfPages: colors.length,
                selectedIndex: colorIndex,
                onChanged: (value) => controller.animateToPage(
                  value,
                  duration: theme.slowAnimationDuration,
                  curve: theme.animationCurve,
                ),
              ),
            ],
          ),
        ),
        subtitle(content: const Text('A PipsPager with buttons')),
        description(
          content: const Text(
            'The buttons are hidden when there is no page to navigate to, '
            'unless the pager wraps.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet:
              '''
int index = 0;

PipsPager(
  numberOfPages: $numberOfPages,
  selectedIndex: index,
  direction: $direction,
  previousButtonVisibility: $previousButtonVisibility,
  nextButtonVisibility: $nextButtonVisibility,
  wrap: $wrap,
  onChanged: ${enabled ? '(value) => setState(() => index = value)' : 'null'},
)''',
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 120,
                  child: Center(
                    child: PipsPager(
                      numberOfPages: numberOfPages,
                      selectedIndex: index,
                      direction: direction,
                      previousButtonVisibility: previousButtonVisibility,
                      nextButtonVisibility: nextButtonVisibility,
                      wrap: wrap,
                      onChanged: enabled
                          ? (value) => setState(() => index = value)
                          : null,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text('Page ${index + 1} of $numberOfPages'),
                  InfoLabel(
                    label: 'Direction',
                    child: ComboBox<Axis>(
                      value: direction,
                      items: [
                        for (final value in Axis.values)
                          ComboBoxItem(value: value, child: Text(value.name)),
                      ],
                      onChanged: (value) => setState(() => direction = value!),
                    ),
                  ),
                  InfoLabel(
                    label: 'Previous button',
                    child: _VisibilityComboBox(
                      value: previousButtonVisibility,
                      onChanged: (value) =>
                          setState(() => previousButtonVisibility = value),
                    ),
                  ),
                  InfoLabel(
                    label: 'Next button',
                    child: _VisibilityComboBox(
                      value: nextButtonVisibility,
                      onChanged: (value) =>
                          setState(() => nextButtonVisibility = value),
                    ),
                  ),
                  ToggleSwitch(
                    checked: wrap,
                    onChanged: (value) => setState(() => wrap = value),
                    content: const Text('Wrap'),
                  ),
                  ToggleSwitch(
                    checked: !enabled,
                    onChanged: (value) => setState(() => enabled = !value),
                    content: const Text('Disabled'),
                  ),
                ],
              ),
            ],
          ),
        ),
        subtitle(content: const Text('A PipsPager with custom styles')),
        description(
          content: const Text(
            'The styles customize the color, the size and the shape of the '
            'pips and of the buttons.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet: '''
PipsPager(
  numberOfPages: 5,
  selectedIndex: index,
  previousButtonVisibility: PipsPagerButtonVisibility.visible,
  nextButtonVisibility: PipsPagerButtonVisibility.visible,
  normalPipStyle: const ButtonStyle(
    iconSize: WidgetStatePropertyAll(6),
    shape: WidgetStatePropertyAll(RoundedRectangleBorder()),
  ),
  selectedPipStyle: ButtonStyle(
    foregroundColor: WidgetStatePropertyAll(theme.accentColor),
    iconSize: const WidgetStatePropertyAll(10),
    shape: const WidgetStatePropertyAll(RoundedRectangleBorder()),
  ),
  previousButtonStyle: buttonStyle,
  nextButtonStyle: buttonStyle,
  onChanged: (value) => setState(() => index = value),
)

final buttonStyle = ButtonStyle(
  foregroundColor: WidgetStatePropertyAll(theme.accentColor),
  backgroundColor: WidgetStateProperty.resolveWith((states) {
    return states.isHovered
        ? theme.resources.subtleFillColorSecondary
        : theme.resources.subtleFillColorTransparent;
  }),
  shape: const WidgetStatePropertyAll(CircleBorder()),
);''',
          child: Center(
            child: PipsPager(
              numberOfPages: 5,
              selectedIndex: styledIndex,
              previousButtonVisibility: PipsPagerButtonVisibility.visible,
              nextButtonVisibility: PipsPagerButtonVisibility.visible,
              normalPipStyle: const ButtonStyle(
                iconSize: WidgetStatePropertyAll(6),
                shape: WidgetStatePropertyAll(RoundedRectangleBorder()),
              ),
              selectedPipStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(theme.accentColor),
                iconSize: const WidgetStatePropertyAll(10),
                shape: const WidgetStatePropertyAll(RoundedRectangleBorder()),
              ),
              previousButtonStyle: buttonStyle,
              nextButtonStyle: buttonStyle,
              onChanged: (value) => setState(() => styledIndex = value),
            ),
          ),
        ),
        subtitle(content: const Text('A PipsPager with many pages')),
        description(
          content: const Text(
            'When there are more pages than maxVisiblePips, the pager scrolls '
            'to keep the selected pip in the center.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet:
              '''
int index = 0;

PipsPager(
  numberOfPages: 50,
  selectedIndex: index,
  maxVisiblePips: ${maxVisiblePips.toInt()},
  onChanged: (value) => setState(() => index = value),
)''',
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: PipsPager(
                    numberOfPages: 50,
                    selectedIndex: manyIndex,
                    maxVisiblePips: maxVisiblePips.toInt(),
                    onChanged: (value) => setState(() => manyIndex = value),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text('Page ${manyIndex + 1} of 50'),
                  InfoLabel(
                    label: 'Visible pips: ${maxVisiblePips.toInt()}',
                    child: SizedBox(
                      width: 180,
                      child: Slider(
                        min: 1,
                        max: 15,
                        divisions: 14,
                        value: maxVisiblePips,
                        onChanged: (value) =>
                            setState(() => maxVisiblePips = value),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        subtitle(
          content: const Text('A PipsPager with an unknown number of pages'),
        ),
        description(
          content: const Text(
            'Use this when the pages are loaded on demand. A pip is added each '
            'time the last one is selected. Here, the pager finds out that '
            'there are 8 pages when the last one is loaded.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet: '''
int index = 0;
int? numberOfPages;

PipsPager(
  numberOfPages: numberOfPages,
  selectedIndex: index,
  nextButtonVisibility: PipsPagerButtonVisibility.visible,
  onChanged: (value) {
    setState(() {
      index = value;
      if (isLastPage(value)) numberOfPages = value + 1;
    });
  },
)''',
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: PipsPager(
                    numberOfPages: knownNumberOfPages,
                    selectedIndex: unknownIndex,
                    previousButtonVisibility: PipsPagerButtonVisibility.visible,
                    nextButtonVisibility: PipsPagerButtonVisibility.visible,
                    onChanged: loadPage,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text(
                    'Page ${unknownIndex + 1} of ${knownNumberOfPages ?? '?'}',
                  ),
                  Button(
                    onPressed: () => setState(() {
                      unknownIndex = 0;
                      knownNumberOfPages = null;
                    }),
                    child: const Text('Reset'),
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

class _VisibilityComboBox extends StatelessWidget {
  const _VisibilityComboBox({required this.value, required this.onChanged});

  final PipsPagerButtonVisibility value;
  final ValueChanged<PipsPagerButtonVisibility> onChanged;

  @override
  Widget build(BuildContext context) {
    return ComboBox<PipsPagerButtonVisibility>(
      value: value,
      items: [
        for (final value in PipsPagerButtonVisibility.values)
          ComboBoxItem(value: value, child: Text(value.name)),
      ],
      onChanged: (value) => onChanged(value!),
    );
  }
}
