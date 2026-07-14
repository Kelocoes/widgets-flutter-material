import 'package:flutter/material.dart';
import 'bloc/tooltip_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class TooltipCodeGenerator {
  static String generate(TooltipConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Tooltip(');
    buffer.writeln('  message: \'${state.message}\',');

    if (!state.preferBelow) {
      buffer.writeln('  preferBelow: false,');
    }
    if (state.verticalOffset != 24.0) {
      buffer.writeln('  verticalOffset: ${state.verticalOffset.toStringAsFixed(1)},');
    }
    if (state.height != 32.0) {
      buffer.writeln('  constraints: BoxConstraints(minHeight: ${state.height.toStringAsFixed(1)}),');
    }
    if (state.triggerMode != TooltipTriggerMode.longPress) {
      buffer.writeln('  triggerMode: TooltipTriggerMode.tap,');
    }

    final hasCustomDecoration = state.backgroundColor != const Color(0xFF212121) || state.borderRadius != 4.0;
    if (hasCustomDecoration) {
      buffer.writeln('  decoration: BoxDecoration(');
      buffer.writeln('    color: ${CodeGenUtils.colorToString(state.backgroundColor)},');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(1)}),');
      buffer.writeln('  ),');
    }

    final hasCustomTextStyle = state.textColor != Colors.white || state.fontSize != 14.0;
    if (hasCustomTextStyle) {
      buffer.writeln('  textStyle: TextStyle(');
      if (state.textColor != Colors.white) {
        buffer.writeln('    color: ${CodeGenUtils.colorToString(state.textColor)},');
      }
      if (state.fontSize != 14.0) {
        buffer.writeln('    fontSize: ${state.fontSize.toStringAsFixed(1)},');
      }
      buffer.writeln('  ),');
    }

    buffer.writeln('  child: const Row(');
    buffer.writeln('    mainAxisSize: MainAxisSize.min,');
    buffer.writeln('    children: [');
    buffer.writeln('      Icon(Icons.info_outline),');
    buffer.writeln('      SizedBox(width: 8),');
    buffer.writeln('      Text(\'Interact with me\'),');
    buffer.writeln('    ],');
    buffer.writeln('  ),');

    buffer.write(')');
    return buffer.toString();
  }
}
