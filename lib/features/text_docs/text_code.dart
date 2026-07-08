import 'package:flutter/material.dart';
import 'bloc/text_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class TextCodeGenerator {
  static String generate(TextConfigState state) {
    final buffer = StringBuffer();
    final escapedText = state.text.replaceAll('\'', '\\\'');
    buffer.writeln('Text(');
    buffer.writeln('  \'$escapedText\',');

    if (state.textAlign != TextAlign.start) {
      buffer.writeln('  textAlign: ${CodeGenUtils.textAlignToString(state.textAlign)},');
    }
    if (state.overflow != TextOverflow.clip) {
      buffer.writeln('  overflow: ${CodeGenUtils.textOverflowToString(state.overflow)},');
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
        buffer.writeln('    fontWeight: ${CodeGenUtils.fontWeightToString(state.fontWeight)},');
      }
      if (hasCustomColor) {
        buffer.writeln('    color: ${CodeGenUtils.colorToString(state.color)},');
      }
      if (hasItalic) {
        buffer.writeln('    fontStyle: FontStyle.italic,');
      }
      if (hasLetterSpacing) {
        buffer.writeln('    letterSpacing: ${state.letterSpacing.toStringAsFixed(1)},');
      }
      if (hasDecoration) {
        buffer.writeln('    decoration: ${CodeGenUtils.textDecorationToString(state.decoration)},');
      }
      buffer.writeln('  ),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
