// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/radio_bloc.dart';
import 'bloc/radio_state.dart';
import 'bloc/radio_event.dart';

class RadioPreview extends StatelessWidget {
  const RadioPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RadioConfigBloc, RadioConfigState>(
      builder: (context, state) {
        final bloc = context.read<RadioConfigBloc>();

        Widget buildRadioItem(String value, String label) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Radio<String>(
                value: value,
                groupValue: state.groupValue,
                toggleable: state.toggleable,
                activeColor: state.activeColor,
                fillColor: state.fillColor != null ? WidgetStateProperty.all(state.fillColor) : null,
                splashRadius: state.splashRadius,
                materialTapTargetSize: state.materialTapTargetSize,
                onChanged: state.isEnabled
                    ? (v) {
                        bloc.add(UpdateGroupValue(v ?? ''));
                      }
                    : null,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: state.isEnabled ? null : Theme.of(context).disabledColor,
                ),
              ),
            ],
          );
        }

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              buildRadioItem('A', 'Option A'),
              const SizedBox(height: 8),
              buildRadioItem('B', 'Option B'),
              const SizedBox(height: 8),
              buildRadioItem('C', 'Option C'),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'Selected: Option ${state.groupValue.isEmpty ? "None" : state.groupValue}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
