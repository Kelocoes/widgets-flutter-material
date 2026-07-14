import 'package:flutter/material.dart';
import 'bloc/grid_view_state.dart';

class GridViewCodeGenerator {
  static String generate(GridViewConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('GridView.count(');
    buffer.writeln('  crossAxisCount: ${state.crossAxisCount},');
    
    if (state.mainAxisSpacing != 8.0) {
      buffer.writeln('  mainAxisSpacing: ${state.mainAxisSpacing},');
    }
    if (state.crossAxisSpacing != 8.0) {
      buffer.writeln('  crossAxisSpacing: ${state.crossAxisSpacing},');
    }
    if (state.childAspectRatio != 1.0) {
      buffer.writeln('  childAspectRatio: ${state.childAspectRatio},');
    }
    if (state.scrollDirection != Axis.vertical) {
      buffer.writeln('  scrollDirection: Axis.horizontal,');
    }
    if (state.reverse) {
      buffer.writeln('  reverse: true,');
    }
    
    buffer.writeln('  padding: const EdgeInsets.all(16),');
    buffer.writeln('  children: List.generate(');
    buffer.writeln('    12,');
    buffer.writeln('    (index) => Card(');
    buffer.writeln('      child: Center(');
    buffer.writeln('        child: Text(\'Item \${index + 1}\'),');
    buffer.writeln('      ),');
    buffer.writeln('    ),');
    buffer.writeln('  ),');
    buffer.writeln(');');
    return buffer.toString();
  }
}
