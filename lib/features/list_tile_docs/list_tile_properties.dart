import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/list_tile_bloc.dart';
import 'bloc/list_tile_event.dart';
import 'bloc/list_tile_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ListTileProperties extends StatelessWidget {
  const ListTileProperties({super.key});

  static const Map<String, ListTileTitleAlignment> _alignmentOptions = {
    'Three Line': ListTileTitleAlignment.threeLine,
    'Title Height': ListTileTitleAlignment.titleHeight,
    'Top': ListTileTitleAlignment.top,
    'Center': ListTileTitleAlignment.center,
    'Bottom': ListTileTitleAlignment.bottom,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListTileConfigBloc, ListTileConfigState>(
      builder: (context, state) {
        final bloc = context.read<ListTileConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Layout & Structure'),
            ToggleProperty(
              label: 'Three Line',
              value: state.isThreeLine,
              onChanged: (v) => bloc.add(UpdateIsThreeLine(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Dense Layout',
              value: state.dense,
              onChanged: (v) => bloc.add(UpdateDense(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Enabled',
              value: state.enabled,
              onChanged: (v) => bloc.add(UpdateEnabled(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Selected State',
              value: state.selected,
              onChanged: (v) => bloc.add(UpdateSelected(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Debug Borders',
              value: state.showDebugBorders,
              onChanged: (v) => bloc.add(UpdateShowDebugBorders(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Sizes & Spacings'),
            SliderProperty(
              label: 'Horizontal Title Gap',
              value: state.horizontalTitleGap,
              min: 0,
              max: 40,
              onChanged: (v) => bloc.add(UpdateHorizontalTitleGap(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Min Vertical Padding',
              value: state.minVerticalPadding,
              min: 0,
              max: 30,
              onChanged: (v) => bloc.add(UpdateMinVerticalPadding(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Min Leading Width',
              value: state.minLeadingWidth,
              min: 0,
              max: 60,
              onChanged: (v) => bloc.add(UpdateMinLeadingWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 24,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<ListTileTitleAlignment>(
              label: 'Title Alignment',
              value: state.titleAlignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateTitleAlignment(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Colors'),
            ColorPickerProperty(
              label: 'Tile Background Color',
              value: state.tileColor,
              onChanged: (v) => bloc.add(UpdateTileColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Selected Tile Color',
              value: state.selectedTileColor,
              onChanged: (v) => bloc.add(UpdateSelectedTileColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Text Color',
              value: state.textColor,
              onChanged: (v) => bloc.add(UpdateTextColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Icon Color',
              value: state.iconColor,
              onChanged: (v) => bloc.add(UpdateIconColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Selected State Color',
              value: state.selectedColor,
              onChanged: (v) => bloc.add(UpdateSelectedColor(v)),
            ),

            ResetButton(onReset: () => bloc.add(const ResetListTileConfig())),
          ],
        );
      },
    );
  }
}
