# Developer Specification: Steps 17 & 18 — Theme Playground Enhancements

> This document is a **self-contained implementation spec** designed to be handed to a developer (or a lighter AI model) without access to the parent conversation history.
> It includes every file path, code snippet, and integration step needed to implement both features.

---

## Project Context

The project is a **Flutter Web** documentation app for Material Design widgets located at:
`C:\Users\GlobE\Desktop\Maestria\Docencia Icesi\Flutter\flutter-design`

The **Theme Playground** is a 3-panel interactive screen at route `/theme-playground` that lets users:
1. Configure a custom theme via 9 color pickers + 3 sliders + 1 font dropdown in the **right panel**.
2. Preview a simulated desktop web app in the **center panel**.
3. Export generated Dart code (`app_colors.dart` / `app_theme.dart`) in the **right panel**.

State management uses **BLoC** (`flutter_bloc: ^9.1.1`). The relevant BLoC files are:
- `lib/features/theme_playground/bloc/theme_config_state.dart`
- `lib/features/theme_playground/bloc/theme_config_event.dart`
- `lib/features/theme_playground/bloc/theme_config_bloc.dart`

The center preview is at:
- `lib/features/theme_playground/widgets/theme_app_preview.dart`

The sidebar (page switcher) is at:
- `lib/features/theme_playground/widgets/theme_sidebar.dart`

The right-panel properties tab is at:
- `lib/features/theme_playground/widgets/theme_properties_panel.dart`

Localization uses a custom `.tr(context)` extension defined in:
- `lib/core/localization/app_localizations.dart`
  - Contains two top-level maps: `'en': {...}` and `'es': {...}`.
  - Keys must be lowercase strings.

---

## Step 17: Theme Presets (Plantillas de Temas Predefinidas)

### Goal
Add a horizontally-scrollable row of preset chips at the **top of the right-panel properties tab** (above the Dark Mode toggle), allowing users to instantly apply a coordinated palette of all 9 colors + font family + border radius + padding in a single tap.

### 17.1 — Define the Preset Data Model

**Create a new file:**
`lib/features/theme_playground/models/theme_preset.dart`

```dart
import 'package:flutter/material.dart';

class ThemePreset {
  final String name;
  final bool isDark;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color surfaceColor;
  final Color textPrimaryColor;
  final Color textSecondaryColor;
  final Color successColor;
  final Color warningColor;
  final Color errorColor;
  final String fontFamily;
  final double borderRadius;
  final double defaultPadding;
  final double cardMargin;

  const ThemePreset({
    required this.name,
    required this.isDark,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.textPrimaryColor,
    required this.textSecondaryColor,
    required this.successColor,
    required this.warningColor,
    required this.errorColor,
    required this.fontFamily,
    required this.borderRadius,
    required this.defaultPadding,
    required this.cardMargin,
  });
}

const List<ThemePreset> kThemePresets = [
  ThemePreset(
    name: 'Nordic',
    isDark: true,
    primaryColor: Color(0xFF38BDF8),
    secondaryColor: Color(0xFF818CF8),
    backgroundColor: Color(0xFF0F172A),
    surfaceColor: Color(0xFF1E293B),
    textPrimaryColor: Color(0xFFF8FAFC),
    textSecondaryColor: Color(0xFF94A3B8),
    successColor: Color(0xFF4ADE80),
    warningColor: Color(0xFFFBBF24),
    errorColor: Color(0xFFF87171),
    fontFamily: 'Inter',
    borderRadius: 16.0,
    defaultPadding: 16.0,
    cardMargin: 12.0,
  ),
  ThemePreset(
    name: 'Dracula',
    isDark: true,
    primaryColor: Color(0xFFBD93F9),
    secondaryColor: Color(0xFFFF79C6),
    backgroundColor: Color(0xFF282A36),
    surfaceColor: Color(0xFF383A59),
    textPrimaryColor: Color(0xFFF8F8F2),
    textSecondaryColor: Color(0xFF6272A4),
    successColor: Color(0xFF50FA7B),
    warningColor: Color(0xFFFFB86C),
    errorColor: Color(0xFFFF5555),
    fontFamily: 'JetBrains Mono',
    borderRadius: 8.0,
    defaultPadding: 16.0,
    cardMargin: 8.0,
  ),
  ThemePreset(
    name: 'Sunset',
    isDark: false,
    primaryColor: Color(0xFFEF4444),
    secondaryColor: Color(0xFFF97316),
    backgroundColor: Color(0xFFFFF7ED),
    surfaceColor: Color(0xFFFFFFFF),
    textPrimaryColor: Color(0xFF1C1917),
    textSecondaryColor: Color(0xFF78716C),
    successColor: Color(0xFF16A34A),
    warningColor: Color(0xFFD97706),
    errorColor: Color(0xFFDC2626),
    fontFamily: 'Poppins',
    borderRadius: 20.0,
    defaultPadding: 20.0,
    cardMargin: 16.0,
  ),
  ThemePreset(
    name: 'Emerald',
    isDark: true,
    primaryColor: Color(0xFF10B981),
    secondaryColor: Color(0xFF06B6D4),
    backgroundColor: Color(0xFF064E3B),
    surfaceColor: Color(0xFF065F46),
    textPrimaryColor: Color(0xFFECFDF5),
    textSecondaryColor: Color(0xFF6EE7B7),
    successColor: Color(0xFF34D399),
    warningColor: Color(0xFFFBBF24),
    errorColor: Color(0xFFF87171),
    fontFamily: 'Montserrat',
    borderRadius: 12.0,
    defaultPadding: 16.0,
    cardMargin: 10.0,
  ),
  ThemePreset(
    name: 'Light Classic',
    isDark: false,
    primaryColor: Color(0xFF6750A4),
    secondaryColor: Color(0xFF625B71),
    backgroundColor: Color(0xFFF8FAFC),
    surfaceColor: Color(0xFFFFFFFF),
    textPrimaryColor: Color(0xFF1C1B1F),
    textSecondaryColor: Color(0xFF49454F),
    successColor: Color(0xFF386A20),
    warningColor: Color(0xFF7C5800),
    errorColor: Color(0xFFB3261E),
    fontFamily: 'Roboto',
    borderRadius: 12.0,
    defaultPadding: 16.0,
    cardMargin: 12.0,
  ),
];
```

