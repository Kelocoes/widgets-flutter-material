import 'bloc/box_decoration_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class BoxDecorationCodeGenerator {
  static String generate(BoxDecorationConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('BoxDecoration(');
    buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color)},');
    if (state.shape != BoxShape.rectangle) {
      buffer.writeln('  shape: ${state.shape},');
    }
    if (state.shape == BoxShape.rectangle && state.borderRadius != 0.0) {
      buffer.writeln('  borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(1)}),');
    }
    if (state.borderWidth > 0.0) {
      buffer.writeln('  border: Border.all(');
      buffer.writeln('    color: ${CodeGenUtils.colorToString(state.borderColor)},');
      buffer.writeln('    width: ${state.borderWidth.toStringAsFixed(1)},');
      if (state.borderStyle != BorderStyle.solid) {
        buffer.writeln('    style: ${state.borderStyle},');
      }
      buffer.writeln('  ),');
    }
    if (state.boxShadowEnabled) {
      buffer.writeln('  boxShadow: const [');
      buffer.writeln('    BoxShadow(');
      buffer.writeln('      color: ${CodeGenUtils.colorToString(state.boxShadowColor)},');
      buffer.writeln('      blurRadius: ${state.boxShadowBlurRadius.toStringAsFixed(1)},');
      buffer.writeln('      spreadRadius: ${state.boxShadowSpreadRadius.toStringAsFixed(1)},');
      buffer.writeln('      offset: Offset(${state.boxShadowOffsetX.toStringAsFixed(1)}, ${state.boxShadowOffsetY.toStringAsFixed(1)}),');
      buffer.writeln('    ),');
      buffer.writeln('  ],');
    }
    buffer.write(')');
    return buffer.toString();
  }
}
