import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/navigation_bar_bloc.dart';
import 'bloc/navigation_bar_event.dart';
import 'bloc/navigation_bar_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class NavigationBarProperties extends StatelessWidget {
  const NavigationBarProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBarConfigBloc, NavigationBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<NavigationBarConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Layout & Behavior'),
            DropdownProperty<NavigationDestinationLabelBehavior>(
              label: 'Label Behavior',
              value: state.labelBehavior,
              items: const {
                'Always Show': NavigationDestinationLabelBehavior.alwaysShow,
                'Always Hide': NavigationDestinationLabelBehavior.alwaysHide,
                'Only Show Selected': NavigationDestinationLabelBehavior.onlyShowSelected,
              },
              onChanged: (val) => bloc.add(UpdateLabelBehavior(val)),
            ),
            const SizedBox(height: 16),

            // Height
            ToggleProperty(
              label: 'Customize Height',
              value: state.height != null,
              onChanged: (enabled) {
                bloc.add(UpdateHeight(enabled ? 80.0 : null));
              },
            ),
            if (state.height != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Height',
                value: state.height!,
                min: 50.0,
                max: 150.0,
                onChanged: (val) => bloc.add(UpdateHeight(val)),
              ),
            ],
            const SizedBox(height: 16),

            // Elevation
            ToggleProperty(
              label: 'Customize Elevation',
              value: state.elevation != null,
              onChanged: (enabled) {
                bloc.add(UpdateElevation(enabled ? 3.0 : null));
              },
            ),
            if (state.elevation != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Elevation',
                value: state.elevation!,
                min: 0.0,
                max: 20.0,
                onChanged: (val) => bloc.add(UpdateElevation(val)),
              ),
            ],
            const SizedBox(height: 16),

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
              onReset: () => bloc.add(const ResetNavigationBarConfig()),
            ),
          ],
        );
      },
    );
  }
}
