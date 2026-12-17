# fluent_ui

[![pub.dev](https://img.shields.io/pub/v/fluent_ui.svg)](https://pub.dev/packages/fluent_ui)
[![License](https://img.shields.io/github/license/bdlukaa/fluent_ui)](LICENSE)
[![Discord](https://img.shields.io/discord/809528329337962516?label=Discord)](https://discord.gg/674gpDQUVq)

A Flutter library for building Windows-style applications using Microsoft's Fluent Design language.

`fluent_ui` provides widgets inspired by [WinUI](https://learn.microsoft.com/en-us/windows/apps/develop/ui/controls/), including navigation, dialogs, menus, form controls, and window surfaces. It is built with Flutter and can be used on platforms other than Windows.

[**Live demo**](https://bdlukaa.github.io/fluent_ui/) · [**pub.dev**](https://pub.dev/packages/fluent_ui) · [**Example source**](https://github.com/bdlukaa/fluent_ui/tree/master/example)

![fluent_ui example app](images/example-showcase.png)

The live demo runs the example app in your browser. You can explore the available controls, switch between light and dark themes, and try different appearance settings.

## Getting started

Add the package to your project:

```sh
flutter pub add fluent_ui
```

Then use `FluentApp` instead of `MaterialApp`:

```dart
import 'package:fluent_ui/fluent_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FluentApp(
      title: 'My App',
      theme: FluentThemeData(
        accentColor: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldPage(
      header: const PageHeader(
        title: Text('Hello, Windows!'),
      ),
      content: Center(
        child: FilledButton(
          onPressed: () {},
          child: const Text('Get started'),
        ),
      ),
    );
  }
}
```

For more examples, browse the [example app](example/lib/) or try the [live demo](https://bdlukaa.github.io/fluent_ui/).

## Theming

You can customize the accent color, brightness, and other appearance settings with `FluentThemeData`.

```dart
FluentApp(
  theme: FluentThemeData(
    brightness: Brightness.light,
    accentColor: Colors.green,
  ),
  darkTheme: FluentThemeData(
    brightness: Brightness.dark,
    accentColor: Colors.green,
  ),
  themeMode: ThemeMode.system,
  home: const MyHomePage(),
)
```

To use the system accent color, see [system_theme](https://pub.dev/packages/system_theme).

## Localization

`fluent_ui` includes translations for built-in widget labels, tooltips, and other interface text.

`FluentApp` automatically registers the library's localization delegate and supports the locales defined by `FluentLocalizations.supportedLocales`. You can also set a locale explicitly:

```dart
FluentApp(
  locale: const Locale('pt'),
  home: const MyHomePage(),
)
```

See the [available translations](lib/l10n/) for the current list of languages.

If your application needs a locale that the library does not support, you may need to add a translation to avoid missing localization errors. See [issue #371](https://github.com/bdlukaa/fluent_ui/issues/371).

### Contributing translations

Translations are maintained as ARB files in [`lib/l10n`](lib/l10n/).

To add a language:

1. Fork the repository.
2. Copy [`intl_en.arb`](lib/l10n/intl_en.arb) to a new file named `intl_<locale>.arb`, using the appropriate language code.
3. Update the `@@locale` field and translate the messages. Keep the original message keys and placeholders.
4. Run `flutter gen-l10n` from the repository root to regenerate the localization files.
5. Open a pull request with your changes.

You can also update an existing translation by editing its ARB file and regenerating the localization files.

See [Flutter's internationalization guide](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization) for more information about ARB files and localization.

## Contributing

Bug reports, fixes, and new controls are welcome.

If you find an issue, check the [existing issues](https://github.com/bdlukaa/fluent_ui/issues) before opening a new one. Pull requests can be submitted [here](https://github.com/bdlukaa/fluent_ui/pulls).

The goal of the project is to follow native Windows UI behavior as closely as Flutter allows. When working on a control, Microsoft's [WinUI documentation](https://learn.microsoft.com/en-us/windows/apps/develop/ui/controls/) and [WinUI source](https://github.com/microsoft/microsoft-ui-xaml) are useful references.

I'm currently the primary maintainer, so reviews and releases may take some time. If you'd like to support the work, you can [sponsor me on GitHub](https://github.com/sponsors/bdlukaa/).
