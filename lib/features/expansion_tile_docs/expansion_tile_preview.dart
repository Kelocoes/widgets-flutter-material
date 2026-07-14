import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/expansion_tile_bloc.dart';
import 'bloc/expansion_tile_state.dart';

class ExpansionTilePreview extends StatelessWidget {
  const ExpansionTilePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpansionTileConfigBloc, ExpansionTileConfigState>(
      builder: (context, state) {
        final borderDecoration = state.showDebugBorders
            ? BoxDecoration(
                border: Border.all(color: Colors.red, width: 2),
              )
            : null;

        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: borderDecoration,
              child: ExpansionTile(
                key: ValueKey('et_${state.initiallyExpanded}'),
                initiallyExpanded: state.initiallyExpanded,
                title: Text(state.title),
                subtitle: state.subtitle.isNotEmpty ? Text(state.subtitle) : null,
                childrenPadding: EdgeInsets.all(state.childrenPadding),
                tilePadding: EdgeInsets.all(state.tilePadding),
                controlAffinity: state.controlAffinity,
                backgroundColor: state.backgroundColor,
                collapsedBackgroundColor: state.collapsedBackgroundColor,
                textColor: state.textColor,
                collapsedTextColor: state.collapsedTextColor,
                iconColor: state.iconColor,
                collapsedIconColor: state.collapsedIconColor,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: state.showDebugBorders
                        ? BoxDecoration(
                            border: Border.all(color: Colors.blue, width: 1),
                            color: Colors.blue.withAlpha(20),
                          )
                        : BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withAlpha(20),
                            borderRadius: BorderRadius.circular(4),
                          ),
                    child: const Text('Expanded content item 1'),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: state.showDebugBorders
                        ? BoxDecoration(
                            border: Border.all(color: Colors.blue, width: 1),
                            color: Colors.blue.withAlpha(20),
                          )
                        : BoxDecoration(
                            color: Theme.of(context).colorScheme.secondary.withAlpha(20),
                            borderRadius: BorderRadius.circular(4),
                          ),
                    child: const Text('Expanded content item 2'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}