import 'package:flutter/material.dart';
import 'bloc/expanded_state.dart';

class ExpandedCodeGenerator {
  static String generate(ExpandedConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Row(');
    buffer.writeln('  children: [');
    buffer.writeln('    Container(width: 60, height: 60, color: Colors.grey),');
    if (state.isFlexible) {
      buffer.writeln('    Flexible(');
      if (state.flex != 1) {
        buffer.writeln('      flex: ${state.flex},');
      }
      if (state.fit != FlexFit.loose) {
        buffer.writeln('      fit: FlexFit.tight,');
      }
      buffer.writeln('      child: Container(width: ${state.childIntrinsicWidth.toStringAsFixed(1)}, height: 60, color: Colors.amber),');
      buffer.writeln('    ),');
    } else {
      buffer.writeln('    Expanded(');
      if (state.flex != 1) {
        buffer.writeln('      flex: ${state.flex},');
      }
      buffer.writeln('      child: Container(width: ${state.childIntrinsicWidth.toStringAsFixed(1)}, height: 60, color: Colors.amber),');
      buffer.writeln('    ),');
    }
    buffer.writeln('    Expanded(');
    buffer.writeln('      flex: ${state.child3Flex},');
    buffer.writeln('      child: Container(height: 60, color: Colors.teal),');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