### 17.2 — Add the `ApplyPreset` Event

**Modify:** `lib/features/theme_playground/bloc/theme_config_event.dart`

Add import at the top and new class at the end:
```dart
import '../models/theme_preset.dart';  // ADD AT TOP

class ApplyPreset extends ThemeConfigEvent {  // ADD AT END
  final ThemePreset preset;
  const ApplyPreset(this.preset);
}
```

### 17.3 — Handle `ApplyPreset` in the BLoC

**Modify:** `lib/features/theme_playground/bloc/theme_config_bloc.dart`

Add import and handler:
```dart
import '../models/theme_preset.dart';  // ADD AT TOP

on<ApplyPreset>((event, emit) {        // ADD INSIDE CONSTRUCTOR
  final p = event.preset;
  emit(state.copyWith(
    isDark: p.isDark,
    primaryColor: p.primaryColor,
    secondaryColor: p.secondaryColor,
    backgroundColor: p.backgroundColor,
    surfaceColor: p.surfaceColor,
    textPrimaryColor: p.textPrimaryColor,
    textSecondaryColor: p.textSecondaryColor,
    successColor: p.successColor,
    warningColor: p.warningColor,
    errorColor: p.errorColor,
    fontFamily: p.fontFamily,
    borderRadius: p.borderRadius,
    defaultPadding: p.defaultPadding,
    cardMargin: p.cardMargin,
  ));
});
```

### 17.4 — Build the Preset Chips Row Widget

**Create a new file:**
`lib/features/theme_playground/widgets/theme_preset_chips.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
              'Presets',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 64,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: kThemePresets.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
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
          ],
        );
      },
    );
  }
}
```

### 17.5 — Integrate into Properties Panel

**Modify:** `lib/features/theme_playground/widgets/theme_properties_panel.dart`

```diff
+import 'theme_preset_chips.dart';

 // Inside ListView children, BEFORE the existing ToggleProperty:
+const ThemePresetChips(),
+const Divider(height: 32),
 ToggleProperty(
   label: 'Dark Mode'.tr(context),
   ...
```

### 17.6 — Localization Keys

**Modify:** `lib/core/localization/app_localizations.dart`

