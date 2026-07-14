import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/wrap_bloc.dart';
import 'bloc/wrap_event.dart';
import 'bloc/wrap_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class WrapProperties extends StatelessWidget {
  const WrapProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WrapConfigBloc, WrapConfigState>(
      builder: (context, state) {
        final bloc = context.read<WrapConfigBloc>();

        final alignments = const {
          'Start': WrapAlignment.start,
          'End': WrapAlignment.end,
          'Center': WrapAlignment.center,
          'Space Between': WrapAlignment.spaceBetween,
          'Space Around': WrapAlignment.spaceAround,
          'Space Evenly': WrapAlignment.spaceEvenly,
        };

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Layout Direction'),
            DropdownProperty<Axis>(
              label: 'Direction',
              value: state.direction,
              items: const {
                'Horizontal': Axis.horizontal,
                'Vertical': Axis.vertical,
              },
              onChanged: (v) => bloc.add(UpdateDirection(v)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Child Count',
              value: state.childCount.toDouble(),
              min: 1.0,
              max: 12.0,
              onChanged: (v) => bloc.add(UpdateChildCount(v.toInt())),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Spacing'),
            SliderProperty(
              label: 'Spacing (main axis)',
              value: state.spacing,
              min: 0.0,
              max: 40.0,
              onChanged: (v) => bloc.add(UpdateSpacing(v)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Run Spacing (cross axis)',
              value: state.runSpacing,
              min: 0.0,
              max: 40.0,
              onChanged: (v) => bloc.add(UpdateRunSpacing(v)),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Alignment'),
            DropdownProperty<WrapAlignment>(
              label: 'Alignment',
              value: state.alignment,
              items: alignments,
              onChanged: (v) => bloc.add(UpdateAlignment(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<WrapAlignment>(
              label: 'Run Alignment',
              value: state.runAlignment,
              items: alignments,
              onChanged: (v) => bloc.add(UpdateRunAlignment(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<WrapCrossAlignment>(
              label: 'Cross Axis Alignment',
              value: state.crossAxisAlignment,
              items: const {
                'Start': WrapCrossAlignment.start,
                'End': WrapCrossAlignment.end,
                'Center': WrapCrossAlignment.center,
              },
              onChanged: (v) => bloc.add(UpdateCrossAxisAlignment(v)),
            ),
            const SizedBox(height: 24),
            ResetButton(onReset: () => bloc.add(const ResetWrapConfig())),
          ],
        );
      },
    );
  }
}