import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/sized_box_bloc.dart';
import 'bloc/sized_box_state.dart';

class SizedBoxPreview extends StatelessWidget {
  const SizedBoxPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SizedBoxConfigBloc, SizedBoxConfigState>(
      builder: (context, state) {
        final double? boxWidth = state.hasWidth ? state.width : null;
        final double? boxHeight = state.hasHeight ? state.height : null;

        return Center(
          child: Container(
            width: double.infinity,
            height: 250,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                border: state.showDebugBorders
                    ? Border.all(color: Colors.redAccent, width: 2)
                    : null,
                color: state.showDebugBorders
                    ? Colors.redAccent.withValues(alpha: 0.05)
                    : null,
              ),
              child: SizedBox(
                width: boxWidth,
                height: boxHeight,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Center(
                    child: Text(
                      'SizedBox Child',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
