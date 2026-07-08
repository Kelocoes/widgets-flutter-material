import 'package:flutter/material.dart';
import 'bloc/card_state.dart';

class CardCodeGenerator {
  static String generate(CardConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Card(');

    if (state.elevation != 4.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.shadowColor != Colors.black) {
      buffer.writeln('  shadowColor: ${_colorToString(state.shadowColor)},');
    }
    if (state.color != Colors.white) {
      buffer.writeln('  color: ${_colorToString(state.color)},');
    }
    if (state.clipBehavior != Clip.none) {
      buffer.writeln('  clipBehavior: ${state.clipBehavior},');
    }
    if (state.marginAll != 16.0) {
      buffer.writeln('  margin: const EdgeInsets.all(${state.marginAll.toStringAsFixed(0)}),');
    }
    if (state.borderRadius != 12.0) {
      buffer.writeln('  shape: RoundedRectangleBorder(');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('  ),');
    }

    buffer.writeln('  child: const Padding(');
    buffer.writeln('    padding: EdgeInsets.all(16.0),');
    buffer.writeln('    child: Column(');
    buffer.writeln('      mainAxisSize: MainAxisSize.min,');
    buffer.writeln('      children: [');
    buffer.writeln('        Text(\'Card Content\'),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('  ),');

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
