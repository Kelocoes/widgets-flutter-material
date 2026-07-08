import 'package:flutter/material.dart';
import 'bloc/icon_state.dart';

class IconCodeGenerator {
  static String generate(IconConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Icon(');
    buffer.writeln('  ${_iconToName(state.selectedIcon)},');
    if (state.size != 48.0) {
      buffer.writeln('  size: ${state.size.toStringAsFixed(0)},');
    }
    if (state.color != Colors.blue) {
      buffer.writeln('  color: ${_colorToString(state.color)},');
    }
    buffer.write(')');
    return buffer.toString();
  }

  static String _iconToName(IconData icon) {
    if (icon == Icons.favorite) return 'Icons.favorite';
    if (icon == Icons.star) return 'Icons.star';
    if (icon == Icons.person) return 'Icons.person';
    if (icon == Icons.home) return 'Icons.home';
    if (icon == Icons.settings) return 'Icons.settings';
    if (icon == Icons.info) return 'Icons.info';
    if (icon == Icons.warning) return 'Icons.warning';
    if (icon == Icons.error) return 'Icons.error';
    if (icon == Icons.phone) return 'Icons.phone';
    if (icon == Icons.email) return 'Icons.email';
    return 'Icons.favorite';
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
