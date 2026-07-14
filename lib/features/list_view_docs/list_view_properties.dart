import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/list_view_bloc.dart';
import 'bloc/list_view_event.dart';
import 'bloc/list_view_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ListViewProperties extends StatelessWidget {
  const ListViewProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListViewConfigBloc, ListViewConfigState>(
      builder: (context, state) {
        final bloc = context.read<ListViewConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Layout'),
            DropdownProperty<Axis>(
              label: 'Scroll Direction',
              value: state.scrollDirection,
              items: const {
                'Vertical': Axis.vertical,
                'Horizontal': Axis.horizontal,
              },
              onChanged: (v) => bloc.add(UpdateScrollDirection(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Reverse',
              value: state.reverse,
              onChanged: (v) => bloc.add(UpdateReverse(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Shrink Wrap',
              value: state.shrinkWrap,
              onChanged: (v) => bloc.add(UpdateShrinkWrap(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Scroll & Behavior'),
            DropdownProperty<String>(
              label: 'Scroll Physics',
              value: state.physicsType,
              items: const {
                'Always Scrollable': 'AlwaysScrollableScrollPhysics',
                'Never Scrollable': 'NeverScrollableScrollPhysics',
                'Bouncing': 'BouncingScrollPhysics',
              },
              onChanged: (v) => bloc.add(UpdatePhysicsType(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Item Count',
              value: state.itemCount.toDouble(),
              min: 1,
              max: 20,
              onChanged: (v) => bloc.add(UpdateItemCount(v.round())),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Padding',
              value: state.paddingValue,
              min: 0,
              max: 32,
              onChanged: (v) => bloc.add(UpdatePaddingValue(v)),
            ),
            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetListViewConfig())),
          ],
        );
      },
    );
  }
}
