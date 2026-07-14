import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/icon_button_bloc.dart';
import 'bloc/icon_button_event.dart';
import 'bloc/icon_button_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class IconButtonProperties extends StatelessWidget {
  const IconButtonProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IconButtonConfigBloc, IconButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<IconButtonConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Style & Type'),
            DropdownProperty<String>(
              label: 'Button Variant',
              value: state.buttonType,
              items: const {
                'Standard': 'Standard',
                'Filled': 'Filled',
                'Filled Tonal': 'Filled Tonal',
                'Outlined': 'Outlined',
              },
              onChanged: (v) => bloc.add(UpdateButtonType(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Icon Properties'),
            DropdownProperty<String>(
              label: 'Icon',
              value: state.selectedIcon,
              items: const {
                'Favorite': 'favorite',
                'Share': 'share',
                'Settings': 'settings',
                'Add': 'add',
              },
              onChanged: (v) => bloc.add(UpdateSelectedIcon(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Icon Size',
              value: state.iconSize,
              min: 16,
              max: 48,
              onChanged: (v) => bloc.add(UpdateIconSize(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Colors'),
            ToggleProperty(
              label: 'Customize Color',
              value: state.hasCustomColor,
              onChanged: (v) => bloc.add(UpdateHasCustomColor(v)),
            ),
            if (state.hasCustomColor) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Icon Color',
                value: state.iconColor,
                onChanged: (v) => bloc.add(UpdateIconColor(v)),
              ),
            ],
            const SizedBox(height: 16),
            const PropertySectionHeader('Interactive'),
            ToggleProperty(
              label: 'Enabled',
              value: state.isEnabled,
              onChanged: (v) => bloc.add(UpdateIsEnabled(v)),
            ),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Tooltip',
              value: state.tooltip,
              onChanged: (v) => bloc.add(UpdateTooltip(v)),
            ),
            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetIconButtonConfig())),
          ],
        );
      },
    );
  }
}
