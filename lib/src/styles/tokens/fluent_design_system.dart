import 'package:flutter/foundation.dart';

/// Identifies which Microsoft Fluent design language variant a [FluentThemeData]
/// resolves its color, radius, spacing, shadow, motion, and backdrop tokens to.
enum FluentDesignSystem {
  /// Automatically selects [winUI] on Windows desktop platforms and
  /// [fluentTwo] on Web, macOS, iOS, Android, and Linux.
  auto,

  /// Microsoft WinUI 3 (Windows App SDK / Windows 11) design tokens.
  winUI,

  /// Microsoft Fluent 2 (Fluent UI v9 / Web & cross-platform) design tokens.
  fluentTwo,

  /// Microsoft Fluent 1 (Fabric / Fluent UI v8) classic design tokens.
  fluentOne;

  /// Resolves [auto] into a concrete design system ([winUI] or [fluentTwo])
  /// for the given [platform].
  FluentDesignSystem resolve([TargetPlatform? platform]) {
    if (this != FluentDesignSystem.auto) return this;
    final effectivePlatform = platform ?? defaultTargetPlatform;
    return effectivePlatform == TargetPlatform.windows
        ? FluentDesignSystem.winUI
        : FluentDesignSystem.fluentTwo;
  }

  /// The default input control border treatment associated with this design
  /// system.
  FluentInputBorderStyle get defaultInputBorderStyle {
    return switch (resolve()) {
      FluentDesignSystem.winUI => FluentInputBorderStyle.bottomAccent,
      FluentDesignSystem.fluentTwo => FluentInputBorderStyle.bottomAccent,
      FluentDesignSystem.fluentOne => FluentInputBorderStyle.fullOutline,
      FluentDesignSystem.auto => FluentInputBorderStyle.bottomAccent,
    };
  }
}

/// Controls how interactive text inputs (`TextBox`, `AutoSuggestBox`,
/// `NumberBox`, `ComboBox`) render their resting and focused borders.
enum FluentInputBorderStyle {
  /// Renders a subtle perimeter stroke with a thicker 2px bottom accent
  /// indicator on focus (WinUI 3 and Fluent 2 default).
  bottomAccent,

  /// Renders a uniform 1px–2px perimeter border around all four sides
  /// (Fluent 1 / Fabric classic style).
  fullOutline,
}
