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
        final theme = Theme.of(context);

        final childItemDecoration = state.showDebugBorders
            ? BoxDecoration(
                border: Border.all(color: Colors.blue, width: 1),
                color: Colors.blue.withAlpha(20),
              )
            : BoxDecoration(
                color: theme.colorScheme.primary.withAlpha(20),
                borderRadius: BorderRadius.circular(4),
              );

        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            // Wrap in a Card so the tile has a visible surface and shadow
            // against the mockup background regardless of theme.
            child: Card(
              elevation: 2,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: state.showDebugBorders
                    ? const BorderSide(color: Colors.red, width: 2)
                    : BorderSide.none,
              ),
              child: ExpansionTile(
                key: ValueKey('et_${state.initiallyExpanded}'),
                initiallyExpanded: state.initiallyExpanded,
                title: Text(state.title),
                subtitle: state.subtitle.isNotEmpty
                    ? Text(state.subtitle)
                    : null,
                childrenPadding: EdgeInsets.all(state.childrenPadding),
                tilePadding: EdgeInsets.symmetric(
                  horizontal: state.tilePadding,
                  vertical: 0,
                ),
                controlAffinity: state.controlAffinity,
                // Only pass colors when explicitly set by the user;
                // null means inherit from the surrounding theme.
                backgroundColor: state.backgroundColor == Colors.transparent
                    ? null
                    : state.backgroundColor,
                collapsedBackgroundColor:
                    state.collapsedBackgroundColor == Colors.transparent
                        ? null
                        : state.collapsedBackgroundColor,
                textColor: state.textColor,
                collapsedTextColor: state.collapsedTextColor,
                iconColor: state.iconColor,
                collapsedIconColor: state.collapsedIconColor,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: childItemDecoration,
                    child: const Text('Expanded content — item 1'),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: state.showDebugBorders
                          ? Colors.blue.withAlpha(20)
                          : theme.colorScheme.secondary.withAlpha(20),
                      borderRadius: BorderRadius.circular(4),
                      border: state.showDebugBorders
                          ? Border.all(color: Colors.blue, width: 1)
                          : null,
                    ),
                    child: const Text('Expanded content — item 2'),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}