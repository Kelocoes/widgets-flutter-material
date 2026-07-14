import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/animated_list_bloc.dart';
import 'bloc/animated_list_event.dart';
import 'bloc/animated_list_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class AnimatedListProperties extends StatelessWidget {
  const AnimatedListProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimatedListConfigBloc, AnimatedListConfigState>(
      builder: (context, state) {
        final bloc = context.read<AnimatedListConfigBloc>();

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
              label: 'Reverse Scrolling',
              value: state.reverse,
              onChanged: (v) => bloc.add(UpdateReverse(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Animation'),
            SliderProperty(
              label: 'Duration (ms)',
              value: state.animationDurationMs.toDouble(),
              min: 100.0,
              max: 2000.0,
              onChanged: (v) => bloc.add(UpdateAnimationDuration(v.toInt())),
            ),

            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetAnimatedListConfig()),
            ),
          ],
        );
      },
    );
  }
}
