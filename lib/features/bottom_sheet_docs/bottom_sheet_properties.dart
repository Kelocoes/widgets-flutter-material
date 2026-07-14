import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import 'bloc/bottom_sheet_bloc.dart';
import 'bloc/bottom_sheet_event.dart';
import 'bloc/bottom_sheet_state.dart';

class BottomSheetProperties extends StatelessWidget {
  const BottomSheetProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomSheetConfigBloc, BottomSheetConfigState>(
      builder: (context, state) {
        final bloc = context.read<BottomSheetConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Behavior'),
            ToggleProperty(
              label: 'Enable Drag',
              value: state.enableDrag,
              onChanged: (val) => bloc.add(UpdateEnableDrag(val)),
            ),
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Dismissible',
              value: state.isDismissible,
              onChanged: (val) => bloc.add(UpdateIsDismissible(val)),
            ),
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Use Safe Area',
              value: state.useSafeArea,
              onChanged: (val) => bloc.add(UpdateUseSafeArea(val)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Appearance'),
            ToggleProperty(
              label: 'Show Drag Handle',
              value: state.showDragHandle,
              onChanged: (val) => bloc.add(UpdateShowDragHandle(val)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0.0,
              max: 24.0,
              onChanged: (val) => bloc.add(UpdateElevation(val)),
            ),
            const SizedBox(height: 16),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor ?? Colors.white,
              onChanged: (color) => bloc.add(UpdateBackgroundColor(color)),
            ),
            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetBottomSheetConfig()),
            ),
          ],
        );
      },
    );
  }
}
