import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/text_field_bloc.dart';
import 'bloc/text_field_event.dart';
import 'bloc/text_field_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class TextFieldProperties extends StatelessWidget {
  const TextFieldProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TextFieldConfigBloc, TextFieldConfigState>(
      builder: (context, state) {
        final bloc = context.read<TextFieldConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Texts'),
            TextFieldProperty(
              label: 'Label Text',
              value: state.labelText,
              onChanged: (v) => bloc.add(UpdateLabelText(v)),
            ),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Helper Text',
              value: state.helperText,
              onChanged: (v) => bloc.add(UpdateHelperText(v)),
            ),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Hint Text',
              value: state.hintText,
              onChanged: (v) => bloc.add(UpdateHintText(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Style & Behavior'),
            DropdownProperty<String>(
              label: 'Border Type',
              value: state.borderType,
              items: const {
                'Underline Border': 'UnderlineInputBorder',
                'Outline Border': 'OutlineInputBorder',
              },
              onChanged: (v) => bloc.add(UpdateBorderType(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Obscure Text',
              value: state.obscureText,
              onChanged: (v) => bloc.add(UpdateObscureText(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<String>(
              label: 'Keyboard Type',
              value: state.keyboardType,
              items: const {
                'Text': 'text',
                'Number': 'number',
                'Email Address': 'emailAddress',
              },
              onChanged: (v) => bloc.add(UpdateKeyboardType(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Max Lines',
              value: state.maxLines.toDouble(),
              min: 1,
              max: 5,
              onChanged: (v) => bloc.add(UpdateMaxLines(v.round())),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.enabled,
              onChanged: (v) => bloc.add(UpdateEnabled(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Fill Color'),
            ToggleProperty(
              label: 'Filled',
              value: state.filled,
              onChanged: (v) => bloc.add(UpdateFilled(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Fill Color',
              value: state.fillColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateFillColor(enabled ? Colors.blue.withValues(alpha: 0.1) : null));
              },
            ),
            if (state.fillColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Fill Color',
                value: state.fillColor!,
                onChanged: (color) => bloc.add(UpdateFillColor(color)),
              ),
            ],

            ResetButton(onReset: () => bloc.add(const ResetTextFieldConfig())),
          ],
        );
      },
    );
  }
}
