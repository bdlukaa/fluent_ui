import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_acrylic/flutter_acrylic.dart';
import 'package:system_theme/system_theme.dart';

enum NavigationIndicators { sticky, end }

class AppTheme extends ChangeNotifier {
  AccentColor? _color;
  AccentColor get color => _color ?? systemAccentColor;
  set color(final AccentColor color) {
    _color = color;
    _workingThemeLight = _workingThemeLight?.copyWith(accentColor: color);
    _workingThemeDark = _workingThemeDark?.copyWith(accentColor: color);
    notifyListeners();
  }

  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;
  set mode(final ThemeMode mode) {
    _mode = mode;
    notifyListeners();
  }

  PaneDisplayMode _displayMode = PaneDisplayMode.auto;
  PaneDisplayMode get displayMode => _displayMode;
  set displayMode(final PaneDisplayMode displayMode) {
    _displayMode = displayMode;
    notifyListeners();
  }

  NavigationIndicators _indicator = NavigationIndicators.sticky;
  NavigationIndicators get indicator => _indicator;
  set indicator(final NavigationIndicators indicator) {
    _indicator = indicator;
    notifyListeners();
  }

  WindowEffect _windowEffect = WindowEffect.disabled;
  WindowEffect get windowEffect => _windowEffect;
  set windowEffect(final WindowEffect windowEffect) {
    _windowEffect = windowEffect;
    notifyListeners();
  }

  void setEffect(final WindowEffect effect, final BuildContext context) {
    final theme = FluentTheme.of(context);
    Window.setEffect(
      effect: effect,
      color: [WindowEffect.solid, WindowEffect.acrylic].contains(effect)
          ? theme.micaBackgroundColor.withValues(alpha: 0.05)
          : Colors.transparent,
      dark: theme.brightness == Brightness.dark,
    );
  }

  TextDirection _textDirection = TextDirection.ltr;
  TextDirection get textDirection => _textDirection;
  set textDirection(final TextDirection direction) {
    _textDirection = direction;
    notifyListeners();
  }

  Locale? _locale;
  Locale? get locale => _locale;
  set locale(final Locale? locale) {
    _locale = locale;
    notifyListeners();
  }

  VisualDensity _visualDensity = VisualDensity.standard;
  VisualDensity get visualDensity => _visualDensity;
  set visualDensity(final VisualDensity density) {
    _visualDensity = density;
    _workingThemeLight = _workingThemeLight?.copyWith(visualDensity: density);
    _workingThemeDark = _workingThemeDark?.copyWith(visualDensity: density);
    notifyListeners();
  }

  double? _textScaleFactor;
  double? get textScaleFactor => _textScaleFactor;
  set textScaleFactor(final double? factor) {
    _textScaleFactor = factor;
    notifyListeners();
  }

  FluentDesignSystem _designSystem = FluentDesignSystem.auto;
  FluentDesignSystem get designSystem => _designSystem;

  FluentThemeData? _workingThemeLight;
  FluentThemeData? _workingThemeDark;
  bool _applyCustomThemeToApp = false;

  bool get applyCustomThemeToApp => _applyCustomThemeToApp;
  set applyCustomThemeToApp(final bool value) {
    if (_applyCustomThemeToApp == value) return;
    _applyCustomThemeToApp = value;
    notifyListeners();
  }

  /// Switches the active design system (from NavigationAppBar or Settings)
  /// and resets any custom Theme Page overrides back to the normal preset look.
  void setDesignSystem(final FluentDesignSystem system) {
    _designSystem = system;
    _workingThemeLight = null;
    _workingThemeDark = null;
    _applyCustomThemeToApp = false;
    notifyListeners();
  }

  /// Builds the default [FluentThemeData] for a given [designSystem] and [brightness].
  FluentThemeData buildPresetTheme({
    required final Brightness brightness,
    final FluentDesignSystem? system,
  }) {
    final targetSystem = system ?? _designSystem;
    final resolvedAccent = color;

    return switch (targetSystem) {
      FluentDesignSystem.auto => FluentThemeData.auto(
          brightness: brightness,
          accentColor: resolvedAccent,
          visualDensity: visualDensity,
        ),
      FluentDesignSystem.winUI3 => FluentThemeData.winUI3(
          brightness: brightness,
          accentColor: resolvedAccent,
          visualDensity: visualDensity,
        ),
      FluentDesignSystem.fluent2 => FluentThemeData.fluent2(
          brightness: brightness,
          accentColor: resolvedAccent,
          visualDensity: visualDensity,
        ),
      FluentDesignSystem.fluent1 => FluentThemeData.fluent1(
          brightness: brightness,
          accentColor: resolvedAccent,
          visualDensity: visualDensity,
        ),
    };
  }

  /// Returns the Theme Page's working [FluentThemeData] for [brightness].
  FluentThemeData getWorkingTheme(final Brightness brightness) {
    final stored = brightness == Brightness.dark
        ? _workingThemeDark
        : _workingThemeLight;
    return stored ?? buildPresetTheme(brightness: brightness);
  }

  /// Updates the Theme Page's working [FluentThemeData] and optionally toggles
  /// whether it is applied across the whole example app.
  void updateWorkingTheme(
    final FluentThemeData theme, {
    final bool? applyToApp,
  }) {
    if (theme.brightness == Brightness.dark) {
      _workingThemeDark = theme;
    } else {
      _workingThemeLight = theme;
    }
    if (applyToApp != null) {
      _applyCustomThemeToApp = applyToApp;
    }
    notifyListeners();
  }

  /// Resets the Theme Page's working theme back to a clean preset [system].
  void resetWorkingThemeToPreset(final FluentDesignSystem system) {
    _designSystem = system;
    _workingThemeLight = buildPresetTheme(
      brightness: Brightness.light,
      system: system,
    );
    _workingThemeDark = buildPresetTheme(
      brightness: Brightness.dark,
      system: system,
    );
    notifyListeners();
  }

  /// Merges a single widget page's sub-theme edits into the Theme Page's
  /// working [FluentThemeData] for both light and dark modes.
  void patchWorkingTheme(
    final FluentThemeData Function(FluentThemeData current) updater,
  ) {
    _workingThemeLight = updater(getWorkingTheme(Brightness.light));
    _workingThemeDark = updater(getWorkingTheme(Brightness.dark));
    notifyListeners();
  }

  /// Resolves the active [FluentThemeData] used by [FluentApp] in `main.dart`.
  FluentThemeData resolveAppTheme(final Brightness brightness) {
    if (_applyCustomThemeToApp) {
      return getWorkingTheme(brightness);
    }
    return buildPresetTheme(brightness: brightness);
  }
}

AccentColor get systemAccentColor {
  if (defaultTargetPlatform.supportsAccentColor) {
    return AccentColor.swatch({
      'darkest': SystemTheme.accentColor.darkest,
      'darker': SystemTheme.accentColor.darker,
      'dark': SystemTheme.accentColor.dark,
      'normal': SystemTheme.accentColor.accent,
      'light': SystemTheme.accentColor.light,
      'lighter': SystemTheme.accentColor.lighter,
      'lightest': SystemTheme.accentColor.lightest,
    });
  }
  return Colors.blue;
}
