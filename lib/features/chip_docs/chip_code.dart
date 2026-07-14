import 'package:flutter/material.dart';
import 'bloc/chip_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class ChipCodeGenerator {
  static String generate(ChipConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Chip(');

    // Avatar
    if (state.showAvatar) {
      final initial = state.label.isNotEmpty ? state.label[0].toUpperCase() : 'C';
      buffer.writeln('  avatar: CircleAvatar(');
      buffer.writeln('    backgroundColor: ${CodeGenUtils.colorToString(state.avatarColor)},');
      buffer.writeln('    child: Text(');
      buffer.writeln('      \'$initial\',');
      buffer.writeln('      style: const TextStyle(fontSize: 10, color: Colors.white),');
      buffer.writeln('    ),');
      buffer.writeln('  ),');
    }

    // Label
    buffer.writeln('  label: Text(');
    buffer.writeln('    \'${state.label}\',');
    if (state.fontSize != 14.0 || state.fontColor != Colors.black87) {
      buffer.writeln('    style: TextStyle(');
      if (state.fontSize != 14.0) {
        buffer.writeln('      fontSize: ${state.fontSize.toStringAsFixed(1)},');
      }
      if (state.fontColor != Colors.black87) {
        buffer.writeln('      color: ${CodeGenUtils.colorToString(state.fontColor)},');
      }
      buffer.writeln('    ),');
    }
    buffer.writeln('  ),');

    // Background Color
    if (state.backgroundColor != const Color(0xFFE0E0E0)) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }

    // Elevation
    if (state.elevation != 0.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }

    // Shape / Border
    if (state.borderRadius != 8.0 || state.borderWidth != 1.0 || state.borderColor != Colors.grey) {
      buffer.writeln('  shape: RoundedRectangleBorder(');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(1)}),');
      if (state.borderWidth != 0.0) {
        buffer.writeln('    side: BorderSide(');
        buffer.writeln('      color: ${CodeGenUtils.colorToString(state.borderColor)},');
        buffer.writeln('      width: ${state.borderWidth.toStringAsFixed(1)},');
        buffer.writeln('    ),');
      }
      buffer.writeln('  ),');
    }

    // Delete Icon
    if (state.showDeleteIcon) {
      buffer.writeln('  onDeleted: () {},');
      if (state.deleteIconColor != Colors.red) {
        buffer.writeln('  deleteIconColor: ${CodeGenUtils.colorToString(state.deleteIconColor)},');
      }
    }

    buffer.write(')');
    return buffer.toString();
  }
}
