import 'package:flutter/material.dart';
import 'bloc/slider_state.dart';

class SliderCodeGenerator {
  static String generate(SliderConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Slider(');
    buffer.writeln('  value: ${state.value.toStringAsFixed(1)},');
    
    if (state.min != 0.0) {
      buffer.writeln('  min: ${state.min.toStringAsFixed(1)},');
    }
    if (state.max != 100.0) {
      buffer.writeln('  max: ${state.max.toStringAsFixed(1)},');
    }
    if (state.divisions != null) {
      buffer.writeln('  divisions: ${state.divisions},');
    }
    if (state.activeColor != null) {
      buffer.writeln('  activeColor: ${_colorToString(state.activeColor!)},');
    }
    if (state.inactiveColor != null) {
      buffer.writeln('  inactiveColor: ${_colorToString(state.inactiveColor!)},');
    }
    if (state.label != null) {
      final resolvedLabel = state.label!.replaceAll('{value}', state.value.toStringAsFixed(state.divisions != null ? 0 : 1));
      buffer.writeln('  label: \'$resolvedLabel\',');
    }
    
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (double newValue) {');
      buffer.writeln('    // Handle state update');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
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
