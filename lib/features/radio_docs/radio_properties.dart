import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/radio_bloc.dart';
import 'bloc/radio_event.dart';
import 'bloc/radio_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class RadioProperties extends StatelessWidget {
  const RadioProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RadioConfigBloc, RadioConfigState>(
      builder: (context, state) {
        final bloc = context.read<RadioConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('State'),
            DropdownProperty<String>(
              label: 'Selected Value',
              value: state.groupValue,
              items: const {
                'Option A': 'A',
                'Option B': 'B',
                'Option C': 'C',
                'None': '',
              },
              onChanged: (v) => bloc.add(UpdateGroupValue(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(UpdateIsEnabled(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Toggleable (can deselect)',
              value: state.toggleable,
              onChanged: (v) => bloc.add(UpdateToggleable(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout & Style'),
            DropdownProperty<MaterialTapTargetSize>(
              label: 'Tap Target Size',
              value: state.materialTapTargetSize,
              items: const {
                'Padded': MaterialTapTargetSize.padded,
                'Shrink Wrap': MaterialTapTargetSize.shrinkWrap,
              },
              onChanged: (v) => bloc.add(UpdateMaterialTapTargetSize(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Splash Radius',
              value: state.splashRadius != null,
              onChanged: (enabled) {
                bloc.add(UpdateSplashRadius(enabled ? 24.0 : null));
              },
            ),
            if (state.splashRadius != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Splash Radius',
                value: state.splashRadius!,
                min: 8.0,
                max: 48.0,
                onChanged: (v) => bloc.add(UpdateSplashRadius(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Custom Colors'),
            
            // Active Color
            ToggleProperty(
              label: 'Customize Active Color',
              value: state.activeColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateActiveColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.activeColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Active Color',
                value: state.activeColor!,
                onChanged: (color) => bloc.add(UpdateActiveColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Fill Color
            ToggleProperty(
              label: 'Customize Fill Color',
              value: state.fillColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateFillColor(enabled ? Colors.teal : null));
              },
            ),
            if (state.fillColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Fill Color',
                value: state.fillColor!,
                onChanged: (color) => bloc.add(UpdateFillColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetRadioConfig())),
          ],
        );
      },
    );
  }
}
