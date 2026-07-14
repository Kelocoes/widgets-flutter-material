import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/box_decoration_bloc.dart';
import 'bloc/box_decoration_event.dart';
import 'bloc/box_decoration_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class BoxDecorationProperties extends StatelessWidget {
  const BoxDecorationProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BoxDecorationConfigBloc, BoxDecorationConfigState>(
      builder: (context, state) {
        final bloc = context.read<BoxDecorationConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Basic'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.color,
              onChanged: (c) => bloc.add(UpdateColor(c)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<BoxShape>(
              label: 'Shape',
              value: state.shape,
              items: const {
                'Rectangle': BoxShape.rectangle,
                'Circle': BoxShape.circle,
              },
              onChanged: (v) => bloc.add(UpdateShape(v)),
            ),
            const SizedBox(height: 16),
            if (state.shape == BoxShape.rectangle) ...[
              SliderProperty(
                label: 'Border Radius',
                value: state.borderRadius,
                min: 0.0,
                max: 100.0,
                onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
              ),
              const SizedBox(height: 16),
            ],

            const PropertySectionHeader('Border'),
            SliderProperty(
              label: 'Border Width',
              value: state.borderWidth,
              min: 0.0,
              max: 20.0,
              onChanged: (v) => bloc.add(UpdateBorderWidth(v)),
            ),
            const SizedBox(height: 16),
            if (state.borderWidth > 0) ...[
              ColorPickerProperty(
                label: 'Border Color',
                value: state.borderColor,
                onChanged: (c) => bloc.add(UpdateBorderColor(c)),
              ),
              const SizedBox(height: 16),
              DropdownProperty<BorderStyle>(
                label: 'Border Style',
                value: state.borderStyle,
                items: const {
                  'Solid': BorderStyle.solid,
                  'None': BorderStyle.none,
                },
                onChanged: (v) => bloc.add(UpdateBorderStyle(v)),
              ),
              const SizedBox(height: 16),
            ],

            const PropertySectionHeader('Box Shadow'),
            ToggleProperty(
              label: 'Enable Shadow',
              value: state.boxShadowEnabled,
              onChanged: (v) => bloc.add(UpdateBoxShadowEnabled(v)),
            ),
            const SizedBox(height: 16),
            if (state.boxShadowEnabled) ...[
              ColorPickerProperty(
                label: 'Shadow Color',
                value: state.boxShadowColor,
                onChanged: (c) => bloc.add(UpdateBoxShadowColor(c)),
              ),
              const SizedBox(height: 16),
              SliderProperty(
                label: 'Blur Radius',
                value: state.boxShadowBlurRadius,
                min: 0.0,
                max: 50.0,
                onChanged: (v) => bloc.add(UpdateBoxShadowBlurRadius(v)),
              ),
              const SizedBox(height: 16),
              SliderProperty(
                label: 'Spread Radius',
                value: state.boxShadowSpreadRadius,
                min: -20.0,
                max: 20.0,
                onChanged: (v) => bloc.add(UpdateBoxShadowSpreadRadius(v)),
              ),
              const SizedBox(height: 16),
              SliderProperty(
                label: 'Offset X',
                value: state.boxShadowOffsetX,
                min: -30.0,
                max: 30.0,
                onChanged: (v) => bloc.add(UpdateBoxShadowOffsetX(v)),
              ),
              const SizedBox(height: 16),
              SliderProperty(
                label: 'Offset Y',
                value: state.boxShadowOffsetY,
                min: -30.0,
                max: 30.0,
                onChanged: (v) => bloc.add(UpdateBoxShadowOffsetY(v)),
              ),
              const SizedBox(height: 16),
            ],
            ResetButton(onReset: () => bloc.add(const ResetBoxDecorationConfig())),
          ],
        );
      },
    );
  }
}
