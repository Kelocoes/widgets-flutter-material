import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/circle_avatar_bloc.dart';
import 'bloc/circle_avatar_event.dart';
import 'bloc/circle_avatar_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class CircleAvatarProperties extends StatelessWidget {
  const CircleAvatarProperties({super.key});

  static const Map<String, String> _childTypeOptions = {
    'None': 'None',
    'Text': 'Text',
    'Icon': 'Icon',
  };

  static const Map<String, IconData> _iconOptions = {
    'Person': Icons.person,
    'Star': Icons.star,
    'Home': Icons.home,
    'Favorite': Icons.favorite,
    'Settings': Icons.settings,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CircleAvatarConfigBloc, CircleAvatarConfigState>(
      builder: (context, state) {
        final bloc = context.read<CircleAvatarConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Size & Colors'),
            SliderProperty(
              label: 'Radius',
              value: state.radius,
              min: 10,
              max: 120,
              onChanged: (v) => bloc.add(UpdateRadius(v)),
            ),
            const SizedBox(height: 8),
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
            const SizedBox(height: 16),

            const PropertySectionHeader('Background Image'),
            ToggleProperty(
              label: 'Use Background Image',
              value: state.useImage,
              onChanged: (v) => bloc.add(UpdateUseImage(v)),
            ),
            if (state.useImage) ...[
              const SizedBox(height: 8),
              TextFieldProperty(
                label: 'Image URL',
                value: state.imageUrl,
                onChanged: (v) => bloc.add(UpdateImageUrl(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Child Content'),
            DropdownProperty<String>(
              label: 'Child Type',
              value: state.childType,
              items: _childTypeOptions,
              onChanged: (v) => bloc.add(UpdateChildType(v)),
            ),
            if (state.childType == 'Text') ...[
              const SizedBox(height: 8),
              TextFieldProperty(
                label: 'Child Text',
                value: state.childText,
                onChanged: (v) => bloc.add(UpdateChildText(v)),
              ),
            ] else if (state.childType == 'Icon') ...[
              const SizedBox(height: 8),
              DropdownProperty<IconData>(
                label: 'Child Icon',
                value: state.childIcon,
                items: _iconOptions,
                onChanged: (v) => bloc.add(UpdateChildIcon(v)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetCircleAvatarConfig()),
            ),
          ],
        );
      },
    );
  }
}
