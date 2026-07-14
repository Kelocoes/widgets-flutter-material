import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/badge_bloc.dart';
import 'bloc/badge_event.dart';
import 'bloc/badge_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class BadgeProperties extends StatelessWidget {
  const BadgeProperties({super.key});

  static const Map<String, Alignment> _alignmentOptions = {
    'Top Right': Alignment.topRight,
    'Top Left': Alignment.topLeft,
    'Bottom Right': Alignment.bottomRight,
    'Bottom Left': Alignment.bottomLeft,
  };

  static const Map<String, IconData> _iconOptions = {
    'Notifications': Icons.notifications,
    'Mail': Icons.mail,
    'Shopping Cart': Icons.shopping_cart,
    'Message': Icons.message,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BadgeConfigBloc, BadgeConfigState>(
      builder: (context, state) {
        final bloc = context.read<BadgeConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Badge Label (Empty = Dot)',
              value: state.label,
              onChanged: (v) => bloc.add(UpdateLabel(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Label Visible',
              value: state.isLabelVisible,
              onChanged: (v) => bloc.add(UpdateIsLabelVisible(v)),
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
              label: 'Text Color',
              value: state.textColor,
              onChanged: (v) => bloc.add(UpdateTextColor(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Sizing'),
            SliderProperty(
              label: 'Large Size (With Label)',
              value: state.largeSize,
              min: 10,
              max: 30,
              onChanged: (v) => bloc.add(UpdateLargeSize(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Small Size (No Label)',
              value: state.smallSize,
              min: 4,
              max: 16,
              onChanged: (v) => bloc.add(UpdateSmallSize(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Position & Offset'),
            DropdownProperty<Alignment>(
              label: 'Alignment',
              value: state.alignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateAlignment(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Offset X',
              value: state.offsetX,
              min: -20,
              max: 20,
              onChanged: (v) => bloc.add(UpdateOffsetX(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Offset Y',
              value: state.offsetY,
              min: -20,
              max: 20,
              onChanged: (v) => bloc.add(UpdateOffsetY(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Child Icon'),
            DropdownProperty<IconData>(
              label: 'Icon',
              value: state.childIcon,
              items: _iconOptions,
              onChanged: (v) => bloc.add(UpdateChildIcon(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Icon Size',
              value: state.childIconSize,
              min: 20,
              max: 60,
              onChanged: (v) => bloc.add(UpdateChildIconSize(v)),
            ),

            ResetButton(onReset: () => bloc.add(const ResetBadgeConfig())),
          ],
        );
      },
    );
  }
}
