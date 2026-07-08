# Code Conventions - Flutter Design

## File Naming
- All files use `snake_case.dart`
- Feature directories: `<widget_name>_docs/` (e.g., `container_docs/`, `elevated_button_docs/`)
- BLoC files always inside `bloc/` subdirectory within the feature
- Route names use `kebab-case` (e.g., `/widget/elevated-button`)

## Feature File Structure
Every widget documentation feature has exactly **6 files** in this structure:
```
lib/features/<widget_name>_docs/
├── bloc/
│   ├── <widget_name>_bloc.dart       # Bloc class
│   ├── <widget_name>_event.dart      # Sealed event classes
│   └── <widget_name>_state.dart      # Immutable state with copyWith
├── <widget_name>_preview.dart        # Widget rendered in phone mockup
├── <widget_name>_properties.dart     # Right panel controls
└── <widget_name>_code.dart           # Dart code string generator
```

## BLoC Pattern

### State Convention
```dart
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class <WidgetName>ConfigState extends Equatable {
  // All properties with defaults matching Flutter's actual defaults
  final double width;
  final Color color;

  const <WidgetName>ConfigState({
    this.width = 200,
    this.color = Colors.blue,
  });

  // copyWith for immutable updates
  <WidgetName>ConfigState copyWith({
    double? width,
    Color? color,
  }) {
    return <WidgetName>ConfigState(
      width: width ?? this.width,
      color: color ?? this.color,
    );
  }

  // ALL properties must be in props for Equatable
  @override
  List<Object?> get props => [width, color];
}
```

### Event Convention
```dart
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

// Use sealed class for exhaustive matching
sealed class <WidgetName>ConfigEvent extends Equatable {
  const <WidgetName>ConfigEvent();
  @override
  List<Object?> get props => [];
}

// One event class per configurable property
class Update<PropertyName> extends <WidgetName>ConfigEvent {
  final <Type> value;
  const Update<PropertyName>(this.value);
  @override
  List<Object?> get props => [value];
}

// Always include a reset event
class Reset<WidgetName>Config extends <WidgetName>ConfigEvent {
  const Reset<WidgetName>Config();
}
```

### Bloc Convention
```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '<widget_name>_event.dart';
import '<widget_name>_state.dart';

class <WidgetName>ConfigBloc
    extends Bloc<<WidgetName>ConfigEvent, <WidgetName>ConfigState> {

  <WidgetName>ConfigBloc() : super(const <WidgetName>ConfigState()) {
    on<Update<PropertyName>>((event, emit) {
      emit(state.copyWith(propertyName: event.value));
    });
    // ... one handler per event

    on<Reset<WidgetName>Config>((event, emit) {
      emit(const <WidgetName>ConfigState());
    });
  }
}
```

## Preview Widget Convention
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class <WidgetName>Preview extends StatelessWidget {
  const <WidgetName>Preview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<<WidgetName>ConfigBloc, <WidgetName>ConfigState>(
      builder: (context, state) {
        return Center(
          child: <ActualWidget>(/* map state to widget props */),
        );
      },
    );
  }
}
```

**Rules:**
- Always wrap in `Center` or appropriate layout
- Use `BlocBuilder` to react to state changes
- Preview runs inside PhoneMockup (which provides its own MaterialApp context)
- Keep simple -- just render the widget, no extra decoration

## Properties Panel Convention
```dart
class <WidgetName>Properties extends StatelessWidget {
  const <WidgetName>Properties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<<WidgetName>ConfigBloc, <WidgetName>ConfigState>(
      builder: (context, state) {
        final bloc = context.read<<WidgetName>ConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Section headers with Theme.of(context).textTheme.titleSmall
            // Controls from shared/widgets/property_controls/
            // SizedBox(height: 16) between controls
            // SizedBox(height: 8) after section headers
            // Divider(height: 32) before reset button
            // OutlinedButton.icon for reset at bottom
          ],
        );
      },
    );
  }
}
```

**Available property controls** (import from `../../shared/widgets/property_controls/`):
| Widget | File | Constructor Parameters |
|---|---|---|
| `SliderProperty` | `slider_property.dart` | `label`, `value`, `min`, `max`, `onChanged` |
| `ColorPickerProperty` | `color_picker_property.dart` | `label`, `value`, `onChanged` |
| `DropdownProperty<T>` | `dropdown_property.dart` | `label`, `value`, `items` (Map<String,T>), `onChanged` |
| `ToggleProperty` | `toggle_property.dart` | `label`, `value`, `onChanged` |
| `TextFieldProperty` | `text_field_property.dart` | `label`, `value`, `onChanged` |

## Code Generator Convention
```dart
class <WidgetName>CodeGenerator {
  static String generate(<WidgetName>ConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('<WidgetName>(');
    // Only include non-default properties (cleaner output)
    // Use _colorToString() for Color values
    // Use proper 2-space indentation
    // Output must be valid, directly pasteable Dart code
    buffer.writeln(')');
    return buffer.toString();
  }
}
```

**Color string rules:**
- Check Material color constants first (e.g., `Colors.blue`)
- Fall back to `Color(0xAARRGGBB)` hex format
- Provide a shared `_colorToString(Color)` utility

## Widget Catalog Registration
When adding a new widget, add a `WidgetEntry` to `lib/features/catalog/widget_catalog.dart`:
```dart
WidgetEntry(
  name: '<WidgetName>',              // PascalCase display name
  description: 'Brief description',  // English, one sentence
  category: WidgetCategory.<cat>,    // layout, input, display, navigation, feedback
  routeName: '<widget-name>',        // kebab-case URL slug
  icon: Icons.<icon>,                // Material icon
  createBloc: () => <WidgetName>ConfigBloc(),
  buildPreview: () => const <WidgetName>Preview(),
  buildProperties: () => const <WidgetName>Properties(),
  generateCode: (bloc) => <WidgetName>CodeGenerator.generate(
    (bloc as <WidgetName>ConfigBloc).state,
  ),
),
```

**No route modification needed.** The router uses dynamic `:widgetName` parameter
that resolves against `routeName` in the catalog. Adding a WidgetEntry is sufficient.

## Import Conventions
- Use relative imports within a feature
- Use package imports for cross-feature references
- Barrel files are NOT used (explicit imports for clarity)

## UI Rules
- No emojis in any UI element
- All icons from `Icons.*` (Material Icons)
- English for all user-facing text
- Material 3 dark theme (defined in `lib/app/theme.dart`)
