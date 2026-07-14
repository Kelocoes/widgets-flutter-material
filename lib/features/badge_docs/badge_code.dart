import 'package:flutter/material.dart';
import 'bloc/badge_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class BadgeCodeGenerator {
  static String generate(BadgeConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Badge(');

    if (!state.isLabelVisible) {
      buffer.writeln('  isLabelVisible: false,');
    }
    if (state.backgroundColor != Colors.red) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }
    if (state.textColor != Colors.white) {
      buffer.writeln('  textColor: ${CodeGenUtils.colorToString(state.textColor)},');
    }
    if (state.largeSize != 16.0) {
      buffer.writeln('  largeSize: ${state.largeSize.toStringAsFixed(1)},');
    }
    if (state.smallSize != 6.0) {
      buffer.writeln('  smallSize: ${state.smallSize.toStringAsFixed(1)},');
    }
    if (state.label.isNotEmpty) {
      buffer.writeln('  label: Text(\'${state.label}\'),');
    }
    if (state.alignment != Alignment.topRight) {
      buffer.writeln('  alignment: ${CodeGenUtils.alignmentToString(state.alignment)},');
    }
    if (state.offsetX != 0.0 || state.offsetY != 0.0) {
      buffer.writeln('  offset: const Offset(${state.offsetX.toStringAsFixed(1)}, ${state.offsetY.toStringAsFixed(1)}),');
    }

    // Child icon name mapping
    String iconName = 'Icons.notifications';
    if (state.childIcon == Icons.mail) iconName = 'Icons.mail';
    if (state.childIcon == Icons.shopping_cart) iconName = 'Icons.shopping_cart';
    if (state.childIcon == Icons.message) iconName = 'Icons.message';

    buffer.writeln('  child: Icon(');
    buffer.writeln('    $iconName,');
    if (state.childIconSize != 24.0) {
      buffer.writeln('    size: ${state.childIconSize.toStringAsFixed(1)},');
    }
    buffer.writeln('  ),');

    buffer.write(')');
    return buffer.toString();
  }
}
