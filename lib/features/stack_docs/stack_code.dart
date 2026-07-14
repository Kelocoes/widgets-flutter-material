import 'package:flutter/material.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'bloc/stack_state.dart';

class StackCodeGenerator {
  static String generate(StackConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Stack(');

    if (state.alignment != Alignment.topLeft) {
      buffer.writeln('  alignment: ${CodeGenUtils.alignmentToString(state.alignment)},');
    }
    if (state.fit != StackFit.loose) {
      buffer.writeln('  fit: ${state.fit},');
    }
    if (state.clipBehavior != Clip.hardEdge) {
      buffer.writeln('  clipBehavior: ${state.clipBehavior},');
    }

    buffer.writeln('  children: [');
    buffer.writeln('    // Non-positioned child');
    buffer.writeln('    Container(');
    buffer.writeln('      width: 140,');
    buffer.writeln('      height: 140,');
    buffer.writeln('      color: Colors.blue,');
    buffer.writeln('    ),');
    buffer.writeln('    // Positioned child');
    buffer.writeln('    Positioned(');
    buffer.writeln('      top: ${state.positionedTop.toStringAsFixed(0)},');
    buffer.writeln('      left: ${state.positionedLeft.toStringAsFixed(0)},');
    buffer.writeln('      width: ${state.positionedWidth.toStringAsFixed(0)},');
    buffer.writeln('      height: ${state.positionedHeight.toStringAsFixed(0)},');
    buffer.writeln('      child: Container(');
    buffer.writeln('        color: Colors.amber,');
    buffer.writeln('      ),');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
