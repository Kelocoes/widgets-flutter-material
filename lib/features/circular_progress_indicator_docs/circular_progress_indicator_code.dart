import 'package:flutter/material.dart';
import 'bloc/circular_progress_indicator_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class CircularProgressIndicatorCodeGenerator {
  static String generate(CircularProgressIndicatorConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('CircularProgressIndicator(');

    if (!state.isIndeterminate) {
      buffer.writeln('  value: ${state.value.toStringAsFixed(2)},');
    }
    if (state.strokeWidth != 4.0) {
      buffer.writeln('  strokeWidth: ${state.strokeWidth.toStringAsFixed(1)},');
    }
    if (state.strokeAlign != 0.0) {
      buffer.writeln('  strokeAlign: ${state.strokeAlign.toStringAsFixed(1)},');
    }
    if (state.strokeCap != StrokeCap.butt) {
      buffer.writeln('  strokeCap: StrokeCap.${state.strokeCap.name},');
    }
    if (state.valueColor != null) {
      buffer.writeln('  valueColor: AlwaysStoppedAnimation<Color>(${CodeGenUtils.colorToString(state.valueColor!)}),');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
