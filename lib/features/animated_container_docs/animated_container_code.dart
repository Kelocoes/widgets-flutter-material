import 'bloc/animated_container_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class AnimatedContainerCodeGenerator {
  static String generate(AnimatedContainerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('AnimatedContainer(');
    buffer.writeln('  duration: const Duration(milliseconds: ${state.durationMs}),');
    if (state.curveName != 'linear') {
      buffer.writeln('  curve: Curves.${state.curveName},');
    }
    if (state.width != 150.0) {
      buffer.writeln('  width: ${state.width},');
    }
    if (state.height != 150.0) {
      buffer.writeln('  height: ${state.height},');
    }
    if (state.alignment != Alignment.center) {
      buffer.writeln('  alignment: ${CodeGenUtils.alignmentToString(state.alignment)},');
    }
    if (state.padding > 0) {
      buffer.writeln('  padding: const EdgeInsets.all(${state.padding}),');
    }
    
    // Decoration
    buffer.writeln('  decoration: BoxDecoration(');
    buffer.writeln('    color: ${CodeGenUtils.colorToString(state.color)},');
    if (state.borderRadius != 8.0) {
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius}),');
    }
    if (state.borderWidth > 0) {
      buffer.writeln('    border: Border.all(');
      buffer.writeln('      color: ${CodeGenUtils.colorToString(state.borderColor)},');
      buffer.writeln('      width: ${state.borderWidth},');
      buffer.writeln('    ),');
    }
    buffer.writeln('  ),');
    
    buffer.writeln('  child: const FlutterLogo(size: 60),');
    buffer.write(')');
    return buffer.toString();
  }
}
