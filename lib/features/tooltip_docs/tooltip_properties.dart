import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/tooltip_bloc.dart';
import 'bloc/tooltip_event.dart';
import 'bloc/tooltip_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class TooltipProperties extends StatelessWidget {
  const TooltipProperties({super.key});

  static const Map<String, TooltipTriggerMode> _triggerModeOptions = {
    'Long Press': TooltipTriggerMode.longPress,
    'Tap': TooltipTriggerMode.tap,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TooltipConfigBloc, TooltipConfigState>(
      builder: (context, state) {
        final bloc = context.read<TooltipConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content & Interaction'),
            TextFieldProperty(
              label: 'Tooltip Message',
              value: state.message,
              onChanged: (v) => bloc.add(UpdateMessage(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<TooltipTriggerMode>(
              label: 'Trigger Mode',
              value: state.triggerMode,
              items: _triggerModeOptions,
              onChanged: (v) => bloc.add(UpdateTriggerMode(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Prefer Below Child',
              value: state.preferBelow,
              onChanged: (v) => bloc.add(UpdatePreferBelow(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout & Spacing'),
            SliderProperty(
              label: 'Vertical Offset',
              value: state.verticalOffset,
              min: 0,
              max: 100,
              onChanged: (v) => bloc.add(UpdateVerticalOffset(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Height',
              value: state.height,
              min: 16,
              max: 64,
              onChanged: (v) => bloc.add(UpdateHeight(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Styling & Colors'),
            ColorPickerProperty(
              label: 'Background Color',
              value: state.backgroundColor,
              onChanged: (v) => bloc.add(UpdateBackgroundColor(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Text Color',
              value: state.textColor,
              onChanged: (v) => bloc.add(UpdateTextColor(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 20,
              onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Font Size',
              value: state.fontSize,
              min: 8,
              max: 24,
              onChanged: (v) => bloc.add(UpdateFontSize(v)),
            ),

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetTooltipConfig()),
            ),
          ],
        );
      },
    );
  }
}
