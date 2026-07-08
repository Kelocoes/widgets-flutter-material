import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/card_bloc.dart';
import 'bloc/card_event.dart';
import 'bloc/card_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';

class CardProperties extends StatelessWidget {
  const CardProperties({super.key});

  static const Map<String, Clip> _clipOptions = {
    'None': Clip.none,
    'Hard Edge': Clip.hardEdge,
    'Anti Alias': Clip.antiAlias,
    'Anti Alias with Save Layer': Clip.antiAliasWithSaveLayer,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CardConfigBloc, CardConfigState>(
      builder: (context, state) {
        final bloc = context.read<CardConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Card Settings', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0,
              max: 24,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 32,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 16),

            Text('Colors', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.color,
              onChanged: (v) => bloc.add(UpdateColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Shadow Color',
              value: state.shadowColor,
              onChanged: (v) => bloc.add(UpdateShadowColor(v)),
            ),
            const SizedBox(height: 16),

            Text('Layout & Behavior', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<Clip>(
              label: 'Clip Behavior',
              value: state.clipBehavior,
              items: _clipOptions,
              onChanged: (v) => bloc.add(UpdateClipBehavior(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Margin',
              value: state.marginAll,
              min: 0,
              max: 48,
              onChanged: (v) => bloc.add(UpdateMarginAll(v)),
            ),

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetCardConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
