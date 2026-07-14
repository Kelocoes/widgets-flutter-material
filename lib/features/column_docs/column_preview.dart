import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/column_bloc.dart';
import 'bloc/column_state.dart';

class ColumnPreview extends StatelessWidget {
  const ColumnPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ColumnConfigBloc, ColumnConfigState>(
      builder: (context, state) {
        final items = [
          Container(
            width: state.item1Width,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Text(
                '1',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Container(
            width: state.item2Width,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Text(
                '2',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Container(
            width: state.item3Width,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Text(
                '3',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ];

        final columnChildren = <Widget>[];
        for (int i = 0; i < items.length; i++) {
          columnChildren.add(items[i]);
          if (i < items.length - 1 && state.spacing > 0) {
            columnChildren.add(SizedBox(height: state.spacing));
          }
        }

        final columnWidget = Column(
          mainAxisAlignment: state.mainAxisAlignment,
          crossAxisAlignment: state.crossAxisAlignment,
          mainAxisSize: state.mainAxisSize,
          children: columnChildren,
        );

        return Center(
          child: Container(
            width: double.infinity,
            height: 220,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: Align(
              alignment: Alignment.center,
              child: FractionallySizedBox(
                widthFactor: state.crossAxisAlignment == CrossAxisAlignment.stretch ? 1.0 : null,
                child: Container(
                  decoration: BoxDecoration(
                    border: state.showDebugBorders
                        ? Border.all(color: Colors.redAccent, width: 2)
                        : null,
                    color: state.showDebugBorders
                        ? Colors.redAccent.withValues(alpha: 0.05)
                        : null,
                  ),
                  child: columnWidget,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
