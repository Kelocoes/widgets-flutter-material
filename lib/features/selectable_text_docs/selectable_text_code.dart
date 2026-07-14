import 'bloc/selectable_text_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class SelectableTextCodeGenerator {
  static String generate(SelectableTextConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('SelectableText(');
    buffer.writeln('  \'${state.text}\',');
    if (state.showCursor) {
      buffer.writeln('  showCursor: true,');
      if (state.cursorWidth != 2.0) {
        buffer.writeln('  cursorWidth: ${state.cursorWidth},');
      }
      if (state.cursorHeight != null) {
        buffer.writeln('  cursorHeight: ${state.cursorHeight},');
      }
      if (state.cursorColor != null) {
        buffer.writeln('  cursorColor: ${CodeGenUtils.colorToString(state.cursorColor!)},');
      }
    }
    if (state.textAlign != TextAlign.start) {
      buffer.writeln('  textAlign: ${state.textAlign},');
    }
    
    // TextStyle
    final styleParts = <String>[];
    if (state.fontSize != 16.0) {
      styleParts.add('fontSize: ${state.fontSize}');
    }
    if (state.fontWeight != FontWeight.normal) {
      styleParts.add('fontWeight: ${CodeGenUtils.fontWeightToString(state.fontWeight)}');
    }
    if (state.fontStyle != FontStyle.normal) {
      styleParts.add('fontStyle: ${state.fontStyle}');
    }
    if (state.textColor != null) {
      styleParts.add('color: ${CodeGenUtils.colorToString(state.textColor!)}');
    }
    
    if (styleParts.isNotEmpty) {
      buffer.writeln('  style: TextStyle(');
      for (final part in styleParts) {
        buffer.writeln('    $part,');
      }
      buffer.writeln('  ),');
    }
    
    buffer.write(')');
    return buffer.toString();
  }
}
