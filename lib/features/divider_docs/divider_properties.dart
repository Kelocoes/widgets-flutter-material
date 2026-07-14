import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/divider_bloc.dart';
import 'bloc/divider_event.dart';
import 'bloc/divider_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class DividerProperties extends StatelessWidget {
  const DividerProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DividerConfigBloc, DividerConfigState>(
      builder: (context, state) {
        final bloc = context.read<DividerConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Dimensions'),
            ToggleProperty(
              label: 'Customize Height',
              value: state.height != null,
              onChanged: (enabled) {
                bloc.add(UpdateHeight(enabled ? 16.0 : null));
              },
            ),
            if (state.height != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Height',
                value: state.height!,
                min: 0.0,
                max: 100.0,
                onChanged: (v) => bloc.add(UpdateHeight(v)),
              ),
            ],
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Customize Thickness',
              value: state.thickness != null,
              onChanged: (enabled) {
                bloc.add(UpdateThickness(enabled ? 1.0 : null));
              },
            ),
            if (state.thickness != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Thickness',
                value: state.thickness!,
                min: 0.0,
                max: 20.0,
                onChanged: (v) => bloc.add(UpdateThickness(v)),
              ),
            ],
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Customize Indent',
              value: state.indent != null,
              onChanged: (enabled) {
                bloc.add(UpdateIndent(enabled ? 16.0 : null));
              },
            ),
            if (state.indent != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Indent',
                value: state.indent!,
                min: 0.0,
                max: 100.0,
                onChanged: (v) => bloc.add(UpdateIndent(v)),
              ),
            ],
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Customize End Indent',
              value: state.endIndent != null,
              onChanged: (enabled) {
                bloc.add(UpdateEndIndent(enabled ? 16.0 : null));
              },
            ),
            if (state.endIndent != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'End Indent',
                value: state.endIndent!,
                min: 0.0,
                max: 100.0,
                onChanged: (v) => bloc.add(UpdateEndIndent(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Color'),
            ToggleProperty(
              label: 'Customize Color',
              value: state.color != null,
              onChanged: (enabled) {
                bloc.add(UpdateColor(enabled ? Colors.grey : null));
              },
            ),
            if (state.color != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Color',
                value: state.color!,
                onChanged: (color) => bloc.add(UpdateColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetDividerConfig()),
            ),
          ],
        );
      },
    );
  }
}
