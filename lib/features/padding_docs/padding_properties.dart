import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/padding_bloc.dart';
import 'bloc/padding_event.dart';
import 'bloc/padding_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class PaddingProperties extends StatelessWidget {
  const PaddingProperties({super.key});

  static const Map<String, String> _typeOptions = {
    'All': 'all',
    'Symmetric': 'symmetric',
    'Only': 'only',
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaddingConfigBloc, PaddingConfigState>(
      builder: (context, state) {
        final bloc = context.read<PaddingConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Padding Type'),
            DropdownProperty<String>(
              label: 'EdgeInsets Type',
              value: state.paddingType,
              items: _typeOptions,
              onChanged: (v) => bloc.add(UpdatePaddingType(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Offsets'),
            if (state.paddingType == 'all') ...[
              SliderProperty(
                label: 'All Directions',
                value: state.paddingAll,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingAll(v)),
              ),
            ] else if (state.paddingType == 'symmetric') ...[
              SliderProperty(
                label: 'Horizontal',
                value: state.paddingHorizontal,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingHorizontal(v)),
              ),
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Vertical',
                value: state.paddingVertical,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingVertical(v)),
              ),
            ] else if (state.paddingType == 'only') ...[
              SliderProperty(
                label: 'Left',
                value: state.paddingLeft,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingLeft(v)),
              ),
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Top',
                value: state.paddingTop,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingTop(v)),
              ),
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Right',
                value: state.paddingRight,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingRight(v)),
              ),
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Bottom',
                value: state.paddingBottom,
                min: 0,
                max: 100,
                onChanged: (v) => bloc.add(UpdatePaddingBottom(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Debugging'),
            ToggleProperty(
              label: 'Show Debug Borders',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(const ToggleDebugBorders()),
            ),

            ResetButton(onReset: () => bloc.add(const ResetPaddingConfig())),
          ],
        );
      },
    );
  }
}
