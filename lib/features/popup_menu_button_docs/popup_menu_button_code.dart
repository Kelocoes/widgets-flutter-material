import 'bloc/popup_menu_button_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class PopupMenuButtonCodeGenerator {
  static String generate(PopupMenuButtonConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('PopupMenuButton<String>(');
    if (!state.enabled) {
      buffer.writeln('  enabled: false,');
    }
    if (state.tooltip.isNotEmpty) {
      buffer.writeln("  tooltip: '${state.tooltip}',");
    }
    if (state.elevation != null) {
      buffer.writeln('  elevation: ${state.elevation?.toStringAsFixed(1)},');
    }
    if (state.position != PopupMenuPosition.over) {
      buffer.writeln('  position: ${state.position},');
    }
    if (state.color != null) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color!)},');
    }
    if (state.iconType != 'default') {
      if (state.iconType == 'settings') {
        buffer.writeln('  icon: const Icon(Icons.settings),');
      } else if (state.iconType == 'info') {
        buffer.writeln('  icon: const Icon(Icons.info),');
      }
    }
    buffer.writeln('  onSelected: (String value) {');
    buffer.writeln('    // Handle selection');
    buffer.writeln('  },');
    buffer.writeln('  itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[');
    buffer.writeln("    const PopupMenuItem<String>(");
    buffer.writeln("      value: 'Option 1',");
    buffer.writeln("      child: Text('Option 1'),");
    buffer.writeln("    ),");
    buffer.writeln("    const PopupMenuItem<String>(");
    buffer.writeln("      value: 'Option 2',");
    buffer.writeln("      child: Text('Option 2'),");
    buffer.writeln("    ),");
    buffer.writeln("    const PopupMenuItem<String>(");
    buffer.writeln("      value: 'Option 3',");
    buffer.writeln("      child: Text('Option 3'),");
    buffer.writeln("    ),");
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}