```dart
// 'en' map:
'presets': 'Presets',

// 'es' map:
'presets': 'Plantillas',
```

---

## Step 18: Widget Test Bench (Banco de Pruebas de Componentes)

### Goal
Add a 4th page (`activePage: 'components'`) to the simulated desktop preview that shows all common Material Design widgets styled live by the active `ThemeConfigState`.

### 18.1 — Create the Components Preview Page

**Create a new file:**
`lib/features/theme_playground/widgets/preview_pages/components_preview.dart`

The widget receives `ThemeConfigState state` as a parameter and renders full-width `Card` sections for:
- **Buttons**: ElevatedButton, FilledButton, FilledButton.tonal, OutlinedButton, TextButton, ElevatedButton.icon, IconButton, FloatingActionButton.small
- **Chips**: FilterChip (selected), FilterChip (unselected), Chip, InputChip, ActionChip
- **Text Fields**: Outlined input, input with suffix icon
- **Selection Controls**: Switch (on/off), Checkbox, Radio
- **Progress Indicators**: LinearProgressIndicator (value: 0.65), CircularProgressIndicator (value: 0.65)
- **Feedback Colors**: Three status banners using `state.successColor`, `state.warningColor`, `state.errorColor`
- **List Tiles**: ListTile with avatar, SwitchListTile

Every color used for text labels, section headers, and icon colors must come from `state.textPrimaryColor`, `state.textSecondaryColor`, `state.primaryColor` — NOT from `Theme.of(context)`. This ensures colors update live with slider changes.

### 18.2 — Wire into `theme_app_preview.dart`

**Modify:** `lib/features/theme_playground/widgets/theme_app_preview.dart`

```diff
+import 'preview_pages/components_preview.dart';

 Widget _buildActivePageContent(BuildContext context) {
   switch (state.activePage) {
     case 'inputs':
       return _buildInputsView(context);
     case 'data':
       return _buildDataView(context);
+    case 'components':
+      return ComponentsPreview(state: state);
     case 'dashboard':
     default:
       return _buildDashboardView(context);
   }
 }
```

### 18.3 — Add Sidebar Entry

**Modify:** `lib/features/theme_playground/widgets/theme_sidebar.dart`

Add after the existing "Data List" entry in the `ListView`:
```dart
_buildPageItem(
  context,
  icon: Icons.grid_view_outlined,
  label: 'Components',
  active: state.activePage == 'components',
  onTap: () => bloc.add(const UpdateActivePage('components')),
),
```

### 18.4 — Localization Keys

**Modify:** `lib/core/localization/app_localizations.dart`

```dart
// 'en' map — add only keys that don't already exist:
'component gallery': 'Component Gallery',

// 'es' map — add only keys that don't already exist:
'component gallery': 'Galería de Componentes',
```

> Note: `'components'` already exists in both maps. Do NOT add a duplicate.

---

## Verification

```bash
flutter analyze
```

Expected: only the existing 2 `info` deprecation warnings in `navigation_panel.dart`. No new errors.

### Manual checks:
1. **Step 17**: Right panel > "Theme Options" > horizontal chips row appears at top. Tap "Dracula" → all 9 colors, font, and border radius update instantly in the preview.
2. **Step 18**: Left sidebar > tap "Components" → central preview renders full widget gallery styled with the active theme.

---

## File Summary

| Action | File Path |
|--------|-----------|
| `[NEW]` | `lib/features/theme_playground/models/theme_preset.dart` |
| `[NEW]` | `lib/features/theme_playground/widgets/theme_preset_chips.dart` |
| `[NEW]` | `lib/features/theme_playground/widgets/preview_pages/components_preview.dart` |
| `[MODIFY]` | `lib/features/theme_playground/bloc/theme_config_event.dart` |
| `[MODIFY]` | `lib/features/theme_playground/bloc/theme_config_bloc.dart` |
| `[MODIFY]` | `lib/features/theme_playground/widgets/theme_properties_panel.dart` |
| `[MODIFY]` | `lib/features/theme_playground/widgets/theme_app_preview.dart` |
| `[MODIFY]` | `lib/features/theme_playground/widgets/theme_sidebar.dart` |
| `[MODIFY]` | `lib/core/localization/app_localizations.dart` |
