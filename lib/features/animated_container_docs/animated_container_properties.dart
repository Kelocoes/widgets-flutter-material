import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/animated_container_bloc.dart';
import 'bloc/animated_container_event.dart';
import 'bloc/animated_container_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class AnimatedContainerProperties extends StatelessWidget {
  const AnimatedContainerProperties({super.key});

  static const Map<String, String> _curveOptions = {
    'Linear': 'linear',
    'Ease In': 'easeIn',
    'Ease Out': 'easeOut',
    'Ease In Out': 'easeInOut',
    'Bounce In': 'bounceIn',
    'Bounce Out': 'bounceOut',
    'Elastic In': 'elasticIn',
    'Elastic Out': 'elasticOut',
  };

  static const Map<String, Alignment> _alignmentOptions = {
    'Top Left': Alignment.topLeft,
    'Top Center': Alignment.topCenter,
    'Top Right': Alignment.topRight,
    'Center Left': Alignment.centerLeft,
    'Center': Alignment.center,
    'Center Right': Alignment.centerRight,
    'Bottom Left': Alignment.bottomLeft,
    'Bottom Center': Alignment.bottomCenter,
    'Bottom Right': Alignment.bottomRight,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimatedContainerConfigBloc, AnimatedContainerConfigState>(
      builder: (context, state) {
        final bloc = context.read<AnimatedContainerConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Animation Settings'),
            SliderProperty(
              label: 'Duration (ms)',
              value: state.durationMs.toDouble(),
              min: 100.0,
              max: 3000.0,
              onChanged: (v) => bloc.add(UpdateDurationMs(v.toInt())),
            ),
            const SizedBox(height: 8),
            DropdownProperty<String>(
              label: 'Animation Curve',
              value: state.curveName,
              items: _curveOptions,
              onChanged: (v) => bloc.add(UpdateCurveName(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Geometry'),
            SliderProperty(
              label: 'Width',
              value: state.width,
              min: 50.0,
              max: 300.0,
              onChanged: (v) => bloc.add(UpdateWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Height',
              value: state.height,
              min: 50.0,
              max: 300.0,
              onChanged: (v) => bloc.add(UpdateHeight(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<Alignment>(
              label: 'Child Alignment',
              value: state.alignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateAlignment(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Child Padding',
              value: state.padding,
              min: 0.0,
              max: 40.0,
              onChanged: (v) => bloc.add(UpdatePadding(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Styling'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.color,
              onChanged: (color) => bloc.add(UpdateColor(color)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0.0,
              max: 100.0,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Width',
              value: state.borderWidth,
              min: 0.0,
              max: 15.0,
              onChanged: (v) => bloc.add(UpdateBorderWidth(v)),
            ),
            if (state.borderWidth > 0) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Border Color',
                value: state.borderColor,
                onChanged: (color) => bloc.add(UpdateBorderColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetAnimatedContainerConfig()),
            ),
          ],
        );
      },
    );
  }
}
