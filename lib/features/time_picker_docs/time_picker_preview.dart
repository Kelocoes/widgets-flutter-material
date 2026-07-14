import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/time_picker_bloc.dart';
import 'bloc/time_picker_state.dart';
import 'bloc/time_picker_event.dart';

class TimePickerPreview extends StatelessWidget {
  const TimePickerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimePickerConfigBloc, TimePickerConfigState>(
      builder: (context, state) {
        final bloc = context.read<TimePickerConfigBloc>();

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Selected Time',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Text(
                state.selectedTime.format(context),
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.access_time),
                label: const Text('Show TimePicker Dialog'),
                onPressed: () async {
                  final selected = await showTimePicker(
                    context: context,
                    initialTime: state.selectedTime,
                    initialEntryMode: state.entryMode,
                    helpText: state.helpText.isEmpty ? null : state.helpText,
                    cancelText: state.cancelText.isEmpty ? null : state.cancelText,
                    confirmText: state.confirmText.isEmpty ? null : state.confirmText,
                    orientation: state.orientation,
                  );
                  if (selected != null) {
                    bloc.add(UpdateHour(selected.hour));
                    bloc.add(UpdateMinute(selected.minute));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}