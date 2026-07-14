import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/drawer_bloc.dart';
import 'bloc/drawer_event.dart';
import 'bloc/drawer_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class DrawerProperties extends StatelessWidget {
  const DrawerProperties({super.key});

  static const Map<String, Clip> _clipOptions = {
    'None': Clip.none,
    'Hard Edge': Clip.hardEdge,
    'Anti Alias': Clip.antiAlias,
    'Anti Alias with Save Layer': Clip.antiAliasWithSaveLayer,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DrawerConfigBloc, DrawerConfigState>(
      builder: (context, state) {
        final bloc = context.read<DrawerConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Drawer Size & Shape'),
            SliderProperty(
              label: 'Width',
              value: state.width,
              min: 200,
              max: 320,
              onChanged: (v) => bloc.add(UpdateWidth(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 40,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Elevation & Shadow'),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0,
              max: 24,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Shadow Color',
              value: state.shadowColor,
              onChanged: (v) => bloc.add(UpdateShadowColor(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Colors & Behavior'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Surface Tint Color',
              value: state.surfaceTintColor,
              onChanged: (v) => bloc.add(UpdateSurfaceTintColor(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<Clip>(
              label: 'Clip Behavior',
              value: state.clipBehavior,
              items: _clipOptions,
              onChanged: (v) => bloc.add(UpdateClipBehavior(v)),
            ),

            ResetButton(onReset: () => bloc.add(const ResetDrawerConfig())),
          ],
        );
      },
    );
  }
}
