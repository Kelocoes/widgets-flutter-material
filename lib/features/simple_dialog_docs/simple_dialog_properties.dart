import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/simple_dialog_bloc.dart';
import 'bloc/simple_dialog_event.dart';
import 'bloc/simple_dialog_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class SimpleDialogProperties extends StatelessWidget {
  const SimpleDialogProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimpleDialogConfigBloc, SimpleDialogConfigState>(
      builder: (context, state) {
        final bloc = context.read<SimpleDialogConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Title'),
            TextFieldProperty(
              label: 'Dialog Title',
              value: state.title,
              onChanged: (v) => bloc.add(UpdateTitle(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Configuration'),
            ToggleProperty(
              label: 'Barrier Dismissible',
              value: state.barrierDismissible,
              onChanged: (v) => bloc.add(UpdateBarrierDismissible(v)),
            ),
            const SizedBox(height: 16),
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
                'Light Dark Overlay': Colors.grey.shade900,
                'Primary tint': Theme.of(context).colorScheme.primaryContainer,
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
            ResetButton(onReset: () => bloc.add(const ResetSimpleDialogConfig())),
          ],
        );
      },
    );
  }
}
