import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/expanded_bloc.dart';
import 'bloc/expanded_state.dart';

class ExpandedPreview extends StatelessWidget {
  const ExpandedPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpandedConfigBloc, ExpandedConfigState>(
      builder: (context, state) {
        Widget targetWidget;

        final targetChild = Container(
          width: state.childIntrinsicWidth,
          height: 60,
          color: Colors.amber,
          child: Center(
            child: Text(
              state.isFlexible ? 'Flexible' : 'Expanded',
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        );

        if (state.isFlexible) {
          targetWidget = Flexible(
            flex: state.flex,
            fit: state.fit,
            child: targetChild,
          );
        } else {
          targetWidget = Expanded(
            flex: state.flex,
            child: targetChild,
          );
        }

        final rowWidget = Row(
          children: [
            Container(
              width: 60,
              height: 60,
              color: Colors.grey[700],
              child: const Center(
                child: Text(
                  'Width\n60',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, color: Colors.white),
                ),
              ),
            ),
            targetWidget,
            Expanded(
              flex: state.child3Flex,
              child: Container(
                height: 60,
                color: Colors.teal,
                child: Center(
                  child: Text(
                    'Expanded\n(flex: ${state.child3Flex})',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        );

        return Center(
          child: Container(
            width: double.infinity,
            height: 180,
            alignment: Alignment.center,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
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
                const SizedBox(height: 12),
                Text(
                  state.isFlexible
                      ? 'Flexible(flex: ${state.flex}, fit: ${state.fit.name})'
                      : 'Expanded(flex: ${state.flex})',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
