import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/snack_bar_bloc.dart';
import 'bloc/snack_bar_event.dart';
import 'bloc/snack_bar_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class SnackBarProperties extends StatelessWidget {
  const SnackBarProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SnackBarConfigBloc, SnackBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<SnackBarConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content & Behavior'),
            TextFieldProperty(
              label: 'Message Text',
              value: state.message,
              onChanged: (v) => bloc.add(UpdateMessage(v)),
            ),
            const SizedBox(height: 16),
            TextFieldProperty(
              label: 'Action Label (Optional)',
              value: state.actionLabel,
              onChanged: (v) => bloc.add(UpdateActionLabel(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<SnackBarBehavior>(
              label: 'Behavior',
              value: state.behavior,
              items: const {
                'Fixed': SnackBarBehavior.fixed,
                'Floating': SnackBarBehavior.floating,
              },
              onChanged: (v) => bloc.add(UpdateBehavior(v)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Duration (Seconds)',
              value: state.durationSeconds,
              min: 1.0,
              max: 10.0,
              onChanged: (v) => bloc.add(UpdateDurationSeconds(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Styling'),
            ToggleProperty(
              label: 'Customize Background Color',
              value: state.backgroundColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateBackgroundColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.backgroundColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Background Color',
                value: state.backgroundColor!,
                onChanged: (color) => bloc.add(UpdateBackgroundColor(color)),
              ),
            ],
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Show Close Icon',
              value: state.showCloseIcon,
              onChanged: (v) => bloc.add(UpdateShowCloseIcon(v)),
            ),
            if (state.showCloseIcon) ...[
              const SizedBox(height: 16),
              ToggleProperty(
                label: 'Customize Close Icon Color',
                value: state.closeIconColor != null,
                onChanged: (enabled) {
                  bloc.add(UpdateCloseIconColor(enabled ? Colors.red : null));
                },
              ),
              if (state.closeIconColor != null) ...[
                const SizedBox(height: 8),
                ColorPickerProperty(
                  label: 'Close Icon Color',
                  value: state.closeIconColor!,
                  onChanged: (color) => bloc.add(UpdateCloseIconColor(color)),
                ),
              ],
            ],

            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetSnackBarConfig())),
          ],
        );
      },
    );
  }
}
