import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/refresh_indicator_bloc.dart';
import 'bloc/refresh_indicator_event.dart';
import 'bloc/refresh_indicator_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class RefreshIndicatorProperties extends StatelessWidget {
  const RefreshIndicatorProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RefreshIndicatorConfigBloc, RefreshIndicatorConfigState>(
      builder: (context, state) {
        final bloc = context.read<RefreshIndicatorConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Colors'),
            ToggleProperty(
              label: 'Customize Indicator Color',
              value: state.color != null,
              onChanged: (enabled) {
                bloc.add(UpdateColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.color != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Indicator Color',
                value: state.color!,
                onChanged: (color) => bloc.add(UpdateColor(color)),
              ),
            ],
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Customize Background Color',
              value: state.backgroundColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateBackgroundColor(enabled ? Colors.grey[900] : null));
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

            const PropertySectionHeader('Dimensions'),
            SliderProperty(
              label: 'Stroke Width',
              value: state.strokeWidth,
              min: 1.0,
              max: 10.0,
              onChanged: (v) => bloc.add(UpdateStrokeWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Displacement',
              value: state.displacement,
              min: 0.0,
              max: 100.0,
              onChanged: (v) => bloc.add(UpdateDisplacement(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Edge Offset',
              value: state.edgeOffset,
              min: -50.0,
              max: 100.0,
              onChanged: (v) => bloc.add(UpdateEdgeOffset(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Behavior'),
            DropdownProperty<RefreshIndicatorTriggerMode>(
              label: 'Trigger Mode',
              value: state.triggerMode,
              items: const {
                'On Edge': RefreshIndicatorTriggerMode.onEdge,
                'Anywhere': RefreshIndicatorTriggerMode.anywhere,
              },
              onChanged: (v) => bloc.add(UpdateTriggerMode(v)),
            ),

            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetRefreshIndicatorConfig()),
            ),
          ],
        );
      },
    );
  }
}
