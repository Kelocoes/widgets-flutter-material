import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/switch_bloc.dart';
import 'bloc/switch_state.dart';
import 'bloc/switch_event.dart';

class SwitchPreview extends StatelessWidget {
  const SwitchPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SwitchConfigBloc, SwitchConfigState>(
      builder: (context, state) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Switch.adaptive(
                value: state.value,
                onChanged: state.isEnabled
                    ? (newValue) => context.read<SwitchConfigBloc>().add(UpdateValue(newValue))
                    : null,
                activeThumbColor: state.activeColor,
                activeTrackColor: state.activeTrackColor,
                inactiveThumbColor: state.inactiveThumbColor,
                inactiveTrackColor: state.inactiveTrackColor,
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
