import 'package:flutter/material.dart';
import 'bloc/segmented_button_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class SegmentedButtonCodeGenerator {
  static String generate(SegmentedButtonConfigState state) {
    final buffer = StringBuffer();

    buffer.writeln('SegmentedButton<String>(');

    // segments
    buffer.writeln('  segments: const <ButtonSegment<String>>[');
    if (state.hasLabels && state.hasIcons) {
      buffer.writeln('    ButtonSegment<String>(');
      buffer.writeln('      value: \'day\',');
      buffer.writeln('      label: Text(\'Day\'),');
      buffer.writeln('      icon: Icon(Icons.calendar_view_day),');
      buffer.writeln('    ),');
      buffer.writeln('    ButtonSegment<String>(');
      buffer.writeln('      value: \'week\',');
      buffer.writeln('      label: Text(\'Week\'),');
      buffer.writeln('      icon: Icon(Icons.calendar_view_week),');
      buffer.writeln('    ),');
      buffer.writeln('    ButtonSegment<String>(');
      buffer.writeln('      value: \'month\',');
      buffer.writeln('      label: Text(\'Month\'),');
      buffer.writeln('      icon: Icon(Icons.calendar_view_month),');
      buffer.writeln('    ),');
    } else if (state.hasLabels) {
      buffer.writeln('    ButtonSegment<String>(value: \'day\', label: Text(\'Day\')),');
      buffer.writeln('    ButtonSegment<String>(value: \'week\', label: Text(\'Week\')),');
      buffer.writeln('    ButtonSegment<String>(value: \'month\', label: Text(\'Month\')),');
    } else {
      buffer.writeln('    ButtonSegment<String>(value: \'day\', icon: Icon(Icons.calendar_view_day)),');
      buffer.writeln('    ButtonSegment<String>(value: \'week\', icon: Icon(Icons.calendar_view_week)),');
      buffer.writeln('    ButtonSegment<String>(value: \'month\', icon: Icon(Icons.calendar_view_month)),');
    }
    buffer.writeln('  ],');

    // selected
    final selectedStr = state.selected.map((e) => '\'$e\'').join(', ');
    buffer.writeln('  selected: const {$selectedStr},');

    // onSelectionChanged
    if (state.isEnabled) {
      buffer.writeln('  onSelectionChanged: (newSelection) {');
      buffer.writeln('    // Update selection state');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onSelectionChanged: null,');
    }

    // multiSelectionEnabled
    if (state.multiSelectionEnabled) {
      buffer.writeln('  multiSelectionEnabled: true,');
    }

    // emptySelectionAllowed
    if (state.emptySelectionAllowed) {
      buffer.writeln('  emptySelectionAllowed: true,');
    }

    // showSelectedIcon
    if (!state.showSelectedIcon) {
      buffer.writeln('  showSelectedIcon: false,');
    }

    // style
    final defaultBg = const Color(0xFFE8DEF8);
    final defaultFg = const Color(0xFF21005D);
    final hasCustomBg = state.selectedBackgroundColor != defaultBg;
    final hasCustomFg = state.selectedForegroundColor != defaultFg;

    if (hasCustomBg || hasCustomFg) {
      buffer.writeln('  style: SegmentedButton.styleFrom(');
      if (hasCustomBg) {
        buffer.writeln('    selectedBackgroundColor: ${CodeGenUtils.colorToString(state.selectedBackgroundColor)},');
      }
      if (hasCustomFg) {
        buffer.writeln('    selectedForegroundColor: ${CodeGenUtils.colorToString(state.selectedForegroundColor)},');
      }
      buffer.writeln('  ),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
