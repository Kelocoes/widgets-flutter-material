import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/theme_config_bloc.dart';
import '../bloc/theme_config_event.dart';
import '../bloc/theme_config_state.dart';
import 'theme_preset_chips.dart';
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
            const ThemePresetChips(),
            const Divider(height: 32),

            // Mode Toggle
            ToggleProperty(
              label: 'Dark Mode'.tr(context),
              value: state.isDark,
              onChanged: (_) => bloc.add(const ToggleBrightness()),
            ),
            const Divider(height: 32),

            // Section 1: Brand Colors
            Text(
              'Brand Colors'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Primary Color'.tr(context),
              value: state.primaryColor,
              onChanged: (color) => bloc.add(UpdatePrimaryColor(color)),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Secondary Color'.tr(context),
              value: state.secondaryColor,
              onChanged: (color) => bloc.add(UpdateSecondaryColor(color)),
            ),
            const Divider(height: 32),

            // Section 2: Layout Colors
            Text(
              'Layout Colors'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Background Color'.tr(context),
              value: state.backgroundColor,
              onChanged: (color) => bloc.add(UpdateBackgroundColor(color)),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Surface Color'.tr(context),
              value: state.surfaceColor,
              onChanged: (color) => bloc.add(UpdateSurfaceColor(color)),
            ),
            const Divider(height: 32),

            // Section 3: Text Colors
            Text(
              'Text Colors'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Text Primary'.tr(context),
              value: state.textPrimaryColor,
              onChanged: (color) => bloc.add(UpdateTextPrimaryColor(color)),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Text Secondary'.tr(context),
              value: state.textSecondaryColor,
              onChanged: (color) => bloc.add(UpdateTextSecondaryColor(color)),
            ),
            const Divider(height: 32),

            // Section 4: Feedback Colors
            Text(
              'Feedback Colors'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Success Color'.tr(context),
              value: state.successColor,
              onChanged: (color) => bloc.add(UpdateSuccessColor(color)),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Warning Color'.tr(context),
              value: state.warningColor,
              onChanged: (color) => bloc.add(UpdateWarningColor(color)),
            ),
            const SizedBox(height: 12),
            ColorPickerProperty(
              label: 'Error Color'.tr(context),
              value: state.errorColor,
              onChanged: (color) => bloc.add(UpdateErrorColor(color)),
            ),
            const Divider(height: 32),

            // Section 5: Spacing & Shape
            Text(
              'Spacing & Shape'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            SliderProperty(
              label: 'Border Radius'.tr(context),
              value: state.borderRadius,
              min: 0,
              max: 24,
              onChanged: (val) => bloc.add(UpdateBorderRadius(val)),
            ),
            const SizedBox(height: 12),
            SliderProperty(
              label: 'Internal Padding'.tr(context),
              value: state.defaultPadding,
              min: 4,
              max: 32,
              onChanged: (val) => bloc.add(UpdateDefaultPadding(val)),
            ),
            const SizedBox(height: 12),
            SliderProperty(
              label: 'Card Margin'.tr(context),
              value: state.cardMargin,
              min: 0,
              max: 24,
              onChanged: (val) => bloc.add(UpdateCardMargin(val)),
            ),
            const Divider(height: 32),

            // Section 6: Typography
            Text(
              'Typography'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            DropdownProperty<String>(
              label: 'Font Family'.tr(context),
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
