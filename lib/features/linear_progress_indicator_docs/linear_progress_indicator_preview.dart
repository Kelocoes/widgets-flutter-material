import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/linear_progress_indicator_bloc.dart';
import 'bloc/linear_progress_indicator_state.dart';

class LinearProgressIndicatorPreview extends StatelessWidget {
  const LinearProgressIndicatorPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LinearProgressIndicatorConfigBloc, LinearProgressIndicatorConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  state.isIndeterminate ? 'Indeterminate Progress' : 'Determinate Progress: ${(state.value * 100).toInt()}%',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                LinearProgressIndicator(
                  value: state.isIndeterminate ? null : state.value,
                  minHeight: state.minHeight,
                  borderRadius: state.borderRadius > 0.0 ? BorderRadius.circular(state.borderRadius) : BorderRadius.zero,
                  backgroundColor: state.backgroundColor,
                  valueColor: state.valueColor != null ? AlwaysStoppedAnimation<Color>(state.valueColor!) : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}