import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/expanded_bloc.dart';
import 'bloc/expanded_event.dart';
import 'bloc/expanded_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ExpandedProperties extends StatelessWidget {
  const ExpandedProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpandedConfigBloc, ExpandedConfigState>(
      builder: (context, state) {
        final bloc = context.read<ExpandedConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Type selection'),
            ToggleProperty(
              label: 'Use Flexible instead of Expanded',
              value: state.isFlexible,
              onChanged: (v) => bloc.add(UpdateIsFlexible(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Target properties'),
            SliderProperty(
              label: 'Flex Value',
              value: state.flex.toDouble(),
              min: 1,
              max: 5,
              onChanged: (v) => bloc.add(UpdateFlex(v.round())),
            ),
            if (state.isFlexible) ...[
              const SizedBox(height: 8),
              DropdownProperty<FlexFit>(
                label: 'Fit (Flexible only)',
                value: state.fit,
                items: const {
                  'Loose': FlexFit.loose,
                  'Tight': FlexFit.tight,
                },
                onChanged: (v) => bloc.add(UpdateFit(v)),
              ),
            ],
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Child Intrinsic Width',
              value: state.childIntrinsicWidth,
              min: 40,
              max: 180,
              onChanged: (v) => bloc.add(UpdateChildIntrinsicWidth(v)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Sibling properties'),
            SliderProperty(
              label: 'Right Sibling Flex',
              value: state.child3Flex.toDouble(),
              min: 1,
              max: 5,
              onChanged: (v) => bloc.add(UpdateChild3Flex(v.round())),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Visual Helpers'),
            ToggleProperty(
              label: 'Show Debug Borders',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(UpdateShowDebugBorders(v)),
            ),
            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetExpandedConfig())),
          ],
        );
      },
    );
  }
}
