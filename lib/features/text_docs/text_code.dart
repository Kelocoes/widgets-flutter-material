import 'package:flutter/material.dart';
import 'bloc/text_state.dart';

class TextCodeGenerator {
  static String generate(TextConfigState state) {
    final buffer = StringBuffer();
    final escapedText = state.text.replaceAll('\'', '\\\'');
    buffer.writeln('Text(');
    buffer.writeln('  \'$escapedText\',');

    if (state.textAlign != TextAlign.start) {
      buffer.writeln('  textAlign: ${_textAlignToString(state.textAlign)},');
    }
    if (state.overflow != TextOverflow.clip) {
      buffer.writeln('  overflow: ${_overflowToString(state.overflow)},');
    }
    if (state.hasMaxLines) {
      buffer.writeln('  maxLines: ${state.maxLines},');
    }

    final hasCustomSize = state.fontSize != 14;
    final hasCustomWeight = state.fontWeight != FontWeight.w400;
    final hasCustomColor = state.color != Colors.black;
    final hasItalic = state.isItalic;
    final hasLetterSpacing = state.letterSpacing != 0;
    final hasDecoration = state.decoration != TextDecoration.none;

    if (hasCustomSize || hasCustomWeight || hasCustomColor || hasItalic || hasLetterSpacing || hasDecoration) {
      buffer.writeln('  style: TextStyle(');
      if (hasCustomSize) {
        buffer.writeln('    fontSize: ${state.fontSize.toStringAsFixed(0)},');
      }
      if (hasCustomWeight) {
        buffer.writeln('    fontWeight: ${_fontWeightToString(state.fontWeight)},');
      }
      if (hasCustomColor) {
        buffer.writeln('    color: ${_colorToString(state.color)},');
      }
      if (hasItalic) {
        buffer.writeln('    fontStyle: FontStyle.italic,');
      }
      if (hasLetterSpacing) {
        buffer.writeln('    letterSpacing: ${state.letterSpacing.toStringAsFixed(1)},');
      }
      if (hasDecoration) {
        buffer.writeln('    decoration: ${_decorationToString(state.decoration)},');
      }
      buffer.writeln('  ),');
    }

    buffer.write(')');
    return buffer.toString();
  }

  static String _colorToString(Color color) {
    if (color == Colors.blue) return 'Colors.blue';
    if (color == Colors.red) return 'Colors.red';
    if (color == Colors.green) return 'Colors.green';
    if (color == Colors.yellow) return 'Colors.yellow';
    if (color == Colors.orange) return 'Colors.orange';
    if (color == Colors.purple) return 'Colors.purple';
    if (color == Colors.pink) return 'Colors.pink';
    if (color == Colors.teal) return 'Colors.teal';
    if (color == Colors.white) return 'Colors.white';
    if (color == Colors.black) return 'Colors.black';
    if (color == Colors.transparent) return 'Colors.transparent';
    return 'Color(0xFF${color.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
  }

  static String _textAlignToString(TextAlign align) {
    switch (align) {
      case TextAlign.left: return 'TextAlign.left';
      case TextAlign.right: return 'TextAlign.right';
      case TextAlign.center: return 'TextAlign.center';
      case TextAlign.justify: return 'TextAlign.justify';
      case TextAlign.start: return 'TextAlign.start';
      case TextAlign.end: return 'TextAlign.end';
    }
  }

  static String _overflowToString(TextOverflow overflow) {
    switch (overflow) {
      case TextOverflow.clip: return 'TextOverflow.clip';
      case TextOverflow.fade: return 'TextOverflow.fade';
      case TextOverflow.ellipsis: return 'TextOverflow.ellipsis';
      case TextOverflow.visible: return 'TextOverflow.visible';
    }
  }

  static String _decorationToString(TextDecoration dec) {
    if (dec == TextDecoration.none) return 'TextDecoration.none';
    if (dec == TextDecoration.underline) return 'TextDecoration.underline';
    if (dec == TextDecoration.lineThrough) return 'TextDecoration.lineThrough';
    if (dec == TextDecoration.overline) return 'TextDecoration.overline';
    return 'TextDecoration.none';
  }

  static String _fontWeightToString(FontWeight weight) {
    if (weight == FontWeight.w100) return 'FontWeight.w100';
    if (weight == FontWeight.w400) return 'FontWeight.w400';
    if (weight == FontWeight.w500) return 'FontWeight.w500';
    if (weight == FontWeight.w700) return 'FontWeight.w700';
    if (weight == FontWeight.w900) return 'FontWeight.w900';
    return 'FontWeight.normal';
  }
}
