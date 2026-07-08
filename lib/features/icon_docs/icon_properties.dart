import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/icon_bloc.dart';
import 'bloc/icon_event.dart';
import 'bloc/icon_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';

class IconProperties extends StatelessWidget {
  const IconProperties({super.key});

  static const Map<String, IconData> _iconOptions = {
    'Favorite': Icons.favorite,
    'Star': Icons.star,
    'Person': Icons.person,
    'Home': Icons.home,
    'Settings': Icons.settings,
    'Info': Icons.info,
    'Warning': Icons.warning,
    'Error': Icons.error,
    'Phone': Icons.phone,
    'Email': Icons.email,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IconConfigBloc, IconConfigState>(
      builder: (context, state) {
        final bloc = context.read<IconConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Icon Selection', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<IconData>(
              label: 'Selected Icon',
              value: state.selectedIcon,
              items: _iconOptions,
              onChanged: (v) => bloc.add(UpdateSelectedIcon(v)),
            ),
            const SizedBox(height: 16),

            Text('Appearance', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Size',
              value: state.size,
              min: 16,
              max: 128,
              onChanged: (v) => bloc.add(UpdateSize(v)),
            ),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Color',
              value: state.color,
              onChanged: (v) => bloc.add(UpdateColor(v)),
            ),

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetIconConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
