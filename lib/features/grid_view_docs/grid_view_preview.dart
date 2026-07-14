import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/grid_view_bloc.dart';
import 'bloc/grid_view_state.dart';

class GridViewPreview extends StatelessWidget {
  const GridViewPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GridViewConfigBloc, GridViewConfigState>(
      builder: (context, state) {
        final theme = Theme.of(context);
        
        final gridItems = List.generate(12, (index) {
          return Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
              border: state.showDebugBorders
                  ? Border.all(color: Colors.redAccent, width: 2)
                  : null,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.grid_on,
                    color: theme.colorScheme.onPrimaryContainer,
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Item ${index + 1}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        });

        Widget grid = GridView.count(
          crossAxisCount: state.crossAxisCount,
          mainAxisSpacing: state.mainAxisSpacing,
          crossAxisSpacing: state.crossAxisSpacing,
          childAspectRatio: state.childAspectRatio,
          scrollDirection: state.scrollDirection,
          reverse: state.reverse,
          padding: const EdgeInsets.all(16),
          children: gridItems,
        );

        if (state.showDebugBorders) {
          grid = Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.yellow, width: 3),
            ),
            child: grid,
          );
        }

        return grid;
      },
    );
  }
}
