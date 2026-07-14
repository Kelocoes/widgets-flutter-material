import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import 'bloc/search_bar_bloc.dart';
import 'bloc/search_bar_event.dart';
import 'bloc/search_bar_state.dart';

class SearchBarProperties extends StatelessWidget {
  const SearchBarProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBarConfigBloc, SearchBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<SearchBarConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Hint Text',
              value: state.hintText,
              onChanged: (val) => bloc.add(UpdateHintText(val)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Structure'),
            ToggleProperty(
              label: 'Show Leading Icon',
              value: state.showLeading,
              onChanged: (val) => bloc.add(UpdateShowLeading(val)),
            ),
            const SizedBox(height: 16),
            ToggleProperty(
              label: 'Show Trailing Icon',
              value: state.showTrailing,
              onChanged: (val) => bloc.add(UpdateShowTrailing(val)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Horizontal Padding',
              value: state.paddingDouble,
              min: 0,
              max: 32,
              onChanged: (val) => bloc.add(UpdatePaddingDouble(val)),
            ),
            const SizedBox(height: 16),
            const PropertySectionHeader('Appearance'),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0,
              max: 12,
              onChanged: (val) => bloc.add(UpdateElevation(val)),
            ),
            const SizedBox(height: 16),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor ?? Colors.white,
              onChanged: (color) => bloc.add(UpdateBackgroundColor(color)),
            ),
            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetSearchBarConfig()),
            ),
          ],
        );
      },
    );
  }
}
