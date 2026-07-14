import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/range_slider_bloc.dart';
import 'bloc/range_slider_event.dart';
import 'bloc/range_slider_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class RangeSliderProperties extends StatelessWidget {
  const RangeSliderProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RangeSliderConfigBloc, RangeSliderConfigState>(
      builder: (context, state) {
        final bloc = context.read<RangeSliderConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Values & Range'),
            SliderProperty(
              label: 'Start Value',
              value: state.startValue,
              min: state.min,
              max: state.endValue,
              onChanged: (v) => bloc.add(UpdateStartValue(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'End Value',
              value: state.endValue,
              min: state.startValue,
              max: state.max,
              onChanged: (v) => bloc.add(UpdateEndValue(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Min Limit',
              value: state.min,
              min: 0,
              max: 40,
              onChanged: (v) => bloc.add(UpdateMin(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Max Limit',
              value: state.max,
              min: 60,
              max: 200,
              onChanged: (v) => bloc.add(UpdateMax(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(UpdateIsEnabled(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Divisions & Labels'),
            ToggleProperty(
              label: 'Use Divisions',
              value: state.divisions != null,
              onChanged: (enabled) {
                bloc.add(UpdateDivisions(enabled ? 10 : null));
              },
            ),
            if (state.divisions != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Divisions count',
                value: (state.divisions!).toDouble(),
                min: 2,
                max: 20,
                onChanged: (v) => bloc.add(UpdateDivisions(v.round())),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Labels',
              value: state.useLabels,
              onChanged: (v) => bloc.add(UpdateUseLabels(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Colors'),
            ToggleProperty(
              label: 'Customize Active Color',
              value: state.hasActiveColor,
              onChanged: (v) => bloc.add(UpdateHasActiveColor(v)),
            ),
            if (state.hasActiveColor) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Active Color',
                value: state.activeColor,
                onChanged: (color) => bloc.add(UpdateActiveColor(color)),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Inactive Color',
              value: state.hasInactiveColor,
              onChanged: (v) => bloc.add(UpdateHasInactiveColor(v)),
            ),
            if (state.hasInactiveColor) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Inactive Color',
                value: state.inactiveColor,
                onChanged: (color) => bloc.add(UpdateInactiveColor(color)),
              ),
            ],
            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetRangeSliderConfig())),
          ],
        );
      },
    );
  }
}
