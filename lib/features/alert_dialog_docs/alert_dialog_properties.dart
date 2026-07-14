import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/alert_dialog_bloc.dart';
import 'bloc/alert_dialog_event.dart';
import 'bloc/alert_dialog_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class AlertDialogProperties extends StatelessWidget {
  const AlertDialogProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlertDialogConfigBloc, AlertDialogConfigState>(
      builder: (context, state) {
        final bloc = context.read<AlertDialogConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content & Layout'),
            TextFieldProperty(
              label: 'Title',
              value: state.title,
              onChanged: (v) => bloc.add(UpdateTitle(v)),
            ),
            const SizedBox(height: 16),
            TextFieldProperty(
              label: 'Content Text',
              value: state.content,
              onChanged: (v) => bloc.add(UpdateContent(v)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0.0,
              max: 24.0,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Scrollable',
              value: state.scrollable,
              onChanged: (v) => bloc.add(UpdateScrollable(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Icon & Colors'),
            ToggleProperty(
              label: 'Show Icon',
              value: state.showIcon,
              onChanged: (v) => bloc.add(UpdateShowIcon(v)),
            ),
            if (state.showIcon) ...[
              const SizedBox(height: 16),
              ToggleProperty(
                label: 'Customize Icon Color',
                value: state.iconColor != null,
                onChanged: (enabled) {
                  bloc.add(UpdateIconColor(enabled ? Colors.blue : null));
                },
              ),
              if (state.iconColor != null) ...[
                const SizedBox(height: 8),
                ColorPickerProperty(
                  label: 'Icon Color',
                  value: state.iconColor!,
                  onChanged: (color) => bloc.add(UpdateIconColor(color)),
                ),
              ],
            ],
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Customize Background Color',
              value: state.backgroundColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateBackgroundColor(enabled ? Colors.white : null));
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
            ResetButton(onReset: () => bloc.add(const ResetAlertDialogConfig())),
          ],
        );
      },
    );
  }
}
