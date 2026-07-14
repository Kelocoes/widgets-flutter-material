import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/date_picker_bloc.dart';
import 'bloc/date_picker_event.dart';
import 'bloc/date_picker_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class DatePickerProperties extends StatelessWidget {
  const DatePickerProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DatePickerConfigBloc, DatePickerConfigState>(
      builder: (context, state) {
        final bloc = context.read<DatePickerConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Calendar Settings'),
            DropdownProperty<DatePickerMode>(
              label: 'Initial Calendar Mode',
              value: state.initialCalendarMode,
              items: const {
                'Day View': DatePickerMode.day,
                'Year View': DatePickerMode.year,
              },
              onChanged: (v) => bloc.add(UpdateInitialCalendarMode(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Dialog Options'),
            DropdownProperty<DatePickerEntryMode>(
              label: 'Entry Mode',
              value: state.entryMode,
              items: const {
                'Calendar': DatePickerEntryMode.calendar,
                'Input': DatePickerEntryMode.input,
                'Calendar Only': DatePickerEntryMode.calendarOnly,
                'Input Only': DatePickerEntryMode.inputOnly,
              },
              onChanged: (v) => bloc.add(UpdateEntryMode(v)),
            ),

            ResetButton(onReset: () => bloc.add(const ResetDatePickerConfig())),
          ],
        );
      },
    );
  }
}
