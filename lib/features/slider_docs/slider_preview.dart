import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/slider_bloc.dart';
import 'bloc/slider_state.dart';
import 'bloc/slider_event.dart';

class SliderPreview extends StatelessWidget {
  const SliderPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SliderConfigBloc, SliderConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Slider(
                  value: state.value,
                  min: state.min,
                  max: state.max,
                  divisions: state.divisions,
                  activeColor: state.activeColor,
                  inactiveColor: state.inactiveColor,
                  label: state.label?.replaceAll(
                      '{value}',
                      state.value.toStringAsFixed(state.divisions != null ? 0 : 1),
                    ),
                  onChanged: state.isEnabled
                      ? (newValue) => context.read<SliderConfigBloc>().add(UpdateValue(newValue))
                      : null,
                ),
                const SizedBox(height: 16),
                Text(
                  'Value: ${state.value.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Range: [${state.min.toStringAsFixed(1)} - ${state.max.toStringAsFixed(1)}]',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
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
