---
name: new-widget
description: >
  Research a Flutter Material widget from official documentation and implement
  it as a new interactive documentation entry in the flutter-design app.
  Accepts a parameter representing the widget name (e.g. `/new-widget card`).
  This skill contains all conventions, file locations, patterns, and
  integration steps needed to add a widget from scratch.
---

# Add New Widget to Flutter Design Documentation

## Prerequisites
Before using this skill, read these memory files for full project context:
- `.agents/memory/project-context.md` -- Architecture and tech stack
- `.agents/memory/conventions.md` -- ALL code patterns and naming rules
- `.agents/memory/widget-registry.md` -- Currently implemented widgets

## Overview
This skill adds a new interactive widget documentation page to the flutter-design
app. The process involves: researching the widget, creating BLoC state management,
building the preview and properties panels, generating source code, and registering
the widget in the catalog.

---

## Step 1: Research the Widget

Before writing any code, research the target widget:

1. Search the Flutter official API docs at https://api.flutter.dev/
2. Identify the widget's **constructor parameters** and their types
3. Determine which properties are most useful for interactive documentation
   (focus on visual properties the user can see change in real-time)
4. Note the widget's category (see `.agents/memory/project-context.md` for categories):
   - `layout` -- Container, Row, Column, Stack, Padding, Center, SizedBox
   - `input` -- ElevatedButton, TextField, Checkbox, Switch, Slider, DropdownButton
   - `display` -- Text, Icon, Image, Card, ListTile, Chip, Divider
   - `navigation` -- AppBar, BottomNavigationBar, Drawer, TabBar
   - `feedback` -- SnackBar, Dialog, CircularProgressIndicator

---

## Step 2: Create Feature Directory

Create: `lib/features/<widget_name>_docs/`

Where `<widget_name>` is lowercase, snake_case (e.g., `list_tile_docs`, `text_field_docs`).

Structure (6 files total):
```
lib/features/<widget_name>_docs/
├── bloc/
│   ├── <widget_name>_bloc.dart
│   ├── <widget_name>_event.dart
│   └── <widget_name>_state.dart
├── <widget_name>_preview.dart
├── <widget_name>_properties.dart
└── <widget_name>_code.dart
```

---

## Step 3: Implement BLoC

Follow the exact patterns in `.agents/memory/conventions.md` for:
- **State**: Immutable class extending `Equatable` with `copyWith` and `props`
- **Events**: Sealed class with one event per property + a Reset event
- **Bloc**: Handler per event using `state.copyWith()`

Key rules:
- Default values should match Flutter's actual defaults where possible
- Use nullable types only when the Flutter property itself is nullable
- ALL properties must appear in the `props` list

---

## Step 4: Implement Preview Widget

File: `<widget_name>_preview.dart`

- Uses `BlocBuilder` to read state
- Wraps the widget in `Center` or appropriate layout
- Runs inside PhoneMockup (scaffolded with light theme inside a nested MaterialApp)
- Keep simple -- just render the widget with state-mapped properties
- **CRITICAL**: If the widget uses padding/margin properties, make sure to add visual helpers or debug overlays (like colored borders) when a `showDebugBorders` property is enabled so the user can easily visualize empty spaces in real-time.
- **CRITICAL**: Always ensure layout properties like `alignment` are wrapped in an outer parent widget (e.g. `Align(alignment: state.alignment, ...)` or similar) so the layout changes actually render correctly inside the emulator screen.

---

## Step 5: Implement Properties Panel

File: `<widget_name>_properties.dart`

Uses shared controls from `lib/shared/widgets/property_controls/`:

| Widget | Import | Parameters |
|---|---|---|
| `SliderProperty` | `slider_property.dart` | `label`, `value`, `min`, `max`, `onChanged` |
| `ColorPickerProperty` | `color_picker_property.dart` | `label`, `value`, `onChanged` |
| `DropdownProperty<T>` | `dropdown_property.dart` | `label`, `value`, `items` (Map<String,T>), `onChanged` |
| `ToggleProperty` | `toggle_property.dart` | `label`, `value`, `onChanged` |
| `TextFieldProperty` | `text_field_property.dart` | `label`, `value`, `onChanged` |

