import 'bloc/checkbox_list_tile_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class CheckboxListTileCodeGenerator {
  static String generate(CheckboxListTileConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('CheckboxListTile(');
    buffer.writeln('  title: const Text(\'${state.title}\'),');
    if (state.subtitle.isNotEmpty) {
      buffer.writeln('  subtitle: const Text(\'${state.subtitle}\'),');
    }
    buffer.writeln('  value: ${state.value},');
    if (state.tristate) {
      buffer.writeln('  tristate: true,');
    }
    if (state.activeColor != null) {
      buffer.writeln('  activeColor: ${CodeGenUtils.colorToString(state.activeColor!)},');
    }
    if (state.checkColor != null) {
      buffer.writeln('  checkColor: ${CodeGenUtils.colorToString(state.checkColor!)},');
    }
    if (state.tileColor != null) {
      buffer.writeln('  tileColor: ${CodeGenUtils.colorToString(state.tileColor!)},');
    }
    if (state.selectedTileColor != null) {
      buffer.writeln('  selectedTileColor: ${CodeGenUtils.colorToString(state.selectedTileColor!)},');
    }
    if (state.selected) {
      buffer.writeln('  selected: true,');
    }
    if (!state.enabled) {
      buffer.writeln('  enabled: false,');
    }
    if (state.controlAffinity != ListTileControlAffinity.platform) {
      buffer.writeln('  controlAffinity: ${state.controlAffinity},');
    }
    if (state.autofocus) {
      buffer.writeln('  autofocus: true,');
    }
    buffer.writeln('  onChanged: (bool? newValue) {');
    buffer.writeln('    // Update state');
    buffer.writeln('  },');
    buffer.write(')');
    return buffer.toString();
  }
}
