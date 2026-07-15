import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/app_localizations.dart';
import '../bloc/theme_config_bloc.dart';
import '../bloc/theme_config_event.dart';
import '../bloc/theme_config_state.dart';
import '../models/theme_preset.dart';

class ThemePresetChips extends StatelessWidget {
  const ThemePresetChips({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<ThemeConfigBloc, ThemeConfigState>(
      builder: (context, state) {
        final bloc = context.read<ThemeConfigBloc>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'presets'.tr(context),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 64,
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                  },
                ),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: kThemePresets.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final preset = kThemePresets[index];
                    final isActive =
                        state.primaryColor == preset.primaryColor &&
                        state.backgroundColor == preset.backgroundColor &&
                        state.fontFamily == preset.fontFamily;

                    return GestureDetector(
                      onTap: () => bloc.add(ApplyPreset(preset)),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 72,
                        decoration: BoxDecoration(
                          color: preset.surfaceColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isActive
                                ? preset.primaryColor
                                : Colors.white.withAlpha(20),
                            width: isActive ? 2 : 1,
                          ),
                          boxShadow: isActive
                              ? [BoxShadow(color: preset.primaryColor.withAlpha(80), blurRadius: 8)]
                              : [],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 14, height: 14,
                                  decoration: BoxDecoration(
                                    color: preset.primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Container(
                                  width: 14, height: 14,
                                  decoration: BoxDecoration(
                                    color: preset.secondaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              preset.name,
                              style: TextStyle(
                                color: preset.textPrimaryColor,
                                fontSize: 10,
                                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
