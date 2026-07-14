import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/popup_menu_button_bloc.dart';
import 'bloc/popup_menu_button_event.dart';
import 'bloc/popup_menu_button_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class PopupMenuButtonProperties extends StatelessWidget {
  const PopupMenuButtonProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopupMenuButtonConfigBloc, PopupMenuButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<PopupMenuButtonConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('General'),
            ToggleProperty(
              label: 'Enabled',
              value: state.enabled,
              onChanged: (v) => bloc.add(UpdateEnabled(v)),
            ),
            const SizedBox(height: 16),
            TextFieldProperty(
              label: 'Tooltip',
              value: state.tooltip,
              onChanged: (v) => bloc.add(UpdateTooltip(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<String>(
              label: 'Icon Type',
              value: state.iconType,
              items: const {
                'Default (3 dots)': 'default',
                'Settings Icon': 'settings',
                'Info Icon': 'info',
              },
              onChanged: (v) => bloc.add(UpdateIconType(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<PopupMenuPosition>(
              label: 'Menu Position',
              value: state.position,
              items: const {
                'Over': PopupMenuPosition.over,
                'Under': PopupMenuPosition.under,
              },
              onChanged: (v) => bloc.add(UpdatePosition(v)),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Appearance'),
            ToggleProperty(
              label: 'Customize Elevation',
              value: state.elevation != null,
              onChanged: (enabled) {
                bloc.add(UpdateElevation(enabled ? 8.0 : null));
              },
            ),
            if (state.elevation != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Elevation',
                value: state.elevation!,
                min: 0.0,
                max: 24.0,
                onChanged: (v) => bloc.add(UpdateElevation(v)),
              ),
            ],
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Customize Background Color',
              value: state.color != null,
              onChanged: (enabled) {
                bloc.add(UpdateColor(enabled ? Colors.grey[900] : null));
              },
            ),
            if (state.color != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Background Color',
                value: state.color!,
                onChanged: (color) => bloc.add(UpdateColor(color)),
              ),
            ],
            const SizedBox(height: 24),
            ResetButton(onReset: () => bloc.add(const ResetPopupMenuButtonConfig())),
          ],
        );
      },
    );
  }
}