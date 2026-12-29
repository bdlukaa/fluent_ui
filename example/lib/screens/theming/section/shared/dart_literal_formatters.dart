import 'package:fluent_ui/fluent_ui.dart';

/// Shared static Dart code literal formatters used by every modular token
/// and component theme editor's serialize(...) method.
class DartLiteralFormatters {
  const DartLiteralFormatters._();
  static String formatColor(final Color color) {
    final argb = color
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .toUpperCase();
    return 'Color(0x$argb)';
  }

  static String formatAccentColor(final AccentColor accent) {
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
      if (entry.value == accent) return entry.key;
    }
    final entries = [
      for (final key in const [
        'darkest',
        'darker',
        'dark',
        'normal',
        'light',
        'lighter',
        'lightest',
      ])
        if (accent.swatch[key] != null)
          "'key': {formatColor(accent.swatch[key]!)}",
    ];
    return 'AccentColor.swatch({${entries.join(', ')}})';
  }

  static String formatEdgeInsets(final EdgeInsetsGeometry insets) {
    final r = insets.resolve(TextDirection.ltr);
    if (r.left == r.top && r.top == r.right && r.right == r.bottom) {
      return 'EdgeInsets.all(${r.left.toStringAsFixed(1)})';
    }
    return 'EdgeInsets.fromLTRB(r.left.toStringAsFixed(1), {r.top.toStringAsFixed(1)}, r.right.toStringAsFixed(1), {r.bottom.toStringAsFixed(1)})';
  }

  static String formatBoxDecoration(final Decoration dec) {
    if (dec is ShapeDecoration) {
      final parts = <String>[];
      if (dec.color != null) parts.add('color: ${formatColor(dec.color!)}');
      final shape = dec.shape;
      if (shape is RoundedRectangleBorder) {
        final r = shape.borderRadius.resolve(TextDirection.ltr).topLeft.x;
        final sideStr = shape.side == BorderSide.none
            ? 'BorderSide.none'
            : 'BorderSide(color: ${formatColor(shape.side.color)}, width: ${shape.side.width.toStringAsFixed(1)})';
        parts.add(
          'shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(${r.toStringAsFixed(1)}), side: $sideStr)',
        );
      }
      return 'ShapeDecoration(${parts.join(', ')})';
    }

    if (dec is! BoxDecoration) return 'const BoxDecoration()';
    final parts = <String>[];
    if (dec.color != null) parts.add('color: ${formatColor(dec.color!)}');
    if (dec.borderRadius is BorderRadius) {
      final r = (dec.borderRadius! as BorderRadius).topLeft.x;
      parts.add('borderRadius: BorderRadius.circular(${r.toStringAsFixed(1)})');
    }
    if (dec.border is Border && dec.border!.top != BorderSide.none) {
      final top = dec.border!.top;
      parts.add(
        'border: Border.all(color: ${formatColor(top.color)}, width: ${top.width.toStringAsFixed(1)})',
      );
    }

    return 'BoxDecoration(${parts.join(', ')})';
  }

  static String formatTextStyle(final TextStyle style) {
    final parts = [];
    if (style.fontFamily != null) {
      parts.add("fontFamily: '${style.fontFamily}'");
    }
    if (style.fontSize != null) {
      parts.add('fontSize: ${style.fontSize!.toStringAsFixed(1)}');
    }
    if (style.height != null) {
      parts.add('height: ${style.height!.toStringAsFixed(2)}');
    }
    if (style.fontWeight != null) {
      parts.add('fontWeight: FontWeight.w${style.fontWeight!.value}');
    }
    if (style.color != null) {
      parts.add('color: ${formatColor(style.color!)}');
    }
    if (style.letterSpacing != null) {
      parts.add('letterSpacing: ${style.letterSpacing!.toStringAsFixed(2)}');
    }
    return 'TextStyle(${parts.join(', ')})';
  }

  static String? formatButtonStyle(
    final ButtonStyle? current,
    final ButtonStyle? base,
  ) {
    if (current == null || current == base) return null;
    final fields = [];
    final ts = current.textStyle?.resolve({});
    if (ts != base?.textStyle?.resolve({}) && ts != null) {
      fields.add('textStyle: WidgetStatePropertyAll(${formatTextStyle(ts)})');
    }
    final bg = current.backgroundColor?.resolve({});
    if (bg != base?.backgroundColor?.resolve({}) && bg != null) {
      fields.add('backgroundColor: WidgetStatePropertyAll(${formatColor(bg)})');
    }
    final fg = current.foregroundColor?.resolve({});
    if (fg != base?.foregroundColor?.resolve({}) && fg != null) {
      fields.add('foregroundColor: WidgetStatePropertyAll(${formatColor(fg)})');
    }
    final sc = current.shadowColor?.resolve({});
    if (sc != base?.shadowColor?.resolve({}) && sc != null) {
      fields.add('shadowColor: WidgetStatePropertyAll(${formatColor(sc)})');
    }
    final el = current.elevation?.resolve({});
    if (el != base?.elevation?.resolve({}) && el != null) {
      fields.add('elevation: WidgetStatePropertyAll(${el.toStringAsFixed(1)})');
    }
    final pad = current.padding?.resolve({});
    if (pad != base?.padding?.resolve({}) && pad != null) {
      fields.add('padding: WidgetStatePropertyAll(${formatEdgeInsets(pad)})');
    }
    final shape = current.shape?.resolve({});
    if (shape != base?.shape?.resolve({}) && shape is RoundedRectangleBorder) {
      final r = shape.borderRadius.resolve(TextDirection.ltr).topLeft.x;
      final sideStr = shape.side == BorderSide.none
          ? 'BorderSide.none'
          : 'BorderSide(color: ${formatColor(shape.side.color)}, width: ${shape.side.width.toStringAsFixed(1)})';
      fields.add(
        'shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(${r.toStringAsFixed(1)}), side: $sideStr))',
      );
    }
    final iconSize = current.iconSize?.resolve({});
    if (iconSize != base?.iconSize?.resolve({}) && iconSize != null) {
      fields.add(
        'iconSize: WidgetStatePropertyAll(${iconSize.toStringAsFixed(1)})',
      );
    }
    if (fields.isEmpty) return null;
    return 'ButtonStyle(${fields.join(', ')})';
  }

  static String formatDuration(final Duration d) =>
      'Duration(milliseconds: ${d.inMilliseconds})';
  static String formatCurve(final Curve c) {
    if (c == Curves.linear) return 'Curves.linear';
    if (c == Curves.fastOutSlowIn) return 'Curves.fastOutSlowIn';
    if (c == Curves.easeOutCubic) return 'Curves.easeOutCubic';
    if (c == Curves.easeInOut) return 'Curves.easeInOut';
    if (c is Cubic) {
      return 'Cubic(c.a.toStringAsFixed(2), {c.b.toStringAsFixed(2)}, c.c.toStringAsFixed(2), {c.d.toStringAsFixed(2)})';
    }
    return 'Curves.easeInOut';
  }

  static String formatIconData(final IconData icon) {
    final hex = icon.codePoint.toRadixString(16);
    final family =
        icon.fontFamily != null ? ", fontFamily: '${icon.fontFamily}'" : '';
    final pkg =
        icon.fontPackage != null ? ", fontPackage: '${icon.fontPackage}'" : '';
    return 'IconData(0x$hex$family$pkg)';
  }
}
