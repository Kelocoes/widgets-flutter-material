import 'bloc/snack_bar_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class SnackBarCodeGenerator {
  static String generate(SnackBarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('ScaffoldMessenger.of(context).showSnackBar(');
    buffer.writeln('  SnackBar(');
    buffer.writeln('    content: Text(\'${state.message.replaceAll("'", "\\'")}\'),');

    if (state.behavior != SnackBarBehavior.fixed) {
      buffer.writeln('    behavior: SnackBarBehavior.floating,');
    }

    if (state.backgroundColor != null) {
      final colorStr = CodeGenUtils.colorToString(state.backgroundColor!);
      buffer.writeln('    backgroundColor: $colorStr,');
    }

    if (state.durationSeconds != 4.0) {
      buffer.writeln('    duration: const Duration(milliseconds: ${(state.durationSeconds * 1000).toInt()}),');
    }

    if (state.showCloseIcon) {
      buffer.writeln('    showCloseIcon: true,');
      if (state.closeIconColor != null) {
        final closeColorStr = CodeGenUtils.colorToString(state.closeIconColor!);
        buffer.writeln('    closeIconColor: $closeColorStr,');
      }
    }

    if (state.actionLabel.isNotEmpty) {
      buffer.writeln('    action: SnackBarAction(');
      buffer.writeln('      label: \'${state.actionLabel.replaceAll("'", "\\'")}\',');
      buffer.writeln('      onPressed: () {');
      buffer.writeln('        // Perform action');
      buffer.writeln('      },');
      buffer.writeln('    ),');
    }

    buffer.writeln('  ),');
    buffer.writeln(');');
    return buffer.toString();
  }
}
