import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/floating_action_button_bloc.dart';
import 'bloc/floating_action_button_event.dart';
import 'bloc/floating_action_button_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class FloatingActionButtonProperties extends StatelessWidget {
  const FloatingActionButtonProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FloatingActionButtonConfigBloc, FloatingActionButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<FloatingActionButtonConfigBloc>();

        final Map<String, int> iconOptions = {};
        for (int i = 0; i < FloatingActionButtonConfigState.iconNames.length; i++) {
          iconOptions[FloatingActionButtonConfigState.iconNames[i]] = i;
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Type'),
            DropdownProperty<FabType>(
              label: 'FAB Type',
              value: state.fabType,
              items: const {
                'Standard': FabType.standard,
                'Small': FabType.small,
                'Large': FabType.large,
                'Extended': FabType.extended,
              },
              onChanged: (v) => bloc.add(UpdateFabType(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Tooltip',
              value: state.tooltip,
              onChanged: (v) => bloc.add(UpdateTooltip(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(const ToggleIsEnabled()),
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
            if (state.fabType == FabType.extended) ...[
              const SizedBox(height: 8),
              TextFieldProperty(
                label: 'Label Text',
                value: state.labelText,
                onChanged: (v) => bloc.add(UpdateLabelText(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Style'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Foreground Color',
              value: state.foregroundColor,
              onChanged: (v) => bloc.add(UpdateForegroundColor(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0,
              max: 24,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<FabShapeType>(
              label: 'Shape',
              value: state.shapeType,
              items: const {
                'Circular': FabShapeType.circular,
                'Stadium': FabShapeType.stadium,
                'Rounded Rectangle': FabShapeType.roundedRect,
                'Beveled Rectangle': FabShapeType.beveledRect,
              },
              onChanged: (v) => bloc.add(UpdateShapeType(v)),
            ),
            if (state.shapeType == FabShapeType.roundedRect ||
                state.shapeType == FabShapeType.beveledRect) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Border Radius',
                value: state.borderRadius,
                min: 0,
                max: 30,
                onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetFloatingActionButtonConfig()),
            ),
          ],
        );
      },
    );
  }
}
