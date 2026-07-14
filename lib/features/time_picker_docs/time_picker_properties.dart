import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/time_picker_bloc.dart';
import 'bloc/time_picker_event.dart';
import 'bloc/time_picker_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class TimePickerProperties extends StatelessWidget {
  const TimePickerProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimePickerConfigBloc, TimePickerConfigState>(
      builder: (context, state) {
        final bloc = context.read<TimePickerConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Initial Time'),
            SliderProperty(
              label: 'Hour',
              value: state.hour.toDouble(),
              min: 0.0,
              max: 23.0,
              onChanged: (v) => bloc.add(UpdateHour(v.toInt())),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Minute',
              value: state.minute.toDouble(),
              min: 0.0,
              max: 59.0,
              onChanged: (v) => bloc.add(UpdateMinute(v.toInt())),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Configuration'),
            DropdownProperty<TimePickerEntryMode>(
              label: 'Entry Mode',
              value: state.entryMode,
              items: const {
                'Dial': TimePickerEntryMode.dial,
                'Input': TimePickerEntryMode.input,
                'Dial Only': TimePickerEntryMode.dialOnly,
                'Input Only': TimePickerEntryMode.inputOnly,
              },
              onChanged: (v) => bloc.add(UpdateEntryMode(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<Orientation?>(
              label: 'Orientation',
              value: state.orientation,
              items: const {
                'Auto': null,
                'Portrait': Orientation.portrait,
                'Landscape': Orientation.landscape,
              },
              onChanged: (v) => bloc.add(UpdateOrientation(v)),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Custom Labels'),
            TextFieldProperty(
              label: 'Help Text',
              value: state.helpText,
              onChanged: (v) => bloc.add(UpdateHelpText(v)),
            ),
            const SizedBox(height: 16),
            TextFieldProperty(
              label: 'Cancel Button Label',
              value: state.cancelText,
              onChanged: (v) => bloc.add(UpdateCancelText(v)),
            ),
            const SizedBox(height: 16),
            TextFieldProperty(
              label: 'Confirm Button Label',
              value: state.confirmText,
              onChanged: (v) => bloc.add(UpdateConfirmText(v)),
            ),
            const SizedBox(height: 24),
            ResetButton(onReset: () => bloc.add(const ResetTimePickerConfig())),
          ],
        );
      },
    );
  }
}