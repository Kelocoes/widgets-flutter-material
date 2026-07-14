import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/data_table_bloc.dart';
import 'bloc/data_table_state.dart';
import 'bloc/data_table_event.dart';

class DataTablePreview extends StatelessWidget {
  const DataTablePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DataTableConfigBloc, DataTableConfigState>(
      builder: (context, state) {
        // Initial list of items
        final items = [
          _User('Alice', 25, 'Designer', 0),
          _User('Bob', 30, 'Developer', 1),
          _User('Charlie', 28, 'Manager', 2),
        ];

        // Sort items if sortColumnIndex is not null
        if (state.sortColumnIndex != null) {
          items.sort((a, b) {
            int cmp;
            switch (state.sortColumnIndex) {
              case 0:
                cmp = a.name.compareTo(b.name);
                break;
              case 1:
                cmp = a.age.compareTo(b.age);
                break;
              case 2:
                cmp = a.role.compareTo(b.role);
                break;
              default:
                cmp = 0;
            }
            return state.sortAscending ? cmp : -cmp;
          });
        }

        final bloc = context.read<DataTableConfigBloc>();

        return Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: DataTable(
                sortAscending: state.sortAscending,
                sortColumnIndex: state.sortColumnIndex,
                columnSpacing: state.columnSpacing,
                dataRowMinHeight: state.dataRowHeight,
                dataRowMaxHeight: state.dataRowHeight,
                headingRowHeight: state.headingRowHeight,
                horizontalMargin: state.horizontalMargin,
                showCheckboxColumn: state.showCheckboxColumn,
                showBottomBorder: state.showBottomBorder,
                headingRowColor: state.headingRowColor != null
                    ? WidgetStateProperty.all(state.headingRowColor)
                    : null,
                dataRowColor: state.dataRowColor != null
                    ? WidgetStateProperty.all(state.dataRowColor)
                    : null,
                border: state.showBorder
                    ? TableBorder.all(color: Theme.of(context).dividerColor)
                    : null,
                columns: [
                  DataColumn(
                    label: const Text('Name'),
                    onSort: (colIdx, ascending) {
                      bloc.add(UpdateSortColumnIndex(colIdx));
                      bloc.add(UpdateSortAscending(ascending));
                    },
                  ),
                  DataColumn(
                    label: const Text('Age'),
                    numeric: true,
                    onSort: (colIdx, ascending) {
                      bloc.add(UpdateSortColumnIndex(colIdx));
                      bloc.add(UpdateSortAscending(ascending));
                    },
                  ),
                  DataColumn(
                    label: const Text('Role'),
                    onSort: (colIdx, ascending) {
                      bloc.add(UpdateSortColumnIndex(colIdx));
                      bloc.add(UpdateSortAscending(ascending));
                    },
                  ),
                ],
                rows: items.map((user) {
                  return DataRow(
                    selected: state.selectedRows[user.index],
                    onSelectChanged: (selected) {
                      bloc.add(ToggleRowSelection(user.index));
                    },
                    cells: [
                      DataCell(Text(user.name)),
                      DataCell(Text('${user.age}')),
                      DataCell(Text(user.role)),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _User {
  final String name;
  final int age;
  final String role;
  final int index;

  _User(this.name, this.age, this.role, this.index);
}
