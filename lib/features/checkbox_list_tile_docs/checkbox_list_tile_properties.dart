import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/checkbox_list_tile_bloc.dart';
import 'bloc/checkbox_list_tile_event.dart';
import 'bloc/checkbox_list_tile_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class CheckboxListTileProperties extends StatelessWidget {
  const CheckboxListTileProperties({super.key});

  static const Map<String, ListTileControlAffinity> _affinityOptions = {
    'Platform': ListTileControlAffinity.platform,
    'Leading': ListTileControlAffinity.leading,
    'Trailing': ListTileControlAffinity.trailing,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckboxListTileConfigBloc, CheckboxListTileConfigState>(
      builder: (context, state) {
        final bloc = context.read<CheckboxListTileConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Title text',
              value: state.title,
              onChanged: (v) => bloc.add(UpdateTitle(v)),
            ),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Subtitle text',
              value: state.subtitle,
              onChanged: (v) => bloc.add(UpdateSubtitle(v)),
            ),
            const SizedBox(height: 16),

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
                label: 'Set Value to Null',
                value: state.value == null,
                onChanged: (v) => bloc.add(UpdateValue(v ? null : false)),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.enabled,
              onChanged: (v) => bloc.add(UpdateEnabled(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Selected',
              value: state.selected,
              onChanged: (v) => bloc.add(UpdateSelected(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Autofocus',
              value: state.autofocus,
              onChanged: (v) => bloc.add(UpdateAutofocus(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout & Colors'),
            DropdownProperty<ListTileControlAffinity>(
              label: 'Control Affinity',
              value: state.controlAffinity,
              items: _affinityOptions,
              onChanged: (v) => bloc.add(UpdateControlAffinity(v)),
            ),
            const SizedBox(height: 16),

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
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Customize Tile Color',
              value: state.tileColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateTileColor(enabled ? Colors.grey.withValues(alpha: 0.1) : null));
              },
            ),
            if (state.tileColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Tile Color',
                value: state.tileColor!,
                onChanged: (color) => bloc.add(UpdateTileColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Customize Selected Tile Color',
              value: state.selectedTileColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateSelectedTileColor(enabled ? Colors.blue.withValues(alpha: 0.15) : null));
              },
            ),
            if (state.selectedTileColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Selected Tile Color',
                value: state.selectedTileColor!,
                onChanged: (color) => bloc.add(UpdateSelectedTileColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetCheckboxListTileConfig()),
            ),
          ],
        );
      },
    );
  }
}
