import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/date_picker_bloc.dart';
import 'bloc/date_picker_state.dart';
import 'bloc/date_picker_event.dart';

class DatePickerPreview extends StatelessWidget {
  const DatePickerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DatePickerConfigBloc, DatePickerConfigState>(
      builder: (context, state) {
        final bloc = context.read<DatePickerConfigBloc>();

        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Inline CalendarDatePicker',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Container(
                    height: 320,
                    width: 320,
                    alignment: Alignment.center,
                    child: CalendarDatePicker(
                      initialDate: state.selectedDate,
                      firstDate: state.firstDate,
                      lastDate: state.lastDate,
                      initialCalendarMode: state.initialCalendarMode,
                      onDateChanged: (newDate) {
                        bloc.add(UpdateSelectedDate(newDate));
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Show DatePicker Dialog'),
                  onPressed: () async {
                    final selected = await showDatePicker(
                      context: context,
                      initialDate: state.selectedDate,
                      firstDate: state.firstDate,
                      lastDate: state.lastDate,
                      initialDatePickerMode: state.initialCalendarMode,
                      initialEntryMode: state.entryMode,
                    );
                    if (selected != null) {
                      bloc.add(UpdateSelectedDate(selected));
                    }
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Selected: ${state.selectedDate.year}-${state.selectedDate.month.toString().padLeft(2, '0')}-${state.selectedDate.day.toString().padLeft(2, '0')}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
