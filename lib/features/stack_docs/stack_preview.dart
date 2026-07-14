import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/stack_bloc.dart';
import 'bloc/stack_state.dart';

class StackPreview extends StatelessWidget {
  const StackPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StackConfigBloc, StackConfigState>(
      builder: (context, state) {
        final stackWidget = Stack(
          alignment: state.alignment,
          fit: state.fit,
          clipBehavior: state.clipBehavior,
          children: [
            // Non-positioned child
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'Non-Positioned\n(140x140)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Positioned child
            Positioned(
              top: state.positionedTop,
              left: state.positionedLeft,
              width: state.positionedWidth,
              height: state.positionedHeight,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade800, width: 2),
                ),
                child: const Center(
                  child: Text(
                    'Positioned',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );

        return Center(
          child: Container(
            width: 220,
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
              child: Container(
                decoration: BoxDecoration(
                  border: state.showDebugBorders
                      ? Border.all(color: Colors.redAccent, width: 2)
                      : null,
                  color: state.showDebugBorders
                      ? Colors.redAccent.withValues(alpha: 0.05)
                      : null,
                ),
                child: stackWidget,
              ),
            ),
          ),
        );
      },
    );
  }
}
