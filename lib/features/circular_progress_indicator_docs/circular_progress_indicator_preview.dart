import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/circular_progress_indicator_bloc.dart';
import 'bloc/circular_progress_indicator_state.dart';

class CircularProgressIndicatorPreview extends StatelessWidget {
  const CircularProgressIndicatorPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CircularProgressIndicatorConfigBloc, CircularProgressIndicatorConfigState>(
      builder: (context, state) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: CircularProgressIndicator(
                  value: state.isIndeterminate ? null : state.value,
                  strokeWidth: state.strokeWidth,
                  strokeAlign: state.strokeAlign,
                  strokeCap: state.strokeCap,
                  valueColor: state.valueColor != null ? AlwaysStoppedAnimation<Color>(state.valueColor!) : null,
                  backgroundColor: state.backgroundColor,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                state.isIndeterminate
                    ? 'Indeterminate'
                    : 'Determinate: ${(state.value * 100).toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        );
      },
    );
  }
}
