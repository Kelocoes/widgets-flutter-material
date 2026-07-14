import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/expansion_tile_bloc.dart';
import 'bloc/expansion_tile_event.dart';
import 'bloc/expansion_tile_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ExpansionTileProperties extends StatelessWidget {
  const ExpansionTileProperties({super.key});

  static const Map<String, ListTileControlAffinity> _affinityOptions = {
    'Leading': ListTileControlAffinity.leading,
    'Trailing': ListTileControlAffinity.trailing,
    'Platform': ListTileControlAffinity.platform,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpansionTileConfigBloc, ExpansionTileConfigState>(
      builder: (context, state) {
        final bloc = context.read<ExpansionTileConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Title Text',
              value: state.title,
              onChanged: (v) => bloc.add(UpdateTitle(v)),
            ),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Subtitle Text',
              value: state.subtitle,
              onChanged: (v) => bloc.add(UpdateSubtitle(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Initially Expanded',
              value: state.initiallyExpanded,
              onChanged: (v) => bloc.add(UpdateInitiallyExpanded(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout & Style'),
            DropdownProperty<ListTileControlAffinity>(
              label: 'Control Affinity',
              value: state.controlAffinity,
              items: _affinityOptions,
              onChanged: (v) => bloc.add(UpdateControlAffinity(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Tile Padding',
              value: state.tilePadding,
              min: 0.0,
              max: 32.0,
              onChanged: (v) => bloc.add(UpdateTilePadding(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Children Padding',
              value: state.childrenPadding,
              min: 0.0,
              max: 32.0,
              onChanged: (v) => bloc.add(UpdateChildrenPadding(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Expanded Colors'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Text Color',
              value: state.textColor ?? Theme.of(context).colorScheme.primary,
              onChanged: (v) => bloc.add(UpdateTextColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Icon Color',
              value: state.iconColor ?? Theme.of(context).colorScheme.primary,
              onChanged: (v) => bloc.add(UpdateIconColor(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Collapsed Colors'),
            ColorPickerProperty(
              label: 'Collapsed Bg Color',
              value: state.collapsedBackgroundColor,
              onChanged: (v) => bloc.add(UpdateCollapsedBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Collapsed Text Color',
              value: state.collapsedTextColor ?? Theme.of(context).colorScheme.onSurface,
              onChanged: (v) => bloc.add(UpdateCollapsedTextColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Collapsed Icon Color',
              value: state.collapsedIconColor ?? Theme.of(context).colorScheme.onSurface,
              onChanged: (v) => bloc.add(UpdateCollapsedIconColor(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Debug'),
            ToggleProperty(
              label: 'Show Debug Borders',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(UpdateShowDebugBorders(v)),
            ),

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetExpansionTileConfig()),
            ),
          ],
        );
      },
    );
  }
}