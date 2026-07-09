import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/checkbox_bloc.dart';
import 'bloc/checkbox_state.dart';
import 'bloc/checkbox_event.dart';

class CheckboxPreview extends StatelessWidget {
  const CheckboxPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckboxConfigBloc, CheckboxConfigState>(
      builder: (context, state) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: state.value,
                tristate: state.tristate,
                autofocus: state.autofocus,
                activeColor: state.activeColor,
                checkColor: state.checkColor,
                onChanged: (newValue) {
                  context.read<CheckboxConfigBloc>().add(UpdateValue(newValue));
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Value: ${state.value}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        );
      },
    );
  }
}
