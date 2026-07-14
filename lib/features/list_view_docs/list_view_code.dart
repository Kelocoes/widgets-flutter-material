import 'bloc/list_view_state.dart';
import 'package:flutter/material.dart';

class ListViewCodeGenerator {
  static String generate(ListViewConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('ListView.builder(');
    if (state.scrollDirection != Axis.vertical) {
      buffer.writeln('  scrollDirection: Axis.horizontal,');
    }
    if (state.reverse) {
      buffer.writeln('  reverse: true,');
    }
    if (state.shrinkWrap) {
      buffer.writeln('  shrinkWrap: true,');
    }
    if (state.physicsType != 'AlwaysScrollableScrollPhysics') {
      buffer.writeln('  physics: const ${state.physicsType}(),');
    }
    if (state.paddingValue > 0) {
      buffer.writeln('  padding: const EdgeInsets.all(${state.paddingValue.toStringAsFixed(1)}),');
    }
    buffer.writeln('  itemCount: ${state.itemCount},');
    buffer.writeln('  itemBuilder: (BuildContext context, int index) {');
    buffer.writeln('    return Card(');
    buffer.writeln('      child: ListTile(');
    buffer.writeln('        title: Text(\'Item \$index\'),');
    buffer.writeln('      ),');
    buffer.writeln('    );');
    buffer.writeln('  },');
    buffer.write(')');
    return buffer.toString();
  }
}
