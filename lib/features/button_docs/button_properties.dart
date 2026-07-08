import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/button_bloc.dart';
import 'bloc/button_event.dart';
import 'bloc/button_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';

class ButtonProperties extends StatelessWidget {
  const ButtonProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ButtonConfigBloc, ButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<ButtonConfigBloc>();

        final Map<String, int> iconOptions = {};
        for (int i = 0; i < ButtonConfigState.iconNames.length; i++) {
          iconOptions[ButtonConfigState.iconNames[i]] = i;
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Type', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<ButtonType>(
              label: 'Button Type',
              value: state.buttonType,
              items: const {
                'Elevated': ButtonType.elevated,
                'Outlined': ButtonType.outlined,
                'Text': ButtonType.text,
              },
              onChanged: (v) => bloc.add(UpdateButtonType(v)),
            ),
            const SizedBox(height: 16),

            Text('Content', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Label Text',
              value: state.labelText,
              onChanged: (v) => bloc.add(UpdateLabelText(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(const ToggleEnabled()),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Has Icon',
              value: state.hasIcon,
              onChanged: (v) => bloc.add(const ToggleHasIcon()),
            ),
            if (state.hasIcon) ...[
              const SizedBox(height: 8),
              DropdownProperty<int>(
                label: 'Icon',
                value: state.selectedIcon,
                items: iconOptions,
                onChanged: (v) => bloc.add(UpdateSelectedIcon(v)),
              ),
            ],
            const SizedBox(height: 16),

            Text('Style', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Main/Accent Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Text/Icon Color',
              value: state.foregroundColor,
              onChanged: (v) => bloc.add(UpdateForegroundColor(v)),
            ),
            const SizedBox(height: 8),
            if (state.buttonType == ButtonType.elevated) ...[
              SliderProperty(
                label: 'Elevation',
                value: state.elevation,
                min: 0,
                max: 12,
                onChanged: (v) => bloc.add(UpdateElevation(v)),
              ),
              const SizedBox(height: 8),
            ],
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 30,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetButtonConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
