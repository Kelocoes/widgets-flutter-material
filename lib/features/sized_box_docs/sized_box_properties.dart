import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/sized_box_bloc.dart';
import 'bloc/sized_box_event.dart';
import 'bloc/sized_box_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class SizedBoxProperties extends StatelessWidget {
  const SizedBoxProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SizedBoxConfigBloc, SizedBoxConfigState>(
      builder: (context, state) {
        final bloc = context.read<SizedBoxConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Dimensions'),
            ToggleProperty(
              label: 'Specify Width',
              value: state.hasWidth,
              onChanged: (v) => bloc.add(UpdateHasWidth(v)),
            ),
            if (state.hasWidth) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Width',
                value: state.width,
                min: 20,
                max: 220,
                onChanged: (v) => bloc.add(UpdateWidth(v)),
              ),
            ],
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Specify Height',
              value: state.hasHeight,
              onChanged: (v) => bloc.add(UpdateHasHeight(v)),
            ),
            if (state.hasHeight) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Height',
                value: state.height,
                min: 20,
                max: 220,
                onChanged: (v) => bloc.add(UpdateHeight(v)),
              ),
            ],
            const SizedBox(height: 16),
            const PropertySectionHeader('Visual Helpers'),
            ToggleProperty(
              label: 'Show Debug Borders',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(UpdateShowDebugBorders(v)),
            ),
            const SizedBox(height: 16),
            ResetButton(onReset: () => bloc.add(const ResetSizedBoxConfig())),
          ],
        );
      },
    );
  }
}
