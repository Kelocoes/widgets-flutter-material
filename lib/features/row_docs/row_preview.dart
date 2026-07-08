import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/row_bloc.dart';
import 'bloc/row_state.dart';

class RowPreview extends StatelessWidget {
  const RowPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RowConfigBloc, RowConfigState>(
      builder: (context, state) {
        final items = [
          Container(
            width: 50,
            height: state.item1Height,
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
            width: 50,
            height: state.item2Height,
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
            width: 50,
            height: state.item3Height,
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

        final rowChildren = <Widget>[];
        for (int i = 0; i < items.length; i++) {
          rowChildren.add(items[i]);
          if (i < items.length - 1 && state.spacing > 0) {
            rowChildren.add(SizedBox(width: state.spacing));
          }
        }

        final rowWidget = Row(
          mainAxisAlignment: state.mainAxisAlignment,
          crossAxisAlignment: state.crossAxisAlignment,
          mainAxisSize: state.mainAxisSize,
          children: rowChildren,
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
              // When stretch is selected, the Align must pass down constraints so Row can stretch.
              // Center/Align by default tries to shrinkwrap unless stretch is active.
              // To handle crossAxisAlignment: stretch properly:
              child: FractionallySizedBox(
                heightFactor: state.crossAxisAlignment == CrossAxisAlignment.stretch ? 1.0 : null,
                child: Container(
                  decoration: BoxDecoration(
                    border: state.showDebugBorders
                        ? Border.all(color: Colors.redAccent, width: 2)
                        : null,
                    color: state.showDebugBorders
                        ? Colors.redAccent.withValues(alpha: 0.05)
                        : null,
                  ),
                  child: rowWidget,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
