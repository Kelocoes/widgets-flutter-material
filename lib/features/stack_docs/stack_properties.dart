import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/stack_bloc.dart';
import 'bloc/stack_event.dart';
import 'bloc/stack_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class StackProperties extends StatelessWidget {
  const StackProperties({super.key});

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

  static const Map<String, StackFit> _fitOptions = {
    'Loose': StackFit.loose,
    'Expand': StackFit.expand,
    'Passthrough': StackFit.passthrough,
  };

  static const Map<String, Clip> _clipOptions = {
    'None': Clip.none,
    'Hard Edge': Clip.hardEdge,
    'Anti Alias': Clip.antiAlias,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StackConfigBloc, StackConfigState>(
      builder: (context, state) {
        final bloc = context.read<StackConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Stack Configuration'),
            DropdownProperty<Alignment>(
              label: 'Alignment (Non-Positioned)',
              value: state.alignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateAlignment(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<StackFit>(
              label: 'Stack Fit',
              value: state.fit,
              items: _fitOptions,
              onChanged: (v) => bloc.add(UpdateFit(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<Clip>(
              label: 'Clip Behavior',
              value: state.clipBehavior,
              items: _clipOptions,
              onChanged: (v) => bloc.add(UpdateClipBehavior(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Positioned Child Coordinates'),
            SliderProperty(
              label: 'Top Offset',
              value: state.positionedTop,
              min: -40,
              max: 180,
              onChanged: (v) => bloc.add(UpdatePositionedTop(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Left Offset',
              value: state.positionedLeft,
              min: -40,
              max: 180,
              onChanged: (v) => bloc.add(UpdatePositionedLeft(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Width',
              value: state.positionedWidth,
              min: 20,
              max: 150,
              onChanged: (v) => bloc.add(UpdatePositionedWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Height',
              value: state.positionedHeight,
              min: 20,
              max: 150,
              onChanged: (v) => bloc.add(UpdatePositionedHeight(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Debugging'),
            ToggleProperty(
              label: 'Show Stack Debug Border',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(const ToggleDebugBorders()),
            ),

            ResetButton(onReset: () => bloc.add(const ResetStackConfig())),
          ],
        );
      },
    );
  }
}
