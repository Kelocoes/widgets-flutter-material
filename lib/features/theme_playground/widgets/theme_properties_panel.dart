import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/theme_config_bloc.dart';
import '../bloc/theme_config_event.dart';
import '../bloc/theme_config_state.dart';
import '../../../../shared/widgets/property_controls/color_picker_property.dart';
import '../../../../shared/widgets/property_controls/toggle_property.dart';
import '../../../../shared/widgets/property_controls/slider_property.dart';
import '../../../../shared/widgets/property_controls/dropdown_property.dart';
import '../../../../core/localization/app_localizations.dart';

class ThemePropertiesPanel extends StatelessWidget {
  const ThemePropertiesPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final fontItems = {
      'Inter': 'Inter',
      'Roboto': 'Roboto',
      'Poppins': 'Poppins',
      'Montserrat': 'Montserrat',
      'JetBrains Mono': 'JetBrains Mono',
    };

    return BlocBuilder<ThemeConfigBloc, ThemeConfigState>(
      builder: (context, state) {
        final bloc = context.read<ThemeConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Section 1: Color & Brightness
            Text(
              'Color & Brightness'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Seed Color',
              value: state.seedColor,
              onChanged: (color) => bloc.add(UpdateSeedColor(color)),
            ),
            const SizedBox(height: 12),
            ToggleProperty(
              label: 'Dark Mode',
              value: state.isDark,
              onChanged: (_) => bloc.add(const ToggleBrightness()),
            ),
            const Divider(height: 32),

            // Section 2: Spacing & Shape
            Text(
              'Spacing & Shape'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            SliderProperty(
              label: 'Border Radius',
              value: state.borderRadius,
              min: 0,
              max: 24,
              onChanged: (val) => bloc.add(UpdateBorderRadius(val)),
            ),
            const SizedBox(height: 12),
            SliderProperty(
              label: 'Internal Padding',
              value: state.defaultPadding,
              min: 4,
              max: 32,
              onChanged: (val) => bloc.add(UpdateDefaultPadding(val)),
            ),
            const SizedBox(height: 12),
            SliderProperty(
              label: 'Card Margin',
              value: state.cardMargin,
              min: 0,
              max: 24,
              onChanged: (val) => bloc.add(UpdateCardMargin(val)),
            ),
            const Divider(height: 32),

            // Section 3: Typography
            Text(
              'Typography'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            DropdownProperty<String>(
              label: 'Font Family',
              value: state.fontFamily,
              items: fontItems,
              onChanged: (val) {
                bloc.add(UpdateFontFamily(val));
              },
            ),
            const Divider(height: 32),

            // Reset button
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetTheme()),
              icon: const Icon(Icons.refresh, size: 18),
              label: Text('Reset to Defaults'.tr(context)),
              style: OutlinedButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
                side: BorderSide(color: theme.colorScheme.error.withAlpha(100)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ],
        );
      },
    );
  }
}
