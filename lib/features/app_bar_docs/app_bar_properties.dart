import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/app_bar_bloc.dart';
import 'bloc/app_bar_event.dart';
import 'bloc/app_bar_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class AppBarProperties extends StatelessWidget {
  const AppBarProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBarConfigBloc, AppBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<AppBarConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Title & Layout'),
            TextFieldProperty(
              label: 'Title Text',
              value: state.title,
              onChanged: (v) => bloc.add(UpdateTitle(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Center Title',
              value: state.centerTitle,
              onChanged: (v) => bloc.add(UpdateCenterTitle(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0.0,
              max: 20.0,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Toolbar Height',
              value: state.toolbarHeight,
              min: 40.0,
              max: 100.0,
              onChanged: (v) => bloc.add(UpdateToolbarHeight(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Title Spacing',
              value: state.titleSpacing,
              min: 0.0,
              max: 64.0,
              onChanged: (v) => bloc.add(UpdateTitleSpacing(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Colors'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Foreground Color',
              value: state.foregroundColor,
              onChanged: (v) => bloc.add(UpdateForegroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Shadow Color',
              value: state.shadowColor,
              onChanged: (v) => bloc.add(UpdateShadowColor(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Navigation & Actions'),
            ToggleProperty(
              label: 'Show Leading (Menu)',
              value: state.showLeading,
              onChanged: (v) => bloc.add(UpdateShowLeading(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Actions',
              value: state.showActions,
              onChanged: (v) => bloc.add(UpdateShowActions(v)),
            ),
            const SizedBox(height: 16),

            ResetButton(onReset: () => bloc.add(const ResetAppBarConfig())),
          ],
        );
      },
    );
  }
}