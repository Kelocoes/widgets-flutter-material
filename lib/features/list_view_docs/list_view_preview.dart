import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/list_view_bloc.dart';
import 'bloc/list_view_state.dart';

class ListViewPreview extends StatelessWidget {
  const ListViewPreview({super.key});

  ScrollPhysics _getPhysics(String type) {
    switch (type) {
      case 'NeverScrollableScrollPhysics':
        return const NeverScrollableScrollPhysics();
      case 'BouncingScrollPhysics':
        return const BouncingScrollPhysics();
      case 'AlwaysScrollableScrollPhysics':
      default:
        return const AlwaysScrollableScrollPhysics();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListViewConfigBloc, ListViewConfigState>(
      builder: (context, state) {
        return Center(
          child: Container(
            width: double.infinity,
            height: 300,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: ListView.builder(
              scrollDirection: state.scrollDirection,
              reverse: state.reverse,
              shrinkWrap: state.shrinkWrap,
              physics: _getPhysics(state.physicsType),
              padding: EdgeInsets.all(state.paddingValue),
              itemCount: state.itemCount,
              itemBuilder: (context, index) {
                final color = Colors.blue.withValues(alpha: 0.1 + (index % 5) * 0.15);
                final itemContent = Center(
                  child: Text(
                    'Item $index',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );

                if (state.scrollDirection == Axis.vertical) {
                  return Container(
                    height: 60,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: itemContent,
                  );
                } else {
                  return Container(
                    width: 100,
                    margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: itemContent,
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }
}
