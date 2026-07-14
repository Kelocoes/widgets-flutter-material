import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/dropdown_button_bloc.dart';
import 'bloc/dropdown_button_event.dart';
import 'bloc/dropdown_button_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class DropdownButtonProperties extends StatelessWidget {
  const DropdownButtonProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DropdownButtonConfigBloc, DropdownButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<DropdownButtonConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('State'),
            DropdownProperty<String>(
              label: 'Selected Value',
              value: state.value,
              items: const {
                'One': 'One',
                'Two': 'Two',
                'Three': 'Three',
              },
              onChanged: (v) => bloc.add(UpdateValue(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(UpdateIsEnabled(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout & Style'),
            ToggleProperty(
              label: 'Expanded (full width)',
              value: state.isExpanded,
              onChanged: (v) => bloc.add(UpdateIsExpanded(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Dense layout',
              value: state.isDense,
              onChanged: (v) => bloc.add(UpdateIsDense(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation.toDouble(),
              min: 0.0,
              max: 24.0,
              onChanged: (v) => bloc.add(UpdateElevation(v.toInt())),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Icon Size',
              value: state.iconSize,
              min: 12.0,
              max: 48.0,
              onChanged: (v) => bloc.add(UpdateIconSize(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Colors & Decoration'),
            
            // Icon Color
            ToggleProperty(
              label: 'Customize Icon Color',
              value: state.iconColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateIconColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.iconColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Icon Color',
                value: state.iconColor!,
                onChanged: (color) => bloc.add(UpdateIconColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Dropdown Color
            ToggleProperty(
              label: 'Customize Menu Background',
              value: state.dropdownColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateDropdownColor(enabled ? Colors.grey[900] : null));
              },
            ),
            if (state.dropdownColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Menu Background',
                value: state.dropdownColor!,
                onChanged: (color) => bloc.add(UpdateDropdownColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Border Radius
            ToggleProperty(
              label: 'Customize Border Radius',
              value: state.borderRadius != null,
              onChanged: (enabled) {
                bloc.add(UpdateBorderRadius(enabled ? 8.0 : null));
              },
            ),
            if (state.borderRadius != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Border Radius',
                value: state.borderRadius!,
                min: 0.0,
                max: 30.0,
                onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetDropdownButtonConfig())),
          ],
        );
      },
    );
  }
}
