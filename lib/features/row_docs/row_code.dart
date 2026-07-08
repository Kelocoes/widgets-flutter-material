import 'package:flutter/material.dart';
import 'bloc/row_state.dart';

class RowCodeGenerator {
  static String generate(RowConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Row(');

    if (state.mainAxisAlignment != MainAxisAlignment.start) {
      buffer.writeln('  mainAxisAlignment: ${state.mainAxisAlignment},');
    }
    if (state.crossAxisAlignment != CrossAxisAlignment.center) {
      buffer.writeln('  crossAxisAlignment: ${state.crossAxisAlignment},');
    }
    if (state.mainAxisSize != MainAxisSize.max) {
      buffer.writeln('  mainAxisSize: ${state.mainAxisSize},');
    }

    buffer.writeln('  children: [');
    
    // First Item
    buffer.writeln('    Container(');
    buffer.writeln('      width: 50,');
    buffer.writeln('      height: ${state.item1Height.toStringAsFixed(0)},');
    buffer.writeln('      color: Colors.amber,');
    buffer.writeln('    ),');

    // Spacing
    if (state.spacing > 0) {
      buffer.writeln('    const SizedBox(width: ${state.spacing.toStringAsFixed(0)}),');
    }

    // Second Item
    buffer.writeln('    Container(');
    buffer.writeln('      width: 50,');
    buffer.writeln('      height: ${state.item2Height.toStringAsFixed(0)},');
    buffer.writeln('      color: Colors.purple,');
    buffer.writeln('    ),');

    // Spacing
    if (state.spacing > 0) {
      buffer.writeln('    const SizedBox(width: ${state.spacing.toStringAsFixed(0)}),');
    }

    // Third Item
    buffer.writeln('    Container(');
    buffer.writeln('      width: 50,');
    buffer.writeln('      height: ${state.item3Height.toStringAsFixed(0)},');
    buffer.writeln('      color: Colors.teal,');
    buffer.writeln('    ),');

    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
