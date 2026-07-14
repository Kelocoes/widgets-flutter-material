import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/navigation_rail_bloc.dart';
import 'bloc/navigation_rail_event.dart';
import 'bloc/navigation_rail_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class NavigationRailProperties extends StatelessWidget {
  const NavigationRailProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationRailConfigBloc, NavigationRailConfigState>(
      builder: (context, state) {
        final bloc = context.read<NavigationRailConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Layout & Behavior'),
            ToggleProperty(
              label: 'Extended (Show Labels beside Icons)',
              value: state.extended,
              onChanged: (val) => bloc.add(UpdateExtended(val)),
            ),
            const SizedBox(height: 16),

            if (!state.extended) ...[
              DropdownProperty<NavigationRailLabelType>(
                label: 'Label Type',
                value: state.labelType,
                items: const {
                  'All': NavigationRailLabelType.all,
                  'Selected Only': NavigationRailLabelType.selected,
                  'None': NavigationRailLabelType.none,
                },
                onChanged: (val) => bloc.add(UpdateLabelType(val)),
              ),
              const SizedBox(height: 16),
            ] else ...[
              Text(
                'Label Type is set to None (locked when Extended is active)',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.orange),
              ),
              const SizedBox(height: 16),
            ],

            DropdownProperty<double>(
              label: 'Vertical Alignment',
              value: state.groupAlignment,
              items: const {
                'Top': -1.0,
                'Center': 0.0,
                'Bottom': 1.0,
              },
              onChanged: (val) => bloc.add(UpdateGroupAlignment(val)),
            ),
            const SizedBox(height: 16),

            // Elevation
            ToggleProperty(
              label: 'Customize Elevation',
              value: state.elevation != null,
              onChanged: (enabled) {
                bloc.add(UpdateElevation(enabled ? 1.0 : null));
              },
            ),
            if (state.elevation != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Elevation',
                value: state.elevation!,
                min: 0.0,
                max: 16.0,
                onChanged: (val) => bloc.add(UpdateElevation(val)),
              ),
            ],
            const SizedBox(height: 16),

            // Min Width
            ToggleProperty(
              label: 'Customize Min Width',
              value: state.minWidth != null,
              onChanged: (enabled) {
                bloc.add(UpdateMinWidth(enabled ? 72.0 : null));
              },
            ),
            if (state.minWidth != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Min Width',
                value: state.minWidth!,
                min: 50.0,
                max: 120.0,
                onChanged: (val) => bloc.add(UpdateMinWidth(val)),
              ),
            ],
            const SizedBox(height: 16),

            // Min Extended Width
            if (state.extended) ...[
              ToggleProperty(
                label: 'Customize Min Extended Width',
                value: state.minExtendedWidth != null,
                onChanged: (enabled) {
                  bloc.add(UpdateMinExtendedWidth(enabled ? 256.0 : null));
                },
              ),
              if (state.minExtendedWidth != null) ...[
                const SizedBox(height: 8),
                SliderProperty(
                  label: 'Min Extended Width',
                  value: state.minExtendedWidth!,
                  min: 150.0,
                  max: 350.0,
                  onChanged: (val) => bloc.add(UpdateMinExtendedWidth(val)),
                ),
              ],
              const SizedBox(height: 16),
            ],

            const PropertySectionHeader('Custom Colors'),

            // Background Color
            ToggleProperty(
              label: 'Customize Background Color',
              value: state.backgroundColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateBackgroundColor(enabled ? Colors.teal[50] : null));
              },
            ),
            if (state.backgroundColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Background Color',
                value: state.backgroundColor!,
                onChanged: (color) => bloc.add(UpdateBackgroundColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            // Indicator Color
            ToggleProperty(
              label: 'Customize Indicator Color',
              value: state.indicatorColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateIndicatorColor(enabled ? Colors.teal[200] : null));
              },
            ),
            if (state.indicatorColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Indicator Color',
                value: state.indicatorColor!,
                onChanged: (color) => bloc.add(UpdateIndicatorColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetNavigationRailConfig()),
            ),
          ],
        );
      },
    );
  }
}
