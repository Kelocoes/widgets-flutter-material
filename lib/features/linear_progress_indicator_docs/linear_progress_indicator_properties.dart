import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/linear_progress_indicator_bloc.dart';
import 'bloc/linear_progress_indicator_event.dart';
import 'bloc/linear_progress_indicator_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class LinearProgressIndicatorProperties extends StatelessWidget {
  const LinearProgressIndicatorProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LinearProgressIndicatorConfigBloc, LinearProgressIndicatorConfigState>(
      builder: (context, state) {
        final bloc = context.read<LinearProgressIndicatorConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Progress Mode'),
            ToggleProperty(
              label: 'Indeterminate',
              value: state.isIndeterminate,
              onChanged: (v) => bloc.add(UpdateIsIndeterminate(v)),
            ),
            if (!state.isIndeterminate) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Value',
                value: state.value,
                min: 0.0,
                max: 1.0,
                onChanged: (v) => bloc.add(UpdateValue(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Sizing & Shape'),
            SliderProperty(
              label: 'Min Height',
              value: state.minHeight,
              min: 1.0,
              max: 20.0,
              onChanged: (v) => bloc.add(UpdateMinHeight(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0.0,
              max: 10.0,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Colors'),
            ToggleProperty(
              label: 'Customize Value Color',
              value: state.valueColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateValueColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.valueColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Value Color',
                value: state.valueColor!,
                onChanged: (color) => bloc.add(UpdateValueColor(color)),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Background Color',
              value: state.backgroundColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateBackgroundColor(enabled ? Colors.grey[200] : null));
              },
            ),
            if (state.backgroundColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Background Color',
                value: state.backgroundColor!,
                onChanged: (color) => bloc.add(UpdateBackgroundColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetLinearProgressIndicatorConfig()),
            ),
          ],
        );
      },
    );
  }
}