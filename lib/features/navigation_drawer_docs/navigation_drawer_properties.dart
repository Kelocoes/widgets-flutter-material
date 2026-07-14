import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/navigation_drawer_bloc.dart';
import 'bloc/navigation_drawer_event.dart';
import 'bloc/navigation_drawer_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class NavigationDrawerProperties extends StatelessWidget {
  const NavigationDrawerProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationDrawerConfigBloc, NavigationDrawerConfigState>(
      builder: (context, state) {
        final bloc = context.read<NavigationDrawerConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Controls'),
            ToggleProperty(
              label: 'Show Drawer',
              value: state.showDrawer,
              onChanged: (_) => bloc.add(const ToggleShowDrawer()),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Selected Index',
              value: state.selectedIndex.toDouble(),
              min: 0.0,
              max: 2.0,
              onChanged: (v) => bloc.add(UpdateSelectedIndex(v.toInt())),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Visual'),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0.0,
              max: 24.0,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<Color?>(
              label: 'Background',
              value: state.backgroundColor,
              items: {
                'Theme Default': null,
                'Primary Container': Theme.of(context).colorScheme.primaryContainer,
                'Secondary Container': Theme.of(context).colorScheme.secondaryContainer,
                'Dark Material': Colors.grey.shade900,
              },
              onChanged: (c) => bloc.add(UpdateBackgroundColor(c)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<Color?>(
              label: 'Shadow Color',
              value: state.shadowColor,
              items: const {
                'Transparent': null,
                'Black Shadow': Colors.black,
                'Red Highlight': Colors.red,
              },
              onChanged: (c) => bloc.add(UpdateShadowColor(c)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<Color?>(
              label: 'Surface Tint',
              value: state.surfaceTintColor,
              items: {
                'None': null,
                'Primary Tint': Theme.of(context).colorScheme.primary,
                'Secondary Tint': Theme.of(context).colorScheme.secondary,
              },
              onChanged: (c) => bloc.add(UpdateSurfaceTintColor(c)),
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
            ResetButton(onReset: () => bloc.add(const ResetNavigationDrawerConfig())),
          ],
        );
      },
    );
  }
}
