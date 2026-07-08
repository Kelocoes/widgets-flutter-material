import 'package:flutter/material.dart';
import 'bloc/switch_state.dart';

class SwitchCodeGenerator {
  static String generate(SwitchConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Switch.adaptive(');
    buffer.writeln('  value: ${state.value},');
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (bool newValue) {');
      buffer.writeln('    // Handle state update');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
    }

    if (state.activeColor != null) {
      buffer.writeln('  activeThumbColor: ${_colorToString(state.activeColor!)},');
    }
    if (state.activeTrackColor != null) {
      buffer.writeln('  activeTrackColor: ${_colorToString(state.activeTrackColor!)},');
    }
    if (state.inactiveThumbColor != null) {
      buffer.writeln('  inactiveThumbColor: ${_colorToString(state.inactiveThumbColor!)},');
    }
    if (state.inactiveTrackColor != null) {
      buffer.writeln('  inactiveTrackColor: ${_colorToString(state.inactiveTrackColor!)},');
    }

    buffer.write(')');
    return buffer.toString();
  }

  static String _colorToString(Color color) {
    if (color == Colors.blue) return 'Colors.blue';
    if (color == Colors.red) return 'Colors.red';
    if (color == Colors.green) return 'Colors.green';
    if (color == Colors.yellow) return 'Colors.yellow';
    if (color == Colors.orange) return 'Colors.orange';
    if (color == Colors.purple) return 'Colors.purple';
    if (color == Colors.pink) return 'Colors.pink';
    if (color == Colors.teal) return 'Colors.teal';
    if (color == Colors.white) return 'Colors.white';
    if (color == Colors.black) return 'Colors.black';
    if (color == Colors.transparent) return 'Colors.transparent';
    return 'Color(0x${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()})';
  }
}
