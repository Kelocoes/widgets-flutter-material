import 'package:flutter/material.dart';
import 'bloc/container_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class ContainerCodeGenerator {
  static String generate(ContainerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Container(');

    if (state.width != 200) {
      buffer.writeln('  width: ${state.width.toStringAsFixed(0)},');
    }
    if (state.height != 200) {
      buffer.writeln('  height: ${state.height.toStringAsFixed(0)},');
    }
    
    // Margin
    if (state.marginAll != 0) {
      buffer.writeln('  margin: const EdgeInsets.all(${state.marginAll.toStringAsFixed(0)}),');
    }

    // Padding
    if (state.paddingAll != 0) {
      buffer.writeln('  padding: const EdgeInsets.all(${state.paddingAll.toStringAsFixed(0)}),');
    }

    // Alignment
    if (state.alignment != Alignment.center) {
      buffer.writeln('  alignment: ${CodeGenUtils.alignmentToString(state.alignment)},');
    }

    // Decoration (Color and Border Radius)
    if (state.borderRadius > 0) {
      buffer.writeln('  decoration: BoxDecoration(');
      buffer.writeln('    color: ${CodeGenUtils.colorToString(state.color)},');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('  ),');
    } else if (state.color != Colors.blue) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color)},');
    }

    // Child
    if (state.showChild) {
      buffer.writeln('  child: const Center(');
      buffer.writeln('    child: Text(\'Content\'),');
      buffer.writeln('  ),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
