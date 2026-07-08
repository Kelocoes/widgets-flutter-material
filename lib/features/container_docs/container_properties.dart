import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/container_bloc.dart';
import 'bloc/container_event.dart';
import 'bloc/container_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';

class ContainerProperties extends StatelessWidget {
  const ContainerProperties({super.key});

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
    return BlocBuilder<ContainerConfigBloc, ContainerConfigState>(
      builder: (context, state) {
        final bloc = context.read<ContainerConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Dimensions', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Width',
              value: state.width,
              min: 50,
              max: 300,
              onChanged: (v) => bloc.add(UpdateWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Height',
              value: state.height,
              min: 50,
              max: 300,
              onChanged: (v) => bloc.add(UpdateHeight(v)),
            ),
            const SizedBox(height: 16),

            Text('Appearance', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Color',
              value: state.color,
              onChanged: (v) => bloc.add(UpdateColor(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 100,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 16),

            Text('Spacing', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Padding',
              value: state.paddingAll,
              min: 0,
              max: 50,
              onChanged: (v) => bloc.add(UpdatePaddingAll(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Margin',
              value: state.marginAll,
              min: 0,
              max: 50,
              onChanged: (v) => bloc.add(UpdateMarginAll(v)),
            ),
            const SizedBox(height: 16),

            Text('Alignment & Child', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<Alignment>(
              label: 'Alignment',
              value: state.alignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateAlignment(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Child Text',
              value: state.showChild,
              onChanged: (v) => bloc.add(const ToggleShowChild()),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Debug Spacing Borders',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(const ToggleDebugBorders()),
            ),

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetContainerConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
