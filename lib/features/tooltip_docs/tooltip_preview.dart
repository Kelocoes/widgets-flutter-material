import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/tooltip_bloc.dart';
import 'bloc/tooltip_state.dart';

class TooltipPreview extends StatelessWidget {
  const TooltipPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TooltipConfigBloc, TooltipConfigState>(
      builder: (context, state) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Tooltip(
                message: state.message,
                preferBelow: state.preferBelow,
                verticalOffset: state.verticalOffset,
                constraints: BoxConstraints(minHeight: state.height),
                triggerMode: state.triggerMode,
                decoration: BoxDecoration(
                  color: state.backgroundColor,
                  borderRadius: BorderRadius.circular(state.borderRadius),
                ),
                textStyle: TextStyle(
                  color: state.textColor,
                  fontSize: state.fontSize,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Interact with me',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                state.triggerMode == TooltipTriggerMode.tap
                    ? 'Tap the container to view tooltip'
                    : 'Long-press the container to view tooltip',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        );
      },
    );
  }
}
