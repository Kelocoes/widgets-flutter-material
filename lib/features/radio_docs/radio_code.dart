import 'package:flutter/material.dart';
import 'bloc/radio_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class RadioCodeGenerator {
  static String generate(RadioConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Radio<String>(');
    buffer.writeln('  value: \'A\',');
    
    final groupValStr = state.groupValue.isEmpty ? 'null' : '\'${state.groupValue}\'';
    buffer.writeln('  groupValue: $groupValStr,');
    
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (String? value) {');
      buffer.writeln('    // Handle selection change');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
    }

    if (state.toggleable) {
      buffer.writeln('  toggleable: true,');
    }
    if (state.materialTapTargetSize != MaterialTapTargetSize.padded) {
      buffer.writeln('  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,');
    }
    if (state.splashRadius != null) {
      buffer.writeln('  splashRadius: ${state.splashRadius!.toStringAsFixed(1)},');
    }
    if (state.activeColor != null) {
      buffer.writeln('  activeColor: ${CodeGenUtils.colorToString(state.activeColor!)},');
    }
    if (state.fillColor != null) {
      buffer.writeln('  fillColor: WidgetStateProperty.all(${CodeGenUtils.colorToString(state.fillColor!)}),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
