import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/row_bloc.dart';
import 'bloc/row_event.dart';
import 'bloc/row_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';

class RowProperties extends StatelessWidget {
  const RowProperties({super.key});

  static const Map<String, MainAxisAlignment> _mainAxisOptions = {
    'Start': MainAxisAlignment.start,
    'End': MainAxisAlignment.end,
    'Center': MainAxisAlignment.center,
    'Space Between': MainAxisAlignment.spaceBetween,
    'Space Around': MainAxisAlignment.spaceAround,
    'Space Evenly': MainAxisAlignment.spaceEvenly,
  };

  static const Map<String, CrossAxisAlignment> _crossAxisOptions = {
    'Start': CrossAxisAlignment.start,
    'End': CrossAxisAlignment.end,
    'Center': CrossAxisAlignment.center,
    'Stretch': CrossAxisAlignment.stretch,
  };

  static const Map<String, MainAxisSize> _sizeOptions = {
    'Max': MainAxisSize.max,
    'Min': MainAxisSize.min,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RowConfigBloc, RowConfigState>(
      builder: (context, state) {
        final bloc = context.read<RowConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Alignments', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<MainAxisAlignment>(
              label: 'Main Axis Alignment',
              value: state.mainAxisAlignment,
              items: _mainAxisOptions,
              onChanged: (v) => bloc.add(UpdateMainAxisAlignment(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<CrossAxisAlignment>(
              label: 'Cross Axis Alignment',
              value: state.crossAxisAlignment,
              items: _crossAxisOptions,
              onChanged: (v) => bloc.add(UpdateCrossAxisAlignment(v)),
            ),
            const SizedBox(height: 16),

            Text('Sizes & Spacing', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<MainAxisSize>(
              label: 'Main Axis Size',
              value: state.mainAxisSize,
              items: _sizeOptions,
              onChanged: (v) => bloc.add(UpdateMainAxisSize(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item Spacing (Gap)',
              value: state.spacing,
              min: 0,
              max: 50,
              onChanged: (v) => bloc.add(UpdateSpacing(v)),
            ),
            const SizedBox(height: 16),

            Text('Item Heights', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item 1 Height',
              value: state.item1Height,
              min: 20,
              max: 180,
              onChanged: (v) => bloc.add(UpdateItem1Height(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item 2 Height',
              value: state.item2Height,
              min: 20,
              max: 180,
              onChanged: (v) => bloc.add(UpdateItem2Height(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item 3 Height',
              value: state.item3Height,
              min: 20,
              max: 180,
              onChanged: (v) => bloc.add(UpdateItem3Height(v)),
            ),
            const SizedBox(height: 16),

            Text('Debugging', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Row Debug Border',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(const ToggleDebugBorders()),
            ),

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetRowConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
