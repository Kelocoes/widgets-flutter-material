# Implementation Plan - Flutter Design

## Goal
Build a Flutter Web interactive documentation app for Material Design widgets.
First iteration: Container, ElevatedButton, Text + full agent infrastructure.

## Implementation Order

| Step | Component | Files | Description |
|---|---|---|---|
| 1 | Project scaffold | `pubspec.yaml`, `main.dart`, `app.dart`, `theme.dart`, `analysis_options.yaml`, `web/index.html` | Create Flutter project, install dependencies |
| 2 | Agents & Memory | `.agents/AGENTS.md`, `.agents/memory/*`, `.agents/skills/new-widget/SKILL.md`, `docs/*` | DONE - Agent config, memory system, skill |
| 3 | Core models | `widget_categories.dart`, `widget_entry.dart` | Data models and category definitions |
| 4 | Shared widgets | `phone_mockup.dart`, `code_viewer.dart`, `three_panel_layout.dart` | Reusable layout components |
| 5 | Property controls | 5 files in `property_controls/` | Reusable input widgets for properties panel |
| 6 | Sidebar | `navigation_panel.dart` | Left panel with categorized widget list |
| 7 | Catalog & Router | `widget_catalog.dart`, `catalog_shell.dart`, `router.dart` | Central registry, shell layout, routing |
| 8 | Container docs | `bloc/` (3 files) + preview + properties + code | First widget implementation |
| 9 | Button docs | `bloc/` (3 files) + preview + properties + code | Second widget implementation |
| 10 | Text docs | `bloc/` (3 files) + preview + properties + code | Third widget implementation |
| 11 | Verification | `flutter analyze`, `flutter run -d chrome` | Compile check, visual verification |
| 12 | Internationalization & Search | `lib/core/localization/*`, `lib/core/bloc/language/*`, `assets/docs/en/*`, `assets/docs/es/*`, `translation_checklist.md` | English & Spanish support, quick component search bar, property translations, tooltip hovers, and doc assets categorization |

## Status
- [x] Step 2: Agents & Memory (created .agents/ structure)
- [x] Step 1: Project scaffold
- [x] Step 3: Core models
- [x] Step 4: Shared widgets
- [x] Step 5: Property controls
- [x] Step 6: Sidebar
- [x] Step 7: Catalog & Router
- [x] Step 8: Container docs
- [x] Step 9: Button docs
- [x] Step 10: Text docs
- [x] Step 11: Verification
- [x] Step 12: Internationalization & Search

---

## Detailed Specifications

### pubspec.yaml Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^9.1.1
  equatable: ^2.0.7
  go_router: ^15.1.2
  flutter_highlight: ^0.7.0
  flex_color_picker: ^3.6.2
  google_fonts: ^6.2.1
```

### Theme (lib/app/theme.dart)
- Material 3 with `useMaterial3: true`
- Dark theme: `Brightness.dark`
- Seed color: `Color(0xFF6750A4)` (Material 3 purple)
- UI font: Google Fonts Inter
- Code font: Google Fonts Roboto Mono (13px, 1.5 line height)
- Scaffold background: `Color(0xFF121212)`

### Router (lib/app/router.dart)
- Initial location: `/widget/container`
- ShellRoute wrapping `CatalogShell` (3-panel layout)
- Dynamic route: `/widget/:widgetName`
- Resolves `:widgetName` against `widgetCatalog[].routeName`

### Center Canvas Preview (lib/features/catalog/catalog_shell.dart)
- Phone mockup was removed to allow the preview widget to fill the entire central canvas area.
- The preview widget is wrapped in a MaterialApp (light theme) and Scaffold (white background) to ensure Material properties render correctly in full scale.

### Three Panel Layout
- Sidebar: fixed 280px SizedBox
- Center Canvas: Expanded flex 3 (full size preview)
- Right Panel: Expanded flex 2 (properties + generated code)
- VerticalDivider between panels

### Container Properties
| Property | Type | Default | Control | Range |
|---|---|---|---|---|
| width | double | 200 | Slider | 50-400 |
| height | double | 200 | Slider | 50-400 |
| color | Color | Colors.blue | ColorPicker | - |
| borderRadius | double | 0 | Slider | 0-100 |
| paddingAll | double | 0 | Slider | 0-50 |
| marginAll | double | 0 | Slider | 0-50 |
| alignment | Alignment | center | Dropdown | 9 positions |
| showChild | bool | true | Toggle | - |

### Button Properties
| Property | Type | Default | Control | Range |
|---|---|---|---|---|
| buttonType | ButtonType | elevated | Dropdown | elevated, outlined, text |
| labelText | String | 'Button' | TextField | - |
| isEnabled | bool | true | Toggle | - |
| backgroundColor | Color | theme | ColorPicker | - |
| foregroundColor | Color | theme | ColorPicker | - |
| elevation | double | 2 | Slider | 0-20 |
| borderRadius | double | 20 | Slider | 0-30 |
| hasIcon | bool | false | Toggle | - |
| selectedIcon | IconData | Icons.add | Dropdown | curated list |

### Text Properties
| Property | Type | Default | Control | Range |
|---|---|---|---|---|
| text | String | 'Hello World' | TextField | - |
| fontSize | double | 14 | Slider | 8-72 |
| fontWeight | FontWeight | w400 | Dropdown | w100-w900 |
| color | Color | Colors.black | ColorPicker | - |
| isItalic | bool | false | Toggle | - |
| textAlign | TextAlign | start | Dropdown | left, center, right, justify |
| overflow | TextOverflow | clip | Dropdown | clip, ellipsis, fade |
| maxLines | int? | null | Slider + toggle | 1-10 |
| letterSpacing | double | 0 | Slider | -5 to 10 |
| decoration | TextDecoration | none | Dropdown | none, underline, lineThrough |

---

## Verification Plan

### Automated
```bash
flutter analyze
flutter build web --release
```

### Manual Checklist
- [ ] Three-panel layout renders correctly
- [ ] Sidebar shows 3 widgets grouped by category
- [ ] Navigation updates URL and content
- [ ] Center canvas displays widget in full panel space
- [ ] Container: all 8 properties modify preview in real-time
- [ ] Button: type switching, colors, icon toggle work
- [ ] Text: fontSize, weight, color, all controls update preview
- [ ] Code viewer shows valid Dart code reflecting current state
- [ ] Copy button copies to clipboard with snackbar
- [ ] Reset button restores defaults
- [ ] No emojis anywhere in UI
