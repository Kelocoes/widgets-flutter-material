import 'bloc/refresh_indicator_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class RefreshIndicatorCodeGenerator {
  static String generate(RefreshIndicatorConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('RefreshIndicator(');

    if (state.color != null) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color!)},');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }
    if (state.strokeWidth != 2.0) {
      buffer.writeln('  strokeWidth: ${state.strokeWidth.toStringAsFixed(1)},');
    }
    if (state.displacement != 40.0) {
      buffer.writeln('  displacement: ${state.displacement.toStringAsFixed(1)},');
    }
    if (state.edgeOffset != 0.0) {
      buffer.writeln('  edgeOffset: ${state.edgeOffset.toStringAsFixed(1)},');
    }
    if (state.triggerMode != RefreshIndicatorTriggerMode.onEdge) {
      buffer.writeln('  triggerMode: ${state.triggerMode.toString()},');
    }

    buffer.writeln('  onRefresh: () async {');
    buffer.writeln('    // Perform refresh logic here');
    buffer.writeln('    await Future<void>.delayed(const Duration(seconds: 1));');
    buffer.writeln('  },');
    buffer.writeln('  child: ListView.builder(');
    buffer.writeln('    itemCount: 10,');
    buffer.writeln('    itemBuilder: (context, index) {');
    buffer.writeln('      return ListTile(');
    buffer.writeln('        title: Text(\'List Item \${index + 1}\'),');
    buffer.writeln('      );');
    buffer.writeln('    },');
    buffer.writeln('  ),');
    buffer.writeln(')');
    return buffer.toString();
  }
}
