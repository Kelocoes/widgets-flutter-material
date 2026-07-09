import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/checkbox_bloc.dart';
import 'bloc/checkbox_event.dart';
import 'bloc/checkbox_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class CheckboxProperties extends StatelessWidget {
  const CheckboxProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckboxConfigBloc, CheckboxConfigState>(
      builder: (context, state) {
        final bloc = context.read<CheckboxConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('State'),
            ToggleProperty(
              label: 'Tristate (allow null)',
              value: state.tristate,
              onChanged: (v) => bloc.add(UpdateTristate(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Current Value (Checked)',
              value: state.value == true,
              onChanged: (v) => bloc.add(UpdateValue(v)),
            ),
            if (state.tristate) ...[
              const SizedBox(height: 8),
              ToggleProperty(
                label: 'Set Value to Null (Indeterminate)',
                value: state.value == null,
                onChanged: (isNull) {
                  bloc.add(UpdateValue(isNull ? null : false));
                },
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Autofocus',
              value: state.autofocus,
              onChanged: (v) => bloc.add(UpdateAutofocus(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Custom Colors'),
            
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

            ToggleProperty(
              label: 'Customize Check Color',
              value: state.checkColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateCheckColor(enabled ? Colors.white : null));
              },
            ),
            if (state.checkColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Check Color',
                value: state.checkColor!,
                onChanged: (color) => bloc.add(UpdateCheckColor(color)),
              ),
            ],

            ResetButton(onReset: () => bloc.add(const ResetCheckboxConfig())),
          ],
        );
      },
    );
  }
}
