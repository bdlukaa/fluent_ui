import 'package:fluent_ui/fluent_ui.dart';
/// Serializes a [FluentThemeData] instance into clean, copy-pasteable Dart
/// code across all 4 layers, omitting properties that still match the base preset.
class DartThemeSerializer {
const DartThemeSerializer._();
static String serialize(
final FluentThemeData theme, {
final FluentDesignSystem? baseSystemOverride,
}) {
final system = (baseSystemOverride ?? theme.designSystem).resolve();
final isDark = theme.brightness == Brightness.dark;
final basePreset = switch (system) {
FluentDesignSystem.winUI3 || FluentDesignSystem.auto =>
FluentThemeData.winUI3(brightness: theme.brightness),
FluentDesignSystem.fluent2 =>
FluentThemeData.fluent2(brightness: theme.brightness),
FluentDesignSystem.fluent1 =>
FluentThemeData.fluent1(brightness: theme.brightness),
};
final factoryName = switch (system) {
FluentDesignSystem.winUI3 || FluentDesignSystem.auto => 'winUI3',
FluentDesignSystem.fluent2 => 'fluent2',
FluentDesignSystem.fluent1 => 'fluent1',
};
final args = [];
if (isDark) {
args.add('  brightness: Brightness.dark,');
}
if (theme.accentColor != basePreset.accentColor) {
args.add('  accentColor: ${_formatAccentColor(theme.accentColor)},');
}
if (theme.neutralTintAmount > 0.0) {
args.add(
'  neutralTintAmount: ${theme.neutralTintAmount.toStringAsFixed(2)},',
);
}
if (theme.neutralTintColor != null) {
args.add(
'  neutralTintColor: ${_formatColor(theme.neutralTintColor!)},',
);
}
if (theme.inputBorderStyle != basePreset.inputBorderStyle) {
args.add('  inputBorderStyle: ${theme.inputBorderStyle},');
}
final buffer = StringBuffer()
..writeln('FluentThemeData.$factoryName(')
..writeAll(args.map((final line) => '$line\n'))
..write(')');
final copyWithArgs = [];
if (theme.visualDensity != basePreset.visualDensity) {
final densityStr = theme.visualDensity == VisualDensity.compact
? 'VisualDensity.compact'
: theme.visualDensity == VisualDensity.comfortable
? 'VisualDensity.comfortable'
: 'VisualDensity.standard';
copyWithArgs.add('  visualDensity: $densityStr,');
}
if (theme.cursorOpacityAnimates != basePreset.cursorOpacityAnimates) {
copyWithArgs.add(
'  cursorOpacityAnimates: ${theme.cursorOpacityAnimates},',
);
}
final colorDiff = _serializeColorDiff(theme.colors, basePreset.colors);
if (colorDiff != null) {
copyWithArgs.add('  colors: $colorDiff,');
}
final radiiDiff = _serializeRadiiDiff(theme.radii, basePreset.radii);
if (radiiDiff != null) {
copyWithArgs.add('  radii: $radiiDiff,');
}
final spacingDiff = _serializeSpacingDiff(
theme.spacing,
basePreset.spacing,
);
if (spacingDiff != null) {
copyWithArgs.add('  spacing: $spacingDiff,');
}
final shadowsDiff = _serializeShadowsDiff(
theme.shadows,
basePreset.shadows,
);
if (shadowsDiff != null) {
copyWithArgs.add('  shadows: $shadowsDiff,');
}
final motionDiff = _serializeMotionDiff(theme.motion, basePreset.motion);
if (motionDiff != null) {
copyWithArgs.add('  motion: $motionDiff,');
}
if (theme.fasterAnimationDuration != basePreset.fasterAnimationDuration) {
copyWithArgs.add(
'  fasterAnimationDuration: ${_serializeDuration(theme.fasterAnimationDuration)},',
);
}
if (theme.fastAnimationDuration != basePreset.fastAnimationDuration) {
copyWithArgs.add(
'  fastAnimationDuration: ${_serializeDuration(theme.fastAnimationDuration)},',
);
}
if (theme.mediumAnimationDuration != basePreset.mediumAnimationDuration) {
copyWithArgs.add(
'  mediumAnimationDuration: ${_serializeDuration(theme.mediumAnimationDuration)},',
);
}
if (theme.slowAnimationDuration != basePreset.slowAnimationDuration) {
copyWithArgs.add(
'  slowAnimationDuration: ${_serializeDuration(theme.slowAnimationDuration)},',
);
}
if (theme.animationCurve != basePreset.animationCurve) {
copyWithArgs.add(
'  animationCurve: ${_serializeCurve(theme.animationCurve)},',
);
}
final backdropDiff = _serializeBackdropDiff(
theme.backdrops,
basePreset.backdrops,
);
if (backdropDiff != null) {
copyWithArgs.add('  backdrops: $backdropDiff,');
}
if ((theme.acrylicTintOpacity - basePreset.acrylicTintOpacity).abs() >
0.005) {
copyWithArgs.add(
'  acrylicTintOpacity: ${theme.acrylicTintOpacity.toStringAsFixed(2)},',
);
}
if ((theme.acrylicLuminosityOpacity - basePreset.acrylicLuminosityOpacity)
.abs() >
0.005) {
copyWithArgs.add(
'  acrylicLuminosityOpacity: ${theme.acrylicLuminosityOpacity.toStringAsFixed(2)},',
);
}
final buttonDiff = _serializeButtonTheme(
theme.buttonTheme,
basePreset.buttonTheme,
);
if (buttonDiff != null) {
copyWithArgs.add('  buttonTheme: $buttonDiff,');
}
final toggleButtonDiff = _serializeToggleButtonTheme(
theme.toggleButtonTheme,
basePreset.toggleButtonTheme,
);
if (toggleButtonDiff != null) {
copyWithArgs.add('  toggleButtonTheme: $toggleButtonDiff,');
}
final checkboxDiff = _serializeCheckboxTheme(
theme.checkboxTheme,
basePreset.checkboxTheme,
);
if (checkboxDiff != null) {
copyWithArgs.add('  checkboxTheme: $checkboxDiff,');
}
final radioDiff = _serializeRadioButtonTheme(
theme.radioButtonTheme,
basePreset.radioButtonTheme,
);
if (radioDiff != null) {
copyWithArgs.add('  radioButtonTheme: $radioDiff,');
}
final toggleSwitchDiff = _serializeToggleSwitchTheme(
theme.toggleSwitchTheme,
basePreset.toggleSwitchTheme,
);
if (toggleSwitchDiff != null) {
copyWithArgs.add('  toggleSwitchTheme: $toggleSwitchDiff,');
}
final sliderDiff = _serializeSliderTheme(
theme.sliderTheme,
basePreset.sliderTheme,
);
if (sliderDiff != null) {
copyWithArgs.add('  sliderTheme: $sliderDiff,');
}
final paneDiff = _serializeNavigationPaneTheme(
theme.navigationPaneTheme,
basePreset.navigationPaneTheme,
);
if (paneDiff != null) {
copyWithArgs.add('  navigationPaneTheme: $paneDiff,');
}
final commandBarDiff = _serializeCommandBarTheme(
theme.commandBarTheme,
basePreset.commandBarTheme,
);
if (commandBarDiff != null) {
copyWithArgs.add('  commandBarTheme: $commandBarDiff,');
}
final dialogDiff = _serializeDialogTheme(
theme.dialogTheme,
basePreset.dialogTheme,
);
if (dialogDiff != null) {
copyWithArgs.add('  dialogTheme: $dialogDiff,');
}
final tooltipDiff = _serializeTooltipTheme(
theme.tooltipTheme,
basePreset.tooltipTheme,
);
if (tooltipDiff != null) {
copyWithArgs.add('  tooltipTheme: $tooltipDiff,');
}
final infoBarDiff = _serializeInfoBarTheme(
theme.infoBarTheme,
basePreset.infoBarTheme,
);
if (infoBarDiff != null) {
copyWithArgs.add('  infoBarTheme: $infoBarDiff,');
}
final dividerDiff = _serializeDividerTheme(
theme.dividerTheme,
basePreset.dividerTheme,
);
if (dividerDiff != null) {
copyWithArgs.add('  dividerTheme: $dividerDiff,');
}
final scrollbarDiff = _serializeScrollbarTheme(
theme.scrollbarTheme,
basePreset.scrollbarTheme,
);
if (scrollbarDiff != null) {
copyWithArgs.add('  scrollbarTheme: $scrollbarDiff,');
}
final focusDiff = _serializeFocusTheme(
theme.focusTheme,
basePreset.focusTheme,
);
if (focusDiff != null) {
copyWithArgs.add('  focusTheme: $focusDiff,');
}
final iconDiff = _serializeIconTheme(
theme.iconTheme,
basePreset.iconTheme,
);
if (iconDiff != null) {
copyWithArgs.add('  iconTheme: $iconDiff,');
}
final typographyDiff = _serializeTypography(
theme.typography,
basePreset.typography,
);
if (typographyDiff != null) {
copyWithArgs.add('  typography: $typographyDiff,');
}
if (copyWithArgs.isNotEmpty) {
buffer
..writeln('.copyWith(')
..writeAll(copyWithArgs.map((final line) => '$line\n'))
..write(')');
}
return '$buffer;';
}
static String? _serializeColorDiff(
final FluentColorTokens current,
final FluentColorTokens base,
) {
final fields = [];
void diff(final String name, final Color a, final Color b) {
if (a != b) {
fields.add('    name: {_formatColor(a)},');
}
}
diff('neutralBackground1', current.neutralBackground1, base.neutralBackground1);
diff('neutralBackground2', current.neutralBackground2, base.neutralBackground2);
diff('neutralBackground3', current.neutralBackground3, base.neutralBackground3);
diff('neutralBackground4', current.neutralBackground4, base.neutralBackground4);
diff('neutralBackground5', current.neutralBackground5, base.neutralBackground5);
diff('neutralBackground6', current.neutralBackground6, base.neutralBackground6);
diff('neutralBackgroundDisabled', current.neutralBackgroundDisabled, base.neutralBackgroundDisabled);
diff('subtleBackground', current.subtleBackground, base.subtleBackground);
diff('subtleBackgroundHover', current.subtleBackgroundHover, base.subtleBackgroundHover);
diff('subtleBackgroundPressed', current.subtleBackgroundPressed, base.subtleBackgroundPressed);
diff('subtleBackgroundSelected', current.subtleBackgroundSelected, base.subtleBackgroundSelected);
diff('neutralForeground1', current.neutralForeground1, base.neutralForeground1);
diff('neutralForeground2', current.neutralForeground2, base.neutralForeground2);
diff('neutralForeground3', current.neutralForeground3, base.neutralForeground3);
diff('neutralForeground4', current.neutralForeground4, base.neutralForeground4);
diff('neutralForegroundDisabled', current.neutralForegroundDisabled, base.neutralForegroundDisabled);
diff('neutralForegroundOnBrand', current.neutralForegroundOnBrand, base.neutralForegroundOnBrand);
diff('neutralStroke1', current.neutralStroke1, base.neutralStroke1);
diff('neutralStroke2', current.neutralStroke2, base.neutralStroke2);
diff('neutralStroke3', current.neutralStroke3, base.neutralStroke3);
diff('neutralStrokeAccessible', current.neutralStrokeAccessible, base.neutralStrokeAccessible);
diff('brandBackground', current.brandBackground, base.brandBackground);
diff('brandBackgroundHover', current.brandBackgroundHover, base.brandBackgroundHover);
diff('brandBackgroundPressed', current.brandBackgroundPressed, base.brandBackgroundPressed);
diff('brandBackgroundSelected', current.brandBackgroundSelected, base.brandBackgroundSelected);
diff('brandForeground1', current.brandForeground1, base.brandForeground1);
diff('brandForeground2', current.brandForeground2, base.brandForeground2);
diff('surfaceCardDefault', current.surfaceCardDefault, base.surfaceCardDefault);
diff('surfaceCardSecondary', current.surfaceCardSecondary, base.surfaceCardSecondary);
diff('surfaceCardTertiary', current.surfaceCardTertiary, base.surfaceCardTertiary);
diff('surfaceLayerDefault', current.surfaceLayerDefault, base.surfaceLayerDefault);
diff('surfaceLayerAlt', current.surfaceLayerAlt, base.surfaceLayerAlt);
diff('controlElevationBorder', current.controlElevationBorder, base.controlElevationBorder);
diff('statusSuccessBackground', current.statusSuccessBackground, base.statusSuccessBackground);
diff('statusSuccessForeground', current.statusSuccessForeground, base.statusSuccessForeground);
diff('statusSuccessBorder', current.statusSuccessBorder, base.statusSuccessBorder);
diff('statusWarningBackground', current.statusWarningBackground, base.statusWarningBackground);
diff('statusWarningForeground', current.statusWarningForeground, base.statusWarningForeground);
diff('statusWarningBorder', current.statusWarningBorder, base.statusWarningBorder);
diff('statusDangerBackground', current.statusDangerBackground, base.statusDangerBackground);
diff('statusDangerForeground', current.statusDangerForeground, base.statusDangerForeground);
diff('statusDangerBorder', current.statusDangerBorder, base.statusDangerBorder);
diff('statusInfoBackground', current.statusInfoBackground, base.statusInfoBackground);
diff('statusInfoForeground', current.statusInfoForeground, base.statusInfoForeground);
diff('statusInfoBorder', current.statusInfoBorder, base.statusInfoBorder);
if (fields.isEmpty) return null;
return 'theme.colors.copyWith(\n${fields.join('\n')}\n  )';
}
static String? _serializeRadiiDiff(
final FluentRadiusTokens current,
final FluentRadiusTokens base,
) {
final fields = [];
void diff(final String name, final double a, final double b) {
if ((a - b).abs() > 0.01) {
fields.add('    name: {a.toStringAsFixed(1)},');
}
}
diff('none', current.none, base.none);
diff('small', current.small, base.small);
diff('medium', current.medium, base.medium);
diff('large', current.large, base.large);
diff('xLarge', current.xLarge, base.xLarge);
diff('xxLarge', current.xxLarge, base.xxLarge);
diff('xxxLarge', current.xxxLarge, base.xxxLarge);
diff('xxxxLarge', current.xxxxLarge, base.xxxxLarge);
diff('xxxxxLarge', current.xxxxxLarge, base.xxxxxLarge);
diff('circular', current.circular, base.circular);
diff('control', current.control, base.control);
diff('overlay', current.overlay, base.overlay);
if (fields.isEmpty) return null;
return 'theme.radii.copyWith(\n${fields.join('\n')}\n  )';
}
static String? _serializeSpacingDiff(
final FluentSpacingTokens current,
final FluentSpacingTokens base,
) {
final fields = [];
void diff(final String name, final double a, final double b) {
if ((a - b).abs() > 0.01) {
fields.add('    name: {a.toStringAsFixed(1)},');
}
}
diff('none', current.none, base.none);
diff('xxs', current.xxs, base.xxs);
diff('xs', current.xs, base.xs);
diff('sNudge', current.sNudge, base.sNudge);
diff('s', current.s, base.s);
diff('mNudge', current.mNudge, base.mNudge);
diff('m', current.m, base.m);
diff('l', current.l, base.l);
diff('xl', current.xl, base.xl);
diff('xxl', current.xxl, base.xxl);
diff('xxxl', current.xxxl, base.xxxl);
if (fields.isEmpty) return null;
return 'theme.spacing.copyWith(\n${fields.join('\n')}\n  )';
}
static String? _serializeShadowsDiff(
final FluentShadowTokens current,
final FluentShadowTokens base,
) {
if (current == base) return null;
String formatShadowList(final List list) {
if (list.isEmpty) return 'const []';
final items = list.map(
(final s) =>
'BoxShadow(color: \({_formatColor(s.color)}, offset: Offset(\){s.offset.dx.toStringAsFixed(1)}, s.offset.dy.toStringAsFixed(1)), blurRadius: {s.blurRadius.toStringAsFixed(1)})',
);
return '[${items.join(', ')}]';
}
final fields = [];
if (current.elevation2 != base.elevation2) {
fields.add('    elevation2: ${formatShadowList(current.elevation2)},');
}
if (current.elevation4 != base.elevation4) {
fields.add('    elevation4: ${formatShadowList(current.elevation4)},');
}
if (current.elevation8 != base.elevation8) {
fields.add('    elevation8: ${formatShadowList(current.elevation8)},');
}
if (current.elevation16 != base.elevation16) {
fields.add('    elevation16: ${formatShadowList(current.elevation16)},');
}
if (current.elevation28 != base.elevation28) {
fields.add('    elevation28: ${formatShadowList(current.elevation28)},');
}
if (current.elevation64 != base.elevation64) {
fields.add('    elevation64: ${formatShadowList(current.elevation64)},');
}
if (fields.isEmpty) return null;
return 'theme.shadows.copyWith(\n${fields.join('\n')}\n  )';
}
static String? _serializeMotionDiff(
final FluentMotionTokens current,
final FluentMotionTokens base,
) {
final fields = [];
if (current.faster != base.faster) {
fields.add('    faster: ${_serializeDuration(current.faster)},');
}
if (current.fast != base.fast) {
fields.add('    fast: ${_serializeDuration(current.fast)},');
}
if (current.normal != base.normal) {
fields.add('    normal: ${_serializeDuration(current.normal)},');
}
if (current.curve != base.curve) {
fields.add('    curve: ${_serializeCurve(current.curve)},');
}
if (fields.isEmpty) return null;
return 'theme.motion.copyWith(\n${fields.join('\n')}\n  )';
}
static String? _serializeBackdropDiff(
final FluentBackdropTokens current,
final FluentBackdropTokens base,
) {
final fields = [];
void diff(final String name, final double a, final double b) {
if ((a - b).abs() > 0.005) {
fields.add('    name: {a.toStringAsFixed(2)},');
}
}
diff('micaBlurSigma', current.micaBlurSigma, base.micaBlurSigma);
diff('micaTintOpacity', current.micaTintOpacity, base.micaTintOpacity);
diff('micaLuminosityOpacity', current.micaLuminosityOpacity, base.micaLuminosityOpacity);
diff('acrylicBlurSigma', current.acrylicBlurSigma, base.acrylicBlurSigma);
diff('acrylicTintOpacity', current.acrylicTintOpacity, base.acrylicTintOpacity);
diff('acrylicLuminosityOpacity', current.acrylicLuminosityOpacity, base.acrylicLuminosityOpacity);
diff('acrylicBaseTintOpacity', current.acrylicBaseTintOpacity, base.acrylicBaseTintOpacity);
diff('acrylicBaseLuminosityOpacity', current.acrylicBaseLuminosityOpacity, base.acrylicBaseLuminosityOpacity);
diff('accentAcrylicTintOpacity', current.accentAcrylicTintOpacity, base.accentAcrylicTintOpacity);
diff('accentAcrylicLuminosityOpacity', current.accentAcrylicLuminosityOpacity, base.accentAcrylicLuminosityOpacity);
diff('thinAcrylicBlurSigma', current.thinAcrylicBlurSigma, base.thinAcrylicBlurSigma);
diff('thinAcrylicTintOpacity', current.thinAcrylicTintOpacity, base.thinAcrylicTintOpacity);
diff('thinAcrylicLuminosityOpacity', current.thinAcrylicLuminosityOpacity, base.thinAcrylicLuminosityOpacity);
diff('noiseOpacity', current.noiseOpacity, base.noiseOpacity);
if (fields.isEmpty) return null;
return 'theme.backdrops.copyWith(\n${fields.join('\n')}\n  )';
}
static String? _serializeButtonTheme(
final ButtonThemeData current,
final ButtonThemeData base,
) {
if (current == base) return null;
final fields = [];
void addStyle(final String name, final ButtonStyle? c, final ButtonStyle? b) {
final serialized = _serializeButtonStyle(c, b);
if (serialized != null) {
fields.add('    name: serialized,');
}
}
addStyle('defaultButtonStyle', current.defaultButtonStyle, base.defaultButtonStyle);
addStyle('filledButtonStyle', current.filledButtonStyle, base.filledButtonStyle);
addStyle('hyperlinkButtonStyle', current.hyperlinkButtonStyle, base.hyperlinkButtonStyle);
addStyle('outlinedButtonStyle', current.outlinedButtonStyle, base.outlinedButtonStyle);
addStyle('iconButtonStyle', current.iconButtonStyle, base.iconButtonStyle);
if (fields.isEmpty) return null;
return 'ButtonThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeToggleButtonTheme(
final ToggleButtonThemeData current,
final ToggleButtonThemeData base,
) {
if (current == base) return null;
final serialized = _serializeButtonStyle(
current.defaultButtonStyle,
base.defaultButtonStyle,
);
if (serialized == null) return null;
return 'ToggleButtonThemeData(\n    defaultButtonStyle: $serialized,\n  )';
}
static String? _serializeCheckboxTheme(
final CheckboxThemeData current,
final CheckboxThemeData base,
) {
if (current == base) return null;
final fields = [];
final checked = current.checkedDecoration?.resolve({});
if (checked != base.checkedDecoration?.resolve({}) && checked != null) {
fields.add('    checkedDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(checked)}),');
}
final unchecked = current.uncheckedDecoration?.resolve({});
if (unchecked != base.uncheckedDecoration?.resolve({}) && unchecked != null) {
fields.add('    uncheckedDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(unchecked)}),');
}
final thirdstate = current.thirdstateDecoration?.resolve({});
if (thirdstate != base.thirdstateDecoration?.resolve({}) && thirdstate != null) {
fields.add('    thirdstateDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(thirdstate)}),');
}
if (current.icon != base.icon && current.icon != null) {
fields.add('    icon: IconData(0x{current.icon!.codePoint.toRadixString(16)}, fontFamily: \'{current.icon!.fontFamily}'),');
}
if (current.margin != base.margin && current.margin != null) {
fields.add('    margin: ${_serializeEdgeInsets(current.margin!)},');
}
if (fields.isEmpty) return null;
return 'CheckboxThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeRadioButtonTheme(
final RadioButtonThemeData current,
final RadioButtonThemeData base,
) {
if (current == base) return null;
final fields = [];
final checked = current.checkedDecoration?.resolve({});
if (checked != base.checkedDecoration?.resolve({}) && checked != null) {
fields.add('    checkedDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(checked)}),');
}
final unchecked = current.uncheckedDecoration?.resolve({});
if (unchecked != base.uncheckedDecoration?.resolve({}) && unchecked != null) {
fields.add('    uncheckedDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(unchecked)}),');
}
final fg = current.foregroundColor?.resolve({});
if (fg != base.foregroundColor?.resolve({}) && fg != null) {
fields.add('    foregroundColor: WidgetStatePropertyAll(${_formatColor(fg)}),');
}
if (fields.isEmpty) return null;
return 'RadioButtonThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeToggleSwitchTheme(
final ToggleSwitchThemeData current,
final ToggleSwitchThemeData base,
) {
if (current == base) return null;
final fields = [];
final cThumb = current.checkedThumbDecoration?.resolve({});
if (cThumb != base.checkedThumbDecoration?.resolve({}) && cThumb != null) {
fields.add('    checkedThumbDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(cThumb)}),');
}
final uThumb = current.uncheckedThumbDecoration?.resolve({});
if (uThumb != base.uncheckedThumbDecoration?.resolve({}) && uThumb != null) {
fields.add('    uncheckedThumbDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(uThumb)}),');
}
final cTrack = current.checkedTrackDecoration?.resolve({});
if (cTrack != base.checkedTrackDecoration?.resolve({}) && cTrack != null) {
fields.add('    checkedTrackDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(cTrack)}),');
}
final uTrack = current.uncheckedTrackDecoration?.resolve({});
if (uTrack != base.uncheckedTrackDecoration?.resolve({}) && uTrack != null) {
fields.add('    uncheckedTrackDecoration: WidgetStatePropertyAll(${_serializeBoxDecoration(uTrack)}),');
}
if (current.margin != base.margin && current.margin != null) {
fields.add('    margin: ${_serializeEdgeInsets(current.margin!)},');
}
if (fields.isEmpty) return null;
return 'ToggleSwitchThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeSliderTheme(
final SliderThemeData current,
final SliderThemeData base,
) {
if (current == base) return null;
final fields = [];
final thumbColor = current.thumbColor?.resolve({});
if (thumbColor != base.thumbColor?.resolve({}) && thumbColor != null) {
fields.add('    thumbColor: WidgetStatePropertyAll(${_formatColor(thumbColor)}),');
}
final thumbRadius = current.thumbRadius?.resolve({});
if (thumbRadius != base.thumbRadius?.resolve({}) && thumbRadius != null) {
fields.add('    thumbRadius: WidgetStatePropertyAll(${thumbRadius.toStringAsFixed(1)}),');
}
final trackHeight = current.trackHeight?.resolve({});
if (trackHeight != base.trackHeight?.resolve({}) && trackHeight != null) {
fields.add('    trackHeight: WidgetStatePropertyAll(${trackHeight.toStringAsFixed(1)}),');
}
final active = current.activeColor?.resolve({});
if (active != base.activeColor?.resolve({}) && active != null) {
fields.add('    activeColor: WidgetStatePropertyAll(${_formatColor(active)}),');
}
final inactive = current.inactiveColor?.resolve({});
if (inactive != base.inactiveColor?.resolve({}) && inactive != null) {
fields.add('    inactiveColor: WidgetStatePropertyAll(${_formatColor(inactive)}),');
}
final dActive = current.disabledActiveColor?.resolve({});
if (dActive != base.disabledActiveColor?.resolve({}) && dActive != null) {
fields.add('    disabledActiveColor: WidgetStatePropertyAll(${_formatColor(dActive)}),');
}
final dInactive = current.disabledInactiveColor?.resolve({});
if (dInactive != base.disabledInactiveColor?.resolve({}) && dInactive != null) {
fields.add('    disabledInactiveColor: WidgetStatePropertyAll(${_formatColor(dInactive)}),');
}
if (current.labelBackgroundColor != base.labelBackgroundColor && current.labelBackgroundColor != null) {
fields.add('    labelBackgroundColor: ${_formatColor(current.labelBackgroundColor!)},');
}
if (fields.isEmpty) return null;
return 'SliderThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeNavigationPaneTheme(
final NavigationPaneThemeData current,
final NavigationPaneThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.backgroundColor != base.backgroundColor && current.backgroundColor != null) {
fields.add('    backgroundColor: ${_formatColor(current.backgroundColor!)},');
}
if (current.overlayBackgroundColor != base.overlayBackgroundColor && current.overlayBackgroundColor != null) {
fields.add('    overlayBackgroundColor: ${_formatColor(current.overlayBackgroundColor!)},');
}
if (current.highlightColor != base.highlightColor && current.highlightColor != null) {
fields.add('    highlightColor: ${_formatColor(current.highlightColor!)},');
}
final tile = current.tileColor?.resolve({});
if (tile != base.tileColor?.resolve({}) && tile != null) {
fields.add('    tileColor: WidgetStatePropertyAll(${_formatColor(tile)}),');
}
final selIcon = current.selectedIconColor?.resolve({});
if (selIcon != base.selectedIconColor?.resolve({}) && selIcon != null) {
fields.add('    selectedIconColor: WidgetStatePropertyAll(${_formatColor(selIcon)}),');
}
final unselIcon = current.unselectedIconColor?.resolve({});
if (unselIcon != base.unselectedIconColor?.resolve({}) && unselIcon != null) {
fields.add('    unselectedIconColor: WidgetStatePropertyAll(${_formatColor(unselIcon)}),');
}
final selText = current.selectedTextStyle?.resolve({});
if (selText != base.selectedTextStyle?.resolve({}) && selText != null) {
fields.add('    selectedTextStyle: WidgetStatePropertyAll(${_serializeTextStyle(selText)}),');
}
final unselText = current.unselectedTextStyle?.resolve({});
if (unselText != base.unselectedTextStyle?.resolve({}) && unselText != null) {
fields.add('    unselectedTextStyle: WidgetStatePropertyAll(${_serializeTextStyle(unselText)}),');
}
if (current.itemHeaderTextStyle != base.itemHeaderTextStyle && current.itemHeaderTextStyle != null) {
fields.add('    itemHeaderTextStyle: ${_serializeTextStyle(current.itemHeaderTextStyle!)},');
}
if (current.labelPadding != base.labelPadding && current.labelPadding != null) {
fields.add('    labelPadding: ${_serializeEdgeInsets(current.labelPadding!)},');
}
if (current.iconPadding != base.iconPadding && current.iconPadding != null) {
fields.add('    iconPadding: ${_serializeEdgeInsets(current.iconPadding!)},');
}
if (current.animationDuration != base.animationDuration && current.animationDuration != null) {
fields.add('    animationDuration: ${_serializeDuration(current.animationDuration!)},');
}
if (current.animationCurve != base.animationCurve && current.animationCurve != null) {
fields.add('    animationCurve: ${_serializeCurve(current.animationCurve!)},');
}
if (fields.isEmpty) return null;
return 'NavigationPaneThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeCommandBarTheme(
final CommandBarThemeData current,
final CommandBarThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.iconSize != base.iconSize && current.iconSize != null) {
fields.add('    iconSize: ${current.iconSize!.toStringAsFixed(1)},');
}
if (current.overflowBehavior != base.overflowBehavior && current.overflowBehavior != null) {
fields.add('    overflowBehavior: ${current.overflowBehavior},');
}
if (current.overflowItemAlignment != base.overflowItemAlignment && current.overflowItemAlignment != null) {
fields.add('    overflowItemAlignment: ${current.overflowItemAlignment},');
}
if (current.primaryItemsAlignment != base.primaryItemsAlignment && current.primaryItemsAlignment != null) {
fields.add('    primaryItemsAlignment: ${current.primaryItemsAlignment},');
}
if (current.crossAxisAlignment != base.crossAxisAlignment && current.crossAxisAlignment != null) {
fields.add('    crossAxisAlignment: ${current.crossAxisAlignment},');
}
if (fields.isEmpty) return null;
return 'CommandBarThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeDialogTheme(
final ContentDialogThemeData current,
final ContentDialogThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.padding != base.padding && current.padding != null) {
fields.add('    padding: ${_serializeEdgeInsets(current.padding!)},');
}
if (current.titlePadding != base.titlePadding && current.titlePadding != null) {
fields.add('    titlePadding: ${_serializeEdgeInsets(current.titlePadding!)},');
}
if (current.bodyPadding != base.bodyPadding && current.bodyPadding != null) {
fields.add('    bodyPadding: ${_serializeEdgeInsets(current.bodyPadding!)},');
}
if (current.decoration != base.decoration && current.decoration != null) {
fields.add('    decoration: ${_serializeBoxDecoration(current.decoration!)},');
}
if (current.barrierColor != base.barrierColor && current.barrierColor != null) {
fields.add('    barrierColor: ${_formatColor(current.barrierColor!)},');
}
if (current.titleStyle != base.titleStyle && current.titleStyle != null) {
fields.add('    titleStyle: ${_serializeTextStyle(current.titleStyle!)},');
}
if (current.bodyStyle != base.bodyStyle && current.bodyStyle != null) {
fields.add('    bodyStyle: ${_serializeTextStyle(current.bodyStyle!)},');
}
if (current.actionsDecoration != base.actionsDecoration && current.actionsDecoration != null) {
fields.add('    actionsDecoration: ${_serializeBoxDecoration(current.actionsDecoration!)},');
}
if (current.actionsPadding != base.actionsPadding && current.actionsPadding != null) {
fields.add('    actionsPadding: ${_serializeEdgeInsets(current.actionsPadding!)},');
}
if (current.actionsSpacing != base.actionsSpacing && current.actionsSpacing != null) {
fields.add('    actionsSpacing: ${current.actionsSpacing!.toStringAsFixed(1)},');
}
if (fields.isEmpty) return null;
return 'ContentDialogThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeTooltipTheme(
final TooltipThemeData current,
final TooltipThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.height != base.height && current.height != null) {
fields.add('    height: ${current.height!.toStringAsFixed(1)},');
}
if (current.padding != base.padding && current.padding != null) {
fields.add('    padding: ${_serializeEdgeInsets(current.padding!)},');
}
if (current.margin != base.margin && current.margin != null) {
fields.add('    margin: ${_serializeEdgeInsets(current.margin!)},');
}
if (current.verticalOffset != base.verticalOffset && current.verticalOffset != null) {
fields.add('    verticalOffset: ${current.verticalOffset!.toStringAsFixed(1)},');
}
if (current.preferBelow != base.preferBelow && current.preferBelow != null) {
fields.add('    preferBelow: ${current.preferBelow},');
}
if (current.decoration != base.decoration && current.decoration != null) {
fields.add('    decoration: ${_serializeBoxDecoration(current.decoration!)},');
}
if (current.textStyle != base.textStyle && current.textStyle != null) {
fields.add('    textStyle: ${_serializeTextStyle(current.textStyle!)},');
}
if (current.waitDuration != base.waitDuration && current.waitDuration != null) {
fields.add('    waitDuration: ${_serializeDuration(current.waitDuration!)},');
}
if (current.showDuration != base.showDuration && current.showDuration != null) {
fields.add('    showDuration: ${_serializeDuration(current.showDuration!)},');
}
if (fields.isEmpty) return null;
return 'TooltipThemeData(\n${fields.join('\n')}\n  )';
}
static String? serializeInfoBarTheme(
final InfoBarThemeData current,
final InfoBarThemeData base,
) {
if (current == base) return null;
final fields = [];
final dec = current.decoration?.call(InfoBarSeverity.info);
if (dec != base.decoration?.call(InfoBarSeverity.info) && dec != null) {
fields.add('    decoration: () => ${serializeBoxDecoration(dec)},');
}
final ic = current.icon?.call(InfoBarSeverity.info);
if (ic != base.icon?.call(InfoBarSeverity.info) && ic != null) {
fields.add('    icon: () => IconData(0x{ic.codePoint.toRadixString(16)}, fontFamily: \'{ic.fontFamily}'),');
}
final icColor = current.iconColor?.call(InfoBarSeverity.info);
if (icColor != base.iconColor?.call(InfoBarSeverity.info) && icColor != null) {
fields.add('    iconColor: (_) => ${_formatColor(icColor)},');
}
if (current.closeIcon != base.closeIcon && current.closeIcon != null) {
fields.add('    closeIcon: IconData(0x{current.closeIcon!.codePoint.toRadixString(16)}, fontFamily: \'{current.closeIcon!.fontFamily}'),');
}
final action = _serializeButtonStyle(current.actionStyle, base.actionStyle);
if (action != null) {
fields.add('    actionStyle: $action,');
}
if (current.padding != base.padding && current.padding != null) {
fields.add('    padding: ${_serializeEdgeInsets(current.padding!)},');
}
if (fields.isEmpty) return null;
return 'InfoBarThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeDividerTheme(
final DividerThemeData current,
final DividerThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.thickness != base.thickness && current.thickness != null) {
fields.add('    thickness: ${current.thickness!.toStringAsFixed(1)},');
}
if (current.decoration != base.decoration && current.decoration != null) {
fields.add('    decoration: ${_serializeBoxDecoration(current.decoration!)},');
}
if (current.verticalMargin != base.verticalMargin && current.verticalMargin != null) {
fields.add('    verticalMargin: ${_serializeEdgeInsets(current.verticalMargin!)},');
}
if (current.horizontalMargin != base.horizontalMargin && current.horizontalMargin != null) {
fields.add('    horizontalMargin: ${_serializeEdgeInsets(current.horizontalMargin!)},');
}
if (fields.isEmpty) return null;
return 'DividerThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeScrollbarTheme(
final ScrollbarThemeData current,
final ScrollbarThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.thickness != base.thickness && current.thickness != null) {
fields.add('    thickness: ${current.thickness!.toStringAsFixed(1)},');
}
if (current.hoveringThickness != base.hoveringThickness && current.hoveringThickness != null) {
fields.add('    hoveringThickness: ${current.hoveringThickness!.toStringAsFixed(1)},');
}
if (current.radius != base.radius && current.radius != null) {
fields.add('    radius: Radius.circular(${current.radius!.x.toStringAsFixed(1)}),');
}
if (current.scrollbarColor != base.scrollbarColor && current.scrollbarColor != null) {
fields.add('    scrollbarColor: ${_formatColor(current.scrollbarColor!)},');
}
if (current.trackColor != base.trackColor && current.trackColor != null) {
fields.add('    trackColor: ${_formatColor(current.trackColor!)},');
}
if (current.hoveringTrackColor != base.hoveringTrackColor && current.hoveringTrackColor != null) {
fields.add('    hoveringTrackColor: ${_formatColor(current.hoveringTrackColor!)},');
}
if (current.padding != base.padding && current.padding != null) {
fields.add('    padding: ${_serializeEdgeInsets(current.padding!)},');
}
if (current.mainAxisMargin != base.mainAxisMargin && current.mainAxisMargin != null) {
fields.add('    mainAxisMargin: ${current.mainAxisMargin!.toStringAsFixed(1)},');
}
if (current.crossAxisMargin != base.crossAxisMargin && current.crossAxisMargin != null) {
fields.add('    crossAxisMargin: ${current.crossAxisMargin!.toStringAsFixed(1)},');
}
if (current.minThumbLength != base.minThumbLength && current.minThumbLength != null) {
fields.add('    minThumbLength: ${current.minThumbLength!.toStringAsFixed(1)},');
}
if (current.expandContractDuration != base.expandContractDuration && current.expandContractDuration != null) {
fields.add('    expandContractDuration: ${_serializeDuration(current.expandContractDuration!)},');
}
if (fields.isEmpty) return null;
return 'ScrollbarThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeFocusTheme(
final FocusThemeData current,
final FocusThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.borderRadius != base.borderRadius && current.borderRadius != null) {
final r = current.borderRadius!.resolve(TextDirection.ltr).topLeft.x;
fields.add('    borderRadius: BorderRadius.circular(${r.toStringAsFixed(1)}),');
}
if (current.primaryBorder != base.primaryBorder && current.primaryBorder != null) {
fields.add('    primaryBorder: BorderSide(color: \({_formatColor(current.primaryBorder!.color)}, width:\){current.primaryBorder!.width.toStringAsFixed(1)}),');
}
if (current.secondaryBorder != base.secondaryBorder && current.secondaryBorder != null) {
fields.add('    secondaryBorder: BorderSide(color: \({_formatColor(current.secondaryBorder!.color)}, width:\){current.secondaryBorder!.width.toStringAsFixed(1)}),');
}
if (current.glowColor != base.glowColor && current.glowColor != null) {
fields.add('    glowColor: ${_formatColor(current.glowColor!)},');
}
if (current.glowFactor != base.glowFactor && current.glowFactor != null) {
fields.add('    glowFactor: ${current.glowFactor!.toStringAsFixed(1)},');
}
if (current.renderOutside != base.renderOutside && current.renderOutside != null) {
fields.add('    renderOutside: ${current.renderOutside},');
}
if (fields.isEmpty) return null;
return 'FocusThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeIconTheme(
final IconThemeData current,
final IconThemeData base,
) {
if (current == base) return null;
final fields = [];
if (current.color != base.color && current.color != null) {
fields.add('    color: ${_formatColor(current.color!)},');
}
if (current.opacity != base.opacity && current.opacity != null) {
fields.add('    opacity: ${current.opacity!.toStringAsFixed(2)},');
}
if (current.size != base.size && current.size != null) {
fields.add('    size: ${current.size!.toStringAsFixed(1)},');
}
if (current.shadows != base.shadows) {
if (current.shadows == null || current.shadows!.isEmpty) {
fields.add('    shadows: const [],');
} else {
final sList = current.shadows!.map(
(final s) => 'Shadow(color: \({_formatColor(s.color)}, offset: Offset(\){s.offset.dx.toStringAsFixed(1)}, s.offset.dy.toStringAsFixed(1)), blurRadius: {s.blurRadius.toStringAsFixed(1)})',
);
fields.add('    shadows: [${sList.join(', ')}],');
}
}
if (fields.isEmpty) return null;
return 'IconThemeData(\n${fields.join('\n')}\n  )';
}
static String? _serializeTypography(
final Typography current,
final Typography base,
) {
if (current == base) return null;
final fields = [];
void addSlot(final String name, final TextStyle? c, final TextStyle? b) {
if (c != b && c != null) {
fields.add('    name: {_serializeTextStyle(c)},');
}
}
addSlot('display', current.display, base.display);
addSlot('titleLarge', current.titleLarge, base.titleLarge);
addSlot('title', current.title, base.title);
addSlot('subtitle', current.subtitle, base.subtitle);
addSlot('bodyLarge', current.bodyLarge, base.bodyLarge);
addSlot('bodyStrong', current.bodyStrong, base.bodyStrong);
addSlot('body', current.body, base.body);
addSlot('caption', current.caption, base.caption);
if (fields.isEmpty) return null;
return 'Typography.raw(\n${fields.join('\n')}\n  )';
}
static String? _serializeButtonStyle(
final ButtonStyle? current,
final ButtonStyle? base,
) {
if (current == null || current == base) return null;
final fields = [];
final bg = current.backgroundColor?.resolve({});
if (bg != base?.backgroundColor?.resolve({}) && bg != null) {
fields.add('backgroundColor: WidgetStatePropertyAll(${_formatColor(bg)})');
}
final fg = current.foregroundColor?.resolve({});
if (fg != base?.foregroundColor?.resolve({}) && fg != null) {
fields.add('foregroundColor: WidgetStatePropertyAll(${_formatColor(fg)})');
}
final shape = current.shape?.resolve({});
if (shape != base?.shape?.resolve({}) && shape is RoundedRectangleBorder) {
final r = shape.borderRadius.resolve(TextDirection.ltr).topLeft.x;
final sideStr = shape.side == BorderSide.none
? 'BorderSide.none'
: 'BorderSide(color: \({_formatColor(shape.side.color)}, width:\){shape.side.width.toStringAsFixed(1)})';
fields.add('shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(r.toStringAsFixed(1)), side: sideStr))');
}
final pad = current.padding?.resolve({});
if (pad != base?.padding?.resolve({}) && pad != null) {
fields.add('padding: WidgetStatePropertyAll(${_serializeEdgeInsets(pad)})');
}
final el = current.elevation?.resolve({});
if (el != base?.elevation?.resolve({}) && el != null) {
fields.add('elevation: WidgetStatePropertyAll(${el.toStringAsFixed(1)})');
}
if (fields.isEmpty) return null;
return 'ButtonStyle(${fields.join(', ')})';
}
static String _serializeBoxDecoration(final Decoration dec) {
if (dec is! BoxDecoration) return 'const BoxDecoration()';
final parts = [];
if (dec.color != null) parts.add('color: ${_formatColor(dec.color!)}');
if (dec.borderRadius is BorderRadius) {
final r = (dec.borderRadius! as BorderRadius).topLeft.x;
parts.add('borderRadius: BorderRadius.circular(${r.toStringAsFixed(1)})');
}
if (dec.border is Border && dec.border!.top != BorderSide.none) {
final top = dec.border!.top;
parts.add('border: Border.all(color: \({_formatColor(top.color)}, width:\){top.width.toStringAsFixed(1)})');
}
return 'BoxDecoration(${parts.join(', ')})';
}
static String _serializeEdgeInsets(final EdgeInsetsGeometry insets) {
final r = insets.resolve(TextDirection.ltr);
if (r.left == r.top && r.top == r.right && r.right == r.bottom) {
return 'EdgeInsets.all(${r.left.toStringAsFixed(1)})';
}
return 'EdgeInsets.fromLTRB(r.left.toStringAsFixed(1), {r.top.toStringAsFixed(1)}, r.right.toStringAsFixed(1), {r.bottom.toStringAsFixed(1)})';
}
static String _serializeTextStyle(final TextStyle style) {
final parts = [];
if (style.fontFamily != null) parts.add('fontFamily: '${style.fontFamily}'');
if (style.fontSize != null) parts.add('fontSize: ${style.fontSize!.toStringAsFixed(1)}');
if (style.fontWeight != null) parts.add('fontWeight: FontWeight.w${style.fontWeight!.value}');
if (style.color != null) parts.add('color: ${_formatColor(style.color!)}');
if (style.letterSpacing != null) parts.add('letterSpacing: ${style.letterSpacing!.toStringAsFixed(2)}');
return 'TextStyle(${parts.join(', ')})';
}
static String _serializeDuration(final Duration d) => 'Duration(milliseconds: ${d.inMilliseconds})';
static String _serializeCurve(final Curve c) {
if (c == Curves.linear) return 'Curves.linear';
if (c == Curves.fastOutSlowIn) return 'Curves.fastOutSlowIn';
if (c == Curves.easeOutCubic) return 'Curves.easeOutCubic';
return 'Curves.easeInOut';
}
static String _formatColor(final Color color) {
final argb = color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase();
return 'Color(0x$argb)';
}
static String _formatAccentColor(final AccentColor accent) {
final namedSwatches = <String, AccentColor>{
'Colors.yellow': Colors.yellow,
'Colors.orange': Colors.orange,
'Colors.red': Colors.red,
'Colors.magenta': Colors.magenta,
'Colors.purple': Colors.purple,
'Colors.blue': Colors.blue,
'Colors.teal': Colors.teal,
'Colors.green': Colors.green,
};
for (final entry in namedSwatches.entries) {
if (entry.value.normal == accent.normal) return entry.key;
}
return "AccentColor.swatch({'normal': ${_formatColor(accent.normal)}})";
}
}
