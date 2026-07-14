import 'package:flutter/material.dart';
import 'bloc/date_picker_state.dart';

class DatePickerCodeGenerator {
  static String generate(DatePickerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// 1. Inline Calendar Date Picker');
    buffer.writeln('CalendarDatePicker(');
    buffer.writeln('  initialDate: DateTime(${state.selectedDate.year}, ${state.selectedDate.month}, ${state.selectedDate.day}),');
    buffer.writeln('  firstDate: DateTime(2020, 1, 1),');
    buffer.writeln('  lastDate: DateTime(2030, 12, 31),');
    if (state.initialCalendarMode != DatePickerMode.day) {
      buffer.writeln('  initialCalendarMode: DatePickerMode.year,');
    }
    buffer.writeln('  onDateChanged: (DateTime newDate) {');
    buffer.writeln('    // Handle state update');
    buffer.writeln('  },');
    buffer.writeln(')');
    buffer.writeln();
    buffer.writeln('// 2. Dialog Date Picker Trigger');
    buffer.writeln('Future<void> _selectDate(BuildContext context) async {');
    buffer.writeln('  final DateTime? picked = await showDatePicker(');
    buffer.writeln('    context: context,');
    buffer.writeln('    initialDate: DateTime(${state.selectedDate.year}, ${state.selectedDate.month}, ${state.selectedDate.day}),');
    buffer.writeln('    firstDate: DateTime(2020, 1, 1),');
    buffer.writeln('    lastDate: DateTime(2030, 12, 31),');
    if (state.initialCalendarMode != DatePickerMode.day) {
      buffer.writeln('    initialDatePickerMode: DatePickerMode.year,');
    }
    if (state.entryMode != DatePickerEntryMode.calendar) {
      buffer.writeln('    initialEntryMode: ${state.entryMode},');
    }
    buffer.writeln('  );');
    buffer.writeln('  if (picked != null) {');
    buffer.writeln('    // Handle selection');
    buffer.writeln('  }');
    buffer.write('}');
    return buffer.toString();
  }
}
