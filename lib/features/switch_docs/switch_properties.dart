import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/switch_bloc.dart';
import 'bloc/switch_event.dart';
import 'bloc/switch_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';

class SwitchProperties extends StatelessWidget {
  const SwitchProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SwitchConfigBloc, SwitchConfigState>(
      builder: (context, state) {
        final bloc = context.read<SwitchConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('State', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Current Value',
              value: state.value,
              onChanged: (v) => bloc.add(UpdateValue(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(UpdateIsEnabled(v)),
            ),
            const SizedBox(height: 16),

            Text('Custom Colors', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            
            // Active Color
            ToggleProperty(
              label: 'Customize Active Color',
              value: state.activeColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateActiveColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.activeColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Active Color',
                value: state.activeColor!,
                onChanged: (color) => bloc.add(UpdateActiveColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Active Track Color
            ToggleProperty(
              label: 'Customize Active Track Color',
              value: state.activeTrackColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateActiveTrackColor(enabled ? const Color(0x802196F3) : null));
              },
            ),
            if (state.activeTrackColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Active Track Color',
                value: state.activeTrackColor!,
                onChanged: (color) => bloc.add(UpdateActiveTrackColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Inactive Thumb Color
            ToggleProperty(
              label: 'Customize Inactive Thumb Color',
              value: state.inactiveThumbColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateInactiveThumbColor(enabled ? Colors.grey : null));
              },
            ),
            if (state.inactiveThumbColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Inactive Thumb Color',
                value: state.inactiveThumbColor!,
                onChanged: (color) => bloc.add(UpdateInactiveThumbColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Inactive Track Color
            ToggleProperty(
              label: 'Customize Inactive Track Color',
              value: state.inactiveTrackColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateInactiveTrackColor(enabled ? const Color(0x4D9E9E9E) : null));
              },
            ),
            if (state.inactiveTrackColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Inactive Track Color',
                value: state.inactiveTrackColor!,
                onChanged: (color) => bloc.add(UpdateInactiveTrackColor(color)),
              ),
            ],

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetSwitchConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
