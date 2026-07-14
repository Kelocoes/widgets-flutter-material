import 'bloc/table_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class TableCodeGenerator {
  static String generate(TableConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Table(');
    
    // Border
    if (state.borderType == 'none') {
      // Omit border or TableBorder.none
    } else if (state.borderType == 'outer') {
      buffer.writeln('  border: TableBorder.symmetric(');
      buffer.writeln('    inside: BorderSide.none,');
      buffer.writeln('    outside: BorderSide(color: ${CodeGenUtils.colorToString(state.borderColor)}, width: ${state.borderWidth}),');
      buffer.writeln('  ),');
    } else if (state.borderType == 'symmetric') {
      buffer.writeln('  border: TableBorder.symmetric(');
      buffer.writeln('    inside: BorderSide(color: ${CodeGenUtils.colorToString(state.borderColor)}, width: ${state.borderWidth * 0.5}),');
      buffer.writeln('    outside: BorderSide(color: ${CodeGenUtils.colorToString(state.borderColor)}, width: ${state.borderWidth}),');
      buffer.writeln('  ),');
    } else {
      if (state.borderRadius > 0) {
        buffer.writeln('  border: TableBorder.all(');
        buffer.writeln('    color: ${CodeGenUtils.colorToString(state.borderColor)},');
        buffer.writeln('    width: ${state.borderWidth},');
        buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius}),');
        buffer.writeln('  ),');
      } else {
        buffer.writeln('  border: TableBorder.all(color: ${CodeGenUtils.colorToString(state.borderColor)}, width: ${state.borderWidth}),');
      }
    }
    
    if (state.defaultVerticalAlignment != TableCellVerticalAlignment.middle) {
      buffer.writeln('  defaultVerticalAlignment: ${state.defaultVerticalAlignment},');
    }
    
    buffer.writeln('  columnWidths: const {');
    buffer.writeln('    0: FlexColumnWidth(1),');
    buffer.writeln('    1: FlexColumnWidth(2),');
    buffer.writeln('    2: FlexColumnWidth(1),');
    buffer.writeln('  },');
    buffer.writeln('  children: [');
    buffer.writeln('    TableRow(');
    buffer.writeln('      children: [');
    buffer.writeln('        TableCell(child: Padding(padding: EdgeInsets.all(8), child: Text(\'Item\'))),');
    buffer.writeln('        TableCell(child: Padding(padding: EdgeInsets.all(8), child: Text(\'Description\'))),');
    buffer.writeln('        TableCell(child: Padding(padding: EdgeInsets.all(8), child: Text(\'Price\'))),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
