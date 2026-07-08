import 'package:flutter/material.dart';
import 'bloc/button_state.dart';

class ButtonCodeGenerator {
  static String generate(ButtonConfigState state) {
    final buffer = StringBuffer();
    final isElevated = state.buttonType == ButtonType.elevated;
    final isOutlined = state.buttonType == ButtonType.outlined;
    
    final typeName = isElevated
        ? 'ElevatedButton'
        : isOutlined
            ? 'OutlinedButton'
            : 'TextButton';

    final constructor = state.hasIcon ? '$typeName.icon' : typeName;
    buffer.writeln('$constructor(');

    // onPressed
    if (state.isEnabled) {
      buffer.writeln('  onPressed: () {},');
    } else {
      buffer.writeln('  onPressed: null,');
    }

    // Icon (first parameter for .icon constructor)
    if (state.hasIcon) {
      final iconName = ButtonConfigState.iconNames[state.selectedIcon];
      buffer.writeln('  icon: const Icon(Icons.$iconName),');
    }

    // Label or Child
    final labelValue = '\'${state.labelText.replaceAll('\'', '\\\'')}\'';
    if (state.hasIcon) {
      buffer.writeln('  label: const Text($labelValue),');
    } else {
      buffer.writeln('  child: const Text($labelValue),');
    }

    // Style
    final defaultBg = const Color(0xFF6750A4);
    final defaultFg = Colors.white;
    final hasCustomBg = state.backgroundColor != defaultBg;
    final hasCustomFg = state.foregroundColor != defaultFg;
    final hasCustomRadius = state.borderRadius != 20;
    final hasCustomElevation = isElevated && state.elevation != 2;

    if (hasCustomBg || hasCustomFg || hasCustomRadius || hasCustomElevation) {
      buffer.writeln('  style: $typeName.styleFrom(');
      
      if (hasCustomBg) {
        buffer.writeln('    backgroundColor: ${_colorToString(state.backgroundColor)},');
      }
      if (hasCustomFg) {
        buffer.writeln('    foregroundColor: ${_colorToString(state.foregroundColor)},');
      }
      if (hasCustomElevation) {
        buffer.writeln('    elevation: ${state.elevation.toStringAsFixed(0)},');
      }
      if (hasCustomRadius) {
        buffer.writeln('    shape: RoundedRectangleBorder(');
        buffer.writeln('      borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
        buffer.writeln('    ),');
      }
      buffer.writeln('  ),');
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
    return 'Color(0xFF${color.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
  }
}
