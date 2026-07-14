import 'bloc/data_table_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class DataTableCodeGenerator {
  static String generate(DataTableConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('DataTable(');
    if (!state.sortAscending) {
      buffer.writeln('  sortAscending: false,');
    }
    if (state.sortColumnIndex != null) {
      buffer.writeln('  sortColumnIndex: ${state.sortColumnIndex},');
    }
    if (state.columnSpacing != 56.0) {
      buffer.writeln('  columnSpacing: ${state.columnSpacing.toStringAsFixed(1)},');
    }
    if (state.dataRowHeight != 48.0) {
      buffer.writeln('  dataRowHeight: ${state.dataRowHeight.toStringAsFixed(1)},');
    }
    if (state.headingRowHeight != 56.0) {
      buffer.writeln('  headingRowHeight: ${state.headingRowHeight.toStringAsFixed(1)},');
    }
    if (state.horizontalMargin != 24.0) {
      buffer.writeln('  horizontalMargin: ${state.horizontalMargin.toStringAsFixed(1)},');
    }
    if (!state.showCheckboxColumn) {
      buffer.writeln('  showCheckboxColumn: false,');
    }
    if (state.showBottomBorder) {
      buffer.writeln('  showBottomBorder: true,');
    }
    if (state.headingRowColor != null) {
      buffer.writeln('  headingRowColor: WidgetStateProperty.all(${CodeGenUtils.colorToString(state.headingRowColor!)}),');
    }
    if (state.dataRowColor != null) {
      buffer.writeln('  dataRowColor: WidgetStateProperty.all(${CodeGenUtils.colorToString(state.dataRowColor!)}),');
    }
    if (state.showBorder) {
      buffer.writeln('  border: TableBorder.all(color: Colors.grey),');
    }

    buffer.writeln('  columns: const [');
    buffer.writeln('    DataColumn(label: Text(\'Name\')),');
    buffer.writeln('    DataColumn(label: Text(\'Age\'), numeric: true),');
    buffer.writeln('    DataColumn(label: Text(\'Role\')),');
    buffer.writeln('  ],');
    buffer.writeln('  rows: [');
    buffer.writeln('    DataRow(');
    buffer.writeln('      selected: ${state.selectedRows[0]},');
    buffer.writeln('      onSelectChanged: (bool? selected) {},');
    buffer.writeln('      cells: const [');
    buffer.writeln('        DataCell(Text(\'Alice\')),');
    buffer.writeln('        DataCell(Text(\'25\')),');
    buffer.writeln('        DataCell(Text(\'Designer\')),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('    DataRow(');
    buffer.writeln('      selected: ${state.selectedRows[1]},');
    buffer.writeln('      onSelectChanged: (bool? selected) {},');
    buffer.writeln('      cells: const [');
    buffer.writeln('        DataCell(Text(\'Bob\')),');
    buffer.writeln('        DataCell(Text(\'30\')),');
    buffer.writeln('        DataCell(Text(\'Developer\')),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('    DataRow(');
    buffer.writeln('      selected: ${state.selectedRows[2]},');
    buffer.writeln('      onSelectChanged: (bool? selected) {},');
    buffer.writeln('      cells: const [');
    buffer.writeln('        DataCell(Text(\'Charlie\')),');
    buffer.writeln('        DataCell(Text(\'28\')),');
    buffer.writeln('        DataCell(Text(\'Manager\')),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
