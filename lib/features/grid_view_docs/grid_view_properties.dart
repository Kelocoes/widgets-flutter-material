import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import 'bloc/grid_view_bloc.dart';
import 'bloc/grid_view_event.dart';
import 'bloc/grid_view_state.dart';

class GridViewProperties extends StatelessWidget {
  const GridViewProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GridViewConfigBloc, GridViewConfigState>(
      builder: (context, state) {
        final bloc = context.read<GridViewConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Grid Structure'),
            SliderProperty(
              label: 'Cross Axis Count',
              value: state.crossAxisCount.toDouble(),
              min: 1,
              max: 5,
              onChanged: (val) => bloc.add(UpdateCrossAxisCount(val.toInt())),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Child Aspect Ratio',
              value: state.childAspectRatio,
              min: 0.5,
              max: 2.0,
              onChanged: (val) => bloc.add(UpdateChildAspectRatio(val)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Spacing'),
            SliderProperty(
              label: 'Main Axis Spacing',
              value: state.mainAxisSpacing,
              min: 0,
              max: 40,
              onChanged: (val) => bloc.add(UpdateMainAxisSpacing(val)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Cross Axis Spacing',
              value: state.crossAxisSpacing,
              min: 0,
              max: 40,
              onChanged: (val) => bloc.add(UpdateCrossAxisSpacing(val)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Layout & Scroll'),
            DropdownProperty<Axis>(
              label: 'Scroll Direction',
              value: state.scrollDirection,
              items: const {
                'Vertical': Axis.vertical,
                'Horizontal': Axis.horizontal,
              },
              onChanged: (val) => bloc.add(UpdateScrollDirection(val)),
            ),
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Reverse',
              value: state.reverse,
              onChanged: (val) => bloc.add(UpdateReverse(val)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Debug helpers'),
            ToggleProperty(
              label: 'Show Debug Borders',
              value: state.showDebugBorders,
              onChanged: (val) => bloc.add(UpdateShowDebugBorders(val)),
            ),
            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetGridViewConfig()),
            ),
          ],
        );
      },
    );
  }
}
