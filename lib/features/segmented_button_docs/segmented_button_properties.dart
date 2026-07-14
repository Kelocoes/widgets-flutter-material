import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/segmented_button_bloc.dart';
import 'bloc/segmented_button_event.dart';
import 'bloc/segmented_button_state.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class SegmentedButtonProperties extends StatelessWidget {
  const SegmentedButtonProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SegmentedButtonConfigBloc, SegmentedButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<SegmentedButtonConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Behaviour'),
            ToggleProperty(
              label: 'Multi Selection',
              value: state.multiSelectionEnabled,
              onChanged: (v) => bloc.add(const ToggleMultiSelectionEnabled()),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Empty Selection Allowed',
              value: state.emptySelectionAllowed,
              onChanged: (v) => bloc.add(const ToggleEmptySelectionAllowed()),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Selected Icon',
              value: state.showSelectedIcon,
              onChanged: (v) => bloc.add(const ToggleShowSelectedIcon()),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(const ToggleIsEnabled()),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Content'),
            ToggleProperty(
              label: 'Segment Icons',
              value: state.hasIcons,
              onChanged: (v) => bloc.add(const ToggleHasIcons()),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Segment Labels',
              value: state.hasLabels,
              onChanged: (v) => bloc.add(const ToggleHasLabels()),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Style'),
            ColorPickerProperty(
              label: 'Selected Background',
              value: state.selectedBackgroundColor,
              onChanged: (v) => bloc.add(UpdateSelectedBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Selected Foreground',
              value: state.selectedForegroundColor,
              onChanged: (v) => bloc.add(UpdateSelectedForegroundColor(v)),
            ),

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetSegmentedButtonConfig()),
            ),
          ],
        );
      },
    );
  }
}