Layout pattern:
- Section headers: `Text('Section', style: Theme.of(context).textTheme.titleSmall)`
- `SizedBox(height: 8)` after headers
- `SizedBox(height: 16)` between controls
- `Divider(height: 32)` before reset button
- `OutlinedButton.icon` with `Icons.refresh` for reset

**CRITICAL**: Color Picker uses a custom dragging hue wheel canvas from `flex_color_picker` to let users pick fine colors using mouse drags rather than a simple grid palette.

---

## Step 6: Implement Code Generator

File: `<widget_name>_code.dart`

Rules:
- Output must be valid, directly pasteable Dart code
- Use 2-space indentation
- Only include properties that differ from defaults
- For Colors: use `Colors.blue` names when possible, fall back to `Color(0xAARRGGBB)`
- For enums: use full qualified names (e.g., `Alignment.center`, `FontWeight.bold`)
- Highlighting is handled globally using Monokai Sublime dark theme inside CodeViewer.

---

## Step 7: Register in Widget Catalog

Modify: `lib/features/catalog/widget_catalog.dart`

1. Add imports for the new widget's bloc, preview, properties, and code files
2. Add a `WidgetEntry` to the `widgetCatalog` list:

```dart
WidgetEntry(
  name: '<WidgetName>',              // PascalCase display name
  description: 'Brief description',  // English, one sentence
  category: WidgetCategory.<cat>,    // layout, input, display, navigation, feedback
  routeName: '<widget-name>',        // kebab-case URL slug
  icon: Icons.<icon>,                // Appropriate Material icon
  createBloc: () => <WidgetName>ConfigBloc(),
  buildPreview: () => const <WidgetName>Preview(),
  buildProperties: () => const <WidgetName>Properties(),
  generateCode: (bloc) => <WidgetName>CodeGenerator.generate(
    (bloc as <WidgetName>ConfigBloc).state,
  ),
  documentation: '''
# <WidgetName>

Widget description and features in Markdown format.

## Description
...

## Key Properties
...
''',
),
```

---

## Step 8: Update Widget Registry

Modify: `.agents/memory/widget-registry.md`

Add a row to the appropriate category table:
```markdown
| <WidgetName> | `/widget/<route-name>` | `lib/features/<widget_name>_docs/` | Done |
```

---

## Step 9: Verify

```bash
# Check for analysis errors
flutter analyze
```

Manual checks:
1. Widget appears in sidebar under correct category
2. Left sidebar collapses/expands correctly using the leading header appbar icon
3. Right panel displays both "Properties" and "Generated Code" in split rows (no tab switching needed)
4. Preview renders in phone mockup
5. Bottom footer displays full Markdown documentation for the selected component
6. All property controls update preview in real-time
7. Generated code reflects current properties with beautiful Monokai dark styling
8. Copy button works
9. Reset button restores defaults

---

## Step 10: Implement Automated Tests

Every new widget entry must be accompanied by automated verification test cases:

### Widget and BLoC tests (in the `test/` directory)
1. Open or create `test/widget_test.dart`.
2. Verify that the newly registered widget displays in the catalog navigation list.
3. Test BLoC state management: check default state, copyWith functions, and reset events.
4. Run tests with `flutter test`.

### Integration Flow tests (in the `integration_test/` directory)
1. Create a dedicated test file: `integration_test/widgets/<widget_name>_test.dart`.
2. Implement verification steps for:
   - Redirection: verify clicking the sidebar tile navigates correctly to the widget page.
   - Canvas rendering: check that the component is rendered on the central canvas without errors.
   - Generated Code: verify code output is displayed with the correct class names.
3. Run the specific integration test:
   `flutter test integration_test/widgets/<widget_name>_test.dart`


