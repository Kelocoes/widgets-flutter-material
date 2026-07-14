import 'package:flutter/material.dart';
import 'bloc/floating_action_button_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class FloatingActionButtonCodeGenerator {
  static String generate(FloatingActionButtonConfigState state) {
    final buffer = StringBuffer();

    String constructorName = 'FloatingActionButton';
    switch (state.fabType) {
      case FabType.standard:
        constructorName = 'FloatingActionButton';
        break;
      case FabType.small:
        constructorName = 'FloatingActionButton.small';
        break;
      case FabType.large:
        constructorName = 'FloatingActionButton.large';
        break;
      case FabType.extended:
        constructorName = 'FloatingActionButton.extended';
        break;
    }

    buffer.writeln('$constructorName(');

    // onPressed
    if (state.isEnabled) {
      buffer.writeln('  onPressed: () {},');
    } else {
      buffer.writeln('  onPressed: null,');
    }

    // tooltip
    if (state.tooltip.isNotEmpty) {
      buffer.writeln('  tooltip: \'${state.tooltip.replaceAll('\'', '\\\'')}\',');
    }

    // backgroundColor
    final defaultBg = const Color(0xFF6750A4);
    if (state.backgroundColor != defaultBg) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }

    // foregroundColor
    if (state.foregroundColor != Colors.white) {
      buffer.writeln('  foregroundColor: ${CodeGenUtils.colorToString(state.foregroundColor)},');
    }

    // elevation
    if (state.elevation != 6.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }

    // shape
    if (state.shapeType != FabShapeType.circular) {
      switch (state.shapeType) {
        case FabShapeType.stadium:
          buffer.writeln('  shape: const StadiumBorder(),');
          break;
        case FabShapeType.roundedRect:
          buffer.writeln('  shape: RoundedRectangleBorder(');
          buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
          buffer.writeln('  ),');
          break;
        case FabShapeType.beveledRect:
          buffer.writeln('  shape: BeveledRectangleBorder(');
          buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
          buffer.writeln('  ),');
          break;
        case FabShapeType.circular:
          break;
      }
    }

    // child or label/icon
    if (state.fabType == FabType.extended) {
      if (state.hasIcon) {
        final iconName = FloatingActionButtonConfigState.iconNames[state.selectedIcon];
        buffer.writeln('  icon: const Icon(Icons.$iconName),');
      }
      buffer.writeln('  label: const Text(\'${state.labelText.replaceAll('\'', '\\\'')}\'),');
    } else {
      if (state.hasIcon) {
        final iconName = FloatingActionButtonConfigState.iconNames[state.selectedIcon];
        buffer.writeln('  child: const Icon(Icons.$iconName),');
      }
    }

    buffer.write(')');
    return buffer.toString();
  }
}
