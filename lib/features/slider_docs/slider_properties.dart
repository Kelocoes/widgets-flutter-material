import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/slider_bloc.dart';
import 'bloc/slider_event.dart';
import 'bloc/slider_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';

class SliderProperties extends StatelessWidget {
  const SliderProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SliderConfigBloc, SliderConfigState>(
      builder: (context, state) {
        final bloc = context.read<SliderConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Value & Range', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Current Value',
              value: state.value,
              min: state.min,
              max: state.max,
              onChanged: (v) => bloc.add(UpdateValue(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Min Value',
              value: state.min,
              min: 0,
              max: 50,
              onChanged: (v) {
                bloc.add(UpdateMin(v));
              },
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Max Value',
              value: state.max,
              min: 50,
              max: 200,
              onChanged: (v) {
                bloc.add(UpdateMax(v));
              },
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(UpdateIsEnabled(v)),
            ),
            const SizedBox(height: 16),

            Text('Divisions & Labels', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Use Divisions',
              value: state.divisions != null,
              onChanged: (enabled) {
                bloc.add(UpdateDivisions(enabled ? 5 : null));
              },
            ),
            if (state.divisions != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Divisions count',
                value: (state.divisions!).toDouble(),
                min: 2,
                max: 20,
                onChanged: (v) => bloc.add(UpdateDivisions(v.round())),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Use Custom Label',
              value: state.label != null,
              onChanged: (enabled) {
                bloc.add(UpdateLabel(enabled ? 'Value: {value}' : null));
              },
            ),
            if (state.label != null) ...[
              const SizedBox(height: 8),
              TextFieldProperty(
                label: 'Label Template',
                value: state.label!,
                onChanged: (v) => bloc.add(UpdateLabel(v)),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4.0, left: 4.0),
                child: Text(
                  'Use {value} to show the current value.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10),
                ),
              ),
            ],
            const SizedBox(height: 16),

            Text('Colors', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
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
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Inactive Color',
              value: state.inactiveColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateInactiveColor(enabled ? const Color(0x4D9E9E9E) : null));
              },
            ),
            if (state.inactiveColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Inactive Color',
                value: state.inactiveColor!,
                onChanged: (color) => bloc.add(UpdateInactiveColor(color)),
              ),
            ],

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetSliderConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
