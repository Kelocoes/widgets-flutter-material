import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/range_slider_bloc.dart';
import 'bloc/range_slider_state.dart';
import 'bloc/range_slider_event.dart';

class RangeSliderPreview extends StatelessWidget {
  const RangeSliderPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RangeSliderConfigBloc, RangeSliderConfigState>(
      builder: (context, state) {
        final bloc = context.read<RangeSliderConfigBloc>();
        final values = RangeValues(state.startValue, state.endValue);
        final labels = state.useLabels
            ? RangeLabels(
                state.startValue.toStringAsFixed(state.divisions != null ? 0 : 1),
                state.endValue.toStringAsFixed(state.divisions != null ? 0 : 1),
              )
            : null;

        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RangeSlider(
                  values: values,
                  min: state.min,
                  max: state.max,
                  divisions: state.divisions,
                  labels: labels,
                  activeColor: state.hasActiveColor ? state.activeColor : null,
                  inactiveColor: state.hasInactiveColor ? state.inactiveColor : null,
                  onChanged: state.isEnabled
                      ? (newValues) {
                          bloc.add(UpdateStartValue(newValues.start));
                          bloc.add(UpdateEndValue(newValues.end));
                        }
                      : null,
                ),
                const SizedBox(height: 16),
                Text(
                  'Range: ${state.startValue.toStringAsFixed(2)} - ${state.endValue.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Limits: [${state.min.toStringAsFixed(1)} - ${state.max.toStringAsFixed(1)}]',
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
