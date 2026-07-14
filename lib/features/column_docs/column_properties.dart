import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/column_bloc.dart';
import 'bloc/column_event.dart';
import 'bloc/column_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ColumnProperties extends StatelessWidget {
  const ColumnProperties({super.key});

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
    return BlocBuilder<ColumnConfigBloc, ColumnConfigState>(
      builder: (context, state) {
        final bloc = context.read<ColumnConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Alignments'),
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

            const PropertySectionHeader('Sizes & Spacing'),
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

            const PropertySectionHeader('Item Widths'),
            SliderProperty(
              label: 'Item 1 Width',
              value: state.item1Width,
              min: 20,
              max: 180,
              onChanged: (v) => bloc.add(UpdateItem1Width(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item 2 Width',
              value: state.item2Width,
              min: 20,
              max: 180,
              onChanged: (v) => bloc.add(UpdateItem2Width(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item 3 Width',
              value: state.item3Width,
              min: 20,
              max: 180,
              onChanged: (v) => bloc.add(UpdateItem3Width(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Debugging'),
            ToggleProperty(
              label: 'Show Column Debug Border',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(const ToggleDebugBorders()),
            ),

            ResetButton(onReset: () => bloc.add(const ResetColumnConfig())),
          ],
        );
      },
    );
  }
}
