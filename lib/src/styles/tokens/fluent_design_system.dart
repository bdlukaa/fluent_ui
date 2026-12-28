import 'package:flutter/foundation.dart';

/// Identifies which Microsoft Fluent design language variant a [FluentThemeData]
/// resolves its color, radius, spacing, shadow, motion, and backdrop tokens to.
enum FluentDesignSystem {
  /// Automatically selects [winUI3] on Windows desktop platforms and
  /// [fluent2] on Web, macOS, iOS, Android, and Linux.
  auto,

  /// Microsoft WinUI 3 (Windows App SDK / Windows 11) design tokens.
  winUI3,

  /// Microsoft Fluent 2 (Fluent UI v9 / Web & cross-platform) design tokens.
  fluent2,

  /// Microsoft Fluent 1 (Fabric / Fluent UI v8) classic design tokens.
  fluent1;

  /// Resolves [auto] into a concrete design system ([winUI3] or [fluent2])
  /// for the given [platform].
  FluentDesignSystem resolve([TargetPlatform? platform]) {
    if (this != FluentDesignSystem.auto) return this;
    final effectivePlatform = platform ?? defaultTargetPlatform;
    return effectivePlatform == TargetPlatform.windows
        ? FluentDesignSystem.winUI3
        : FluentDesignSystem.fluent2;
  }

  /// The default input control border treatment associated with this design
  /// system.
  FluentInputBorderStyle get defaultInputBorderStyle {
    return switch (resolve()) {
      FluentDesignSystem.winUI3 => FluentInputBorderStyle.bottomAccent,
      FluentDesignSystem.fluent2 => FluentInputBorderStyle.bottomAccent,
      FluentDesignSystem.fluent1 => FluentInputBorderStyle.fullOutline,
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
