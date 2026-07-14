import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/draggable_bloc.dart';
import 'bloc/draggable_event.dart';
import 'bloc/draggable_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class DraggableProperties extends StatelessWidget {
  const DraggableProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DraggableConfigBloc, DraggableConfigState>(
      builder: (context, state) {
        final bloc = context.read<DraggableConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Constraints'),
            DropdownProperty<Axis?>(
              label: 'Drag Axis',
              value: state.axis,
              items: const {
                'Any': null,
                'Horizontal': Axis.horizontal,
                'Vertical': Axis.vertical,
              },
              onChanged: (v) => bloc.add(UpdateAxis(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<int>(
              label: 'Max Simultaneous Drags',
              value: state.maxSimultaneousDrags,
              items: const {
                'Disabled (0)': 0,
                'Enabled (1)': 1,
              },
              onChanged: (v) => bloc.add(UpdateMaxSimultaneousDrags(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Feedback Styling'),
            SliderProperty(
              label: 'Feedback Opacity',
              value: state.feedbackOpacity,
              min: 0.1,
              max: 1.0,
              onChanged: (v) => bloc.add(UpdateFeedbackOpacity(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<DragAnchorStrategyType>(
              label: 'Drag Anchor Strategy',
              value: state.dragAnchorStrategy,
              items: const {
                'Child (Default)': DragAnchorStrategyType.child,
                'Pointer': DragAnchorStrategyType.pointer,
              },
              onChanged: (v) => bloc.add(UpdateDragAnchorStrategy(v)),
            ),

            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetDraggableConfig()),
            ),
          ],
        );
      },
    );
  }
}
