import 'package:flutter/material.dart';
import 'bloc/container_state.dart';

class ContainerCodeGenerator {
  static String generate(ContainerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Container(');

    if (state.width != 200) {
      buffer.writeln('  width: ${state.width.toStringAsFixed(0)},');
    }
    if (state.height != 200) {
      buffer.writeln('  height: ${state.height.toStringAsFixed(0)},');
    }
    
    // Margin
    if (state.marginAll != 0) {
      buffer.writeln('  margin: const EdgeInsets.all(${state.marginAll.toStringAsFixed(0)}),');
    }

    // Padding
    if (state.paddingAll != 0) {
      buffer.writeln('  padding: const EdgeInsets.all(${state.paddingAll.toStringAsFixed(0)}),');
    }

    // Alignment
    if (state.alignment != Alignment.center) {
      buffer.writeln('  alignment: ${_alignmentToString(state.alignment)},');
    }

    // Decoration (Color and Border Radius)
    if (state.borderRadius > 0) {
      buffer.writeln('  decoration: BoxDecoration(');
      buffer.writeln('    color: ${_colorToString(state.color)},');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('  ),');
    } else if (state.color != Colors.blue) {
      buffer.writeln('  color: ${_colorToString(state.color)},');
    }

    // Child
    if (state.showChild) {
      buffer.writeln('  child: const Center(');
      buffer.writeln('    child: Text(\'Content\'),');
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

  static String _alignmentToString(Alignment alignment) {
    if (alignment == Alignment.topLeft) return 'Alignment.topLeft';
    if (alignment == Alignment.topCenter) return 'Alignment.topCenter';
    if (alignment == Alignment.topRight) return 'Alignment.topRight';
    if (alignment == Alignment.centerLeft) return 'Alignment.centerLeft';
    if (alignment == Alignment.center) return 'Alignment.center';
    if (alignment == Alignment.centerRight) return 'Alignment.centerRight';
    if (alignment == Alignment.bottomLeft) return 'Alignment.bottomLeft';
    if (alignment == Alignment.bottomCenter) return 'Alignment.bottomCenter';
    if (alignment == Alignment.bottomRight) return 'Alignment.bottomRight';
    return 'Alignment.center';
  }
}
