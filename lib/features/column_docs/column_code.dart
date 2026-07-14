import 'package:flutter/material.dart';
import 'bloc/column_state.dart';

class ColumnCodeGenerator {
  static String generate(ColumnConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Column(');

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
    buffer.writeln('      width: ${state.item1Width.toStringAsFixed(0)},');
    buffer.writeln('      height: 40,');
    buffer.writeln('      color: Colors.amber,');
    buffer.writeln('    ),');

    // Spacing
    if (state.spacing > 0) {
      buffer.writeln('    const SizedBox(height: ${state.spacing.toStringAsFixed(0)}),');
    }

    // Second Item
    buffer.writeln('    Container(');
    buffer.writeln('      width: ${state.item2Width.toStringAsFixed(0)},');
    buffer.writeln('      height: 40,');
    buffer.writeln('      color: Colors.purple,');
    buffer.writeln('    ),');

    // Spacing
    if (state.spacing > 0) {
      buffer.writeln('    const SizedBox(height: ${state.spacing.toStringAsFixed(0)}),');
    }

    // Third Item
    buffer.writeln('    Container(');
    buffer.writeln('      width: ${state.item3Width.toStringAsFixed(0)},');
    buffer.writeln('      height: 40,');
    buffer.writeln('      color: Colors.teal,');
    buffer.writeln('    ),');

    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
