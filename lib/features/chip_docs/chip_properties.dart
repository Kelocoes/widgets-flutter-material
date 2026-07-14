import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/chip_bloc.dart';
import 'bloc/chip_event.dart';
import 'bloc/chip_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ChipProperties extends StatelessWidget {
  const ChipProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChipConfigBloc, ChipConfigState>(
      builder: (context, state) {
        final bloc = context.read<ChipConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Label Text',
              value: state.label,
              onChanged: (v) => bloc.add(UpdateLabel(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Avatar'),
            ToggleProperty(
              label: 'Show Avatar',
              value: state.showAvatar,
              onChanged: (v) => bloc.add(UpdateShowAvatar(v)),
            ),
            if (state.showAvatar) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Avatar Color',
                value: state.avatarColor,
                onChanged: (v) => bloc.add(UpdateAvatarColor(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Delete Action'),
            ToggleProperty(
              label: 'Show Delete Icon',
              value: state.showDeleteIcon,
              onChanged: (v) => bloc.add(UpdateShowDeleteIcon(v)),
            ),
            if (state.showDeleteIcon) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Delete Icon Color',
                value: state.deleteIconColor,
                onChanged: (v) => bloc.add(UpdateDeleteIconColor(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Appearance'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Elevation',
              value: state.elevation,
              min: 0,
              max: 12,
              onChanged: (v) => bloc.add(UpdateElevation(v)),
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
            SliderProperty(
              label: 'Border Width',
              value: state.borderWidth,
              min: 0,
              max: 4,
              onChanged: (v) => bloc.add(UpdateBorderWidth(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Border Color',
              value: state.borderColor,
              onChanged: (v) => bloc.add(UpdateBorderColor(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Text Style'),
            SliderProperty(
              label: 'Font Size',
              value: state.fontSize,
              min: 8,
              max: 24,
              onChanged: (v) => bloc.add(UpdateFontSize(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Font Color',
              value: state.fontColor,
              onChanged: (v) => bloc.add(UpdateFontColor(v)),
            ),

            ResetButton(onReset: () => bloc.add(const ResetChipConfig())),
          ],
        );
      },
    );
  }
}
