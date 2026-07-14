import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/table_bloc.dart';
import 'bloc/table_state.dart';

class TablePreview extends StatelessWidget {
  const TablePreview({super.key});

  TableBorder? _getBorder(TableConfigState state) {
    switch (state.borderType) {
      case 'none':
        return null;
      case 'all':
        return TableBorder.all(
          color: state.borderColor,
          width: state.borderWidth,
          borderRadius: BorderRadius.circular(state.borderRadius),
        );
      case 'outer':
        return TableBorder.symmetric(
          inside: BorderSide.none,
          outside: BorderSide(color: state.borderColor, width: state.borderWidth),
        );
      case 'symmetric':
        return TableBorder.symmetric(
          inside: BorderSide(color: state.borderColor, width: state.borderWidth * 0.5),
          outside: BorderSide(color: state.borderColor, width: state.borderWidth),
        );
      default:
        return TableBorder.all(color: state.borderColor, width: state.borderWidth);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableConfigBloc, TableConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Table(
              border: _getBorder(state),
              defaultVerticalAlignment: state.defaultVerticalAlignment,
              columnWidths: const {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(1),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.05)),
                  children: const [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Item', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Price', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
                const TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Laptop'),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('High performance developer machine'),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('\$1299'),
                      ),
                    ),
                  ],
                ),
                const TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Mouse'),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Ergonomic wireless mouse'),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('\$59'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
