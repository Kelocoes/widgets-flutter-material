import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/circular_progress_indicator_bloc.dart';
import 'bloc/circular_progress_indicator_event.dart';
import 'bloc/circular_progress_indicator_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class CircularProgressIndicatorProperties extends StatelessWidget {
  const CircularProgressIndicatorProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CircularProgressIndicatorConfigBloc, CircularProgressIndicatorConfigState>(
      builder: (context, state) {
        final bloc = context.read<CircularProgressIndicatorConfigBloc>();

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

            const PropertySectionHeader('Stroke styling'),
            SliderProperty(
              label: 'Stroke Width',
              value: state.strokeWidth,
              min: 1.0,
              max: 20.0,
              onChanged: (v) => bloc.add(UpdateStrokeWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Stroke Align',
              value: state.strokeAlign,
              min: -1.0,
              max: 1.0,
              onChanged: (v) => bloc.add(UpdateStrokeAlign(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<StrokeCap>(
              label: 'Stroke Cap',
              value: state.strokeCap,
              items: const {
                'Butt': StrokeCap.butt,
                'Round': StrokeCap.round,
                'Square': StrokeCap.square,
              },
              onChanged: (v) => bloc.add(UpdateStrokeCap(v)),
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
              onReset: () => bloc.add(const ResetCircularProgressIndicatorConfig()),
            ),
          ],
        );
      },
    );
  }
}
