import 'bloc/time_picker_state.dart';
import 'package:flutter/material.dart';

class TimePickerCodeGenerator {
  static String generate(TimePickerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// Call showTimePicker to display the dialog:');
    buffer.writeln('final TimeOfDay? selected = await showTimePicker(');
    buffer.writeln('  context: context,');
    buffer.writeln('  initialTime: const TimeOfDay(hour: , minute: ),');
    if (state.entryMode != TimePickerEntryMode.dial) {
      buffer.writeln('  initialEntryMode: TimePickerEntryMode.,');
    }
    if (state.helpText.isNotEmpty) {
      buffer.writeln("  helpText: '',");
    }
    if (state.cancelText.isNotEmpty) {
      buffer.writeln("  cancelText: '',");
    }
    if (state.confirmText.isNotEmpty) {
      buffer.writeln("  confirmText: '',");
    }
    if (state.orientation != null) {
      buffer.writeln('  orientation: Orientation.,');
    }
    buffer.write(');');
    return buffer.toString();
  }
}