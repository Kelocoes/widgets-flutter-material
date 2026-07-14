import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/bottom_app_bar_bloc.dart';
import 'bloc/bottom_app_bar_event.dart';
import 'bloc/bottom_app_bar_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';

import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class BottomAppBarProperties extends StatelessWidget {
  const BottomAppBarProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomAppBarConfigBloc, BottomAppBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<BottomAppBarConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Style'),
            DropdownProperty<Color?>(
              label: 'Background',
              value: state.color,
              items: {
                'Theme Default': null,
                'Primary Container': Theme.of(context).colorScheme.primaryContainer,
                'Secondary Container': Theme.of(context).colorScheme.secondaryContainer,
                'Custom Red': Colors.red.shade900,
                'Custom Green': Colors.green.shade900,
              },
              onChanged: (c) => bloc.add(UpdateColor(c)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0.0,
              max: 20.0,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Height',
              value: state.height,
              min: 50.0,
              max: 120.0,
              onChanged: (v) => bloc.add(UpdateHeight(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<Clip>(
              label: 'Clip Behavior',
              value: state.clipBehavior,
              items: const {
                'None': Clip.none,
                'Anti-Alias': Clip.antiAlias,
                'Hard Edge': Clip.hardEdge,
              },
              onChanged: (v) => bloc.add(UpdateClipBehavior(v)),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('FAB Integration'),
            ToggleProperty(
              label: 'Show FAB',
              value: state.showFab,
              onChanged: (v) => bloc.add(UpdateShowFab(v)),
            ),
            const SizedBox(height: 16),
            if (state.showFab) ...[
              ToggleProperty(
                label: 'Circular Notch',
                value: state.hasNotch,
                onChanged: (v) => bloc.add(UpdateHasNotch(v)),
              ),
              const SizedBox(height: 16),
              if (state.hasNotch) ...[
                SliderProperty(
                  label: 'Notch Margin',
                  value: state.notchMargin,
                  min: 0.0,
                  max: 16.0,
                  onChanged: (v) => bloc.add(UpdateNotchMargin(v)),
                ),
                const SizedBox(height: 16),
              ],
            ],
            ResetButton(onReset: () => bloc.add(const ResetBottomAppBarConfig())),
          ],
        );
      },
    );
  }
}
