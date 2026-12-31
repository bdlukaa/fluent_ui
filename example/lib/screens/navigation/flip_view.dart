import 'package:example/widgets/code_snippet_card.dart';
import 'package:example/widgets/page.dart';
import 'package:fluent_ui/fluent_ui.dart';

class FlipViewPage extends StatefulWidget {
  const FlipViewPage({super.key});

  @override
  State<FlipViewPage> createState() => _FlipViewPageState();
}

class _FlipViewPageState extends State<FlipViewPage> with PageMixin {
  static final photos = <(String, AccentColor)>[
    ('Cliff', Colors.blue),
    ('Grapes', Colors.purple),
    ('Rainier', Colors.teal),
    ('Sunset', Colors.orange),
    ('Valley', Colors.green),
  ];

  static const apps = <(String, IconData)>[
    ('Mail', WindowsIcons.mail),
    ('Calendar', WindowsIcons.calendar),
    ('Camera', WindowsIcons.camera),
    ('People', WindowsIcons.people),
  ];

  final controller = PageController();
  int index = 0;
  bool animate = true;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void flipTo(int index) {
    controller.animateToPage(
      index,
      duration: FluentTheme.of(context).slowAnimationDuration,
      curve: FluentTheme.of(context).animationCurve,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);

    return ScaffoldPage.scrollable(
      header: const PageHeader(title: Text('FlipView')),
      children: [
        description(
          content: const Text(
            'The FlipView lets you flip through a collection of items, one at a '
            'time, such as the photos of an album.',
          ),
        ),
        description(
          content: const Text(
            'Move the mouse over it to display its buttons, turn the mouse '
            'wheel, swipe it, or focus it and use the arrow keys, Page Up, '
            'Page Down, Home and End.',
          ),
        ),
        subtitle(content: const Text('A simple FlipView')),
        CodeSnippetCard(
          codeSnippet:
              '''
FlipView(
  animate: $animate,
  children: [
    Image.asset('assets/cliff.jpg', fit: BoxFit.cover),
    Image.asset('assets/grapes.jpg', fit: BoxFit.cover),
    Image.asset('assets/rainier.jpg', fit: BoxFit.cover),
    Image.asset('assets/sunset.jpg', fit: BoxFit.cover),
    Image.asset('assets/valley.jpg', fit: BoxFit.cover),
  ],
)''',
          child: Wrap(
            spacing: 20,
            runSpacing: 10,
            children: [
              SizedBox(
                height: 270,
                width: 400,
                child: FlipView(
                  animate: animate,
                  children: [
                    for (final (name, color) in photos)
                      _Photo(name: name, color: color),
                  ],
                ),
              ),
              ToggleSwitch(
                checked: animate,
                onChanged: (value) => setState(() => animate = value),
                content: const Text('Animate'),
              ),
            ],
          ),
        ),
        subtitle(content: const Text('A vertical FlipView')),
        description(
          content: const Text(
            'The items are built on demand. The background is visible because '
            'they are transparent.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet: '''
FlipView.builder(
  scrollDirection: Axis.vertical,
  backgroundColor: theme.resources.subtleFillColorSecondary,
  itemCount: apps.length,
  itemBuilder: (context, index) {
    final (name, icon) = apps[index];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        WindowsIcon(icon, size: 36),
        const SizedBox(height: 12),
        Text(name, style: theme.typography.subtitle),
      ],
    );
  },
)''',
          child: SizedBox(
            height: 180,
            width: 400,
            child: FlipView.builder(
              scrollDirection: Axis.vertical,
              backgroundColor: theme.resources.subtleFillColorSecondary,
              itemCount: apps.length,
              itemBuilder: (context, index) {
                final (name, icon) = apps[index];

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    WindowsIcon(icon, size: 36),
                    const SizedBox(height: 12),
                    Text(name, style: theme.typography.subtitle),
                  ],
                );
              },
            ),
          ),
        ),
        subtitle(content: const Text('Controlling a FlipView')),
        description(
          content: const Text(
            'Use a PageController to flip to an item from your own code, and '
            'onPageChanged to know which item is displayed. A PipsPager lets '
            'the user do both.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet: '''
final controller = PageController();
int index = 0;

FlipView(
  controller: controller,
  onPageChanged: (value) => setState(() => index = value),
  children: [...],
)

PipsPager(
  numberOfPages: photos.length,
  selectedIndex: index,
  onChanged: (value) => controller.animateToPage(
    value,
    duration: theme.slowAnimationDuration,
    curve: theme.animationCurve,
  ),
)

Button(
  onPressed: index == 0
      ? null
      : () => controller.animateToPage(
          0,
          duration: theme.slowAnimationDuration,
          curve: theme.animationCurve,
        ),
  child: const Text('First'),
)''',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 270,
                width: 400,
                child: FlipView(
                  controller: controller,
                  onPageChanged: (value) => setState(() => index = value),
                  children: [
                    for (final (name, color) in photos)
                      _Photo(name: name, color: color),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 400,
                child: PipsPager(
                  numberOfPages: photos.length,
                  selectedIndex: index,
                  onChanged: flipTo,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Button(
                    onPressed: index == 0 ? null : () => flipTo(0),
                    child: const Text('First'),
                  ),
                  Button(
                    onPressed: index == photos.length - 1
                        ? null
                        : () => flipTo(photos.length - 1),
                    child: const Text('Last'),
                  ),
                  Text('${photos[index].$1}, ${index + 1} of ${photos.length}'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A placeholder for a photo.
class _Photo extends StatelessWidget {
  const _Photo({required this.name, required this.color});

  final String name;
  final AccentColor color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.dark, color.darkest],
        ),
      ),
      child: Center(
        child: Text(
          name,
          style: FluentTheme.of(
            context,
          ).typography.title?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
