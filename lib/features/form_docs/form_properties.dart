import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/form_bloc.dart';
import 'bloc/form_event.dart';
import 'bloc/form_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class FormProperties extends StatelessWidget {
  const FormProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FormConfigBloc, FormConfigState>(
      builder: (context, state) {
        final bloc = context.read<FormConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Validation Behavior'),
            DropdownProperty<AutovalidateMode>(
              label: 'Autovalidate Mode',
              value: state.autovalidateMode,
              items: const {
                'Disabled': AutovalidateMode.disabled,
                'Always': AutovalidateMode.always,
                'On User Interaction': AutovalidateMode.onUserInteraction,
              },
              onChanged: (v) => bloc.add(UpdateAutovalidateMode(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Text Field Settings'),
            ToggleProperty(
              label: 'Obscure Password Text',
              value: state.obscureText,
              onChanged: (v) => bloc.add(UpdateObscureText(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<int?>(
              label: 'Max Length Limit',
              value: state.maxLength,
              items: const {
                'None': null,
                '20 Characters': 20,
              },
              onChanged: (v) => bloc.add(UpdateMaxLength(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Decoration Styling'),
            ToggleProperty(
              label: 'Filled Input Background',
              value: state.filled,
              onChanged: (v) => bloc.add(UpdateFilled(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Use Outline Border',
              value: state.outlineBorder,
              onChanged: (v) => bloc.add(UpdateOutlineBorder(v)),
            ),

            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetFormConfig()),
            ),
          ],
        );
      },
    );
  }
}
