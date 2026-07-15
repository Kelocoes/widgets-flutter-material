# Slider

A Material Design control that lets users select a single numeric value by dragging a thumb along a track.

## What is it?

The `Slider` widget allows users to pick a value from a continuous or discrete range by sliding a thumb along a horizontal track. It is well-suited for settings where the input is inherently analog and where both the direction and approximate magnitude of a value matter — such as adjusting volume, brightness, playback speed, or a price budget.

A `Slider` can operate in continuous mode (any value within `min`..`max`) or discrete mode (snapping to specific increments defined by `divisions`). When `divisions` is set and a `label` is provided, a floating tooltip appears above the thumb while the user is dragging, showing the current value. The `label` is a `String` that you compute from the current value — for example, using `.toStringAsFixed(1)` or a unit suffix.

In Material Design 3, the slider track gained distinct active and inactive segments with rounded caps, and the thumb became a larger pill-shaped handle with a value indicator that changes shape. Flutter's `Slider` automatically adapts to the active `ThemeData` and `SliderThemeData`, allowing deep customization of every visual component without writing a custom widget.

## Constructor Signature

```dart
Slider({
  Key? key,
  required double value,
  double? secondaryTrackValue,
  required ValueChanged<double>? onChanged,
  ValueChanged<double>? onChangeStart,
  ValueChanged<double>? onChangeEnd,
  double min = 0.0,
  double max = 1.0,
  int? divisions,
  String? label,
  Color? activeColor,
  Color? inactiveColor,
  Color? secondaryActiveColor,
  Color? thumbColor,
  WidgetStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  SemanticFormatterCallback? semanticFormatterCallback,
  FocusNode? focusNode,
  bool autofocus = false,
  SliderInteraction? allowedInteraction,
  bool? useCupertinoCheckmarkStyle,
  String? year2023Behavior,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `double` | required | The currently selected value. Must be within `min`..`max`. |
| `onChanged` | `ValueChanged<double>?` | required | Called continuously as the user drags. Set to `null` to disable. |
| `min` | `double` | `0.0` | The smallest selectable value. |
| `max` | `double` | `1.0` | The largest selectable value. |
| `divisions` | `int?` | `null` | Number of discrete steps. When `null`, the slider is continuous. |
| `label` | `String?` | `null` | Text shown in the floating tooltip above the thumb during drag. Only visible when `divisions` is set. |
| `activeColor` | `Color?` | theme primary | Color of the track between `min` and the current value, and of the thumb. |
| `inactiveColor` | `Color?` | theme surfaceContainerHighest | Color of the track between the current value and `max`. |
| `secondaryTrackValue` | `double?` | `null` | Optional second track fill endpoint, useful for buffering indicators (e.g., video progress). |
| `onChangeStart` | `ValueChanged<double>?` | `null` | Called once when the user starts dragging. |
| `onChangeEnd` | `ValueChanged<double>?` | `null` | Called once when the user finishes dragging. |
| `semanticFormatterCallback` | `SemanticFormatterCallback?` | `null` | Formats the value for accessibility/screen reader announcements. |

## Usage Guidelines

- Display the current numeric value near the slider (e.g., in a `Text` widget) so users always know the exact selection, especially for precision-sensitive settings.
- Use `onChangeEnd` to trigger expensive operations (such as network requests or database writes) so they only fire once per drag gesture, not on every intermediate movement.
- Set `divisions` only when discrete steps genuinely make sense (e.g., font size 10–30 in steps of 2). Avoid forcing discrete steps on inherently continuous values like volume.
- Provide a meaningful `label` when `divisions` is set. Use units in the label string (e.g., `'${value.round()} px'`) so the tooltip is self-explanatory.
- Supply a `semanticFormatterCallback` to give screen readers a meaningful spoken description of the current value (e.g., `'75 percent'` instead of `'0.75'`).
- Avoid placing a slider in a vertically scrollable parent without proper gesture handling — drag conflicts can make the control difficult to use.

## Code Example

```dart
// Continuous slider displaying its value
double _volume = 0.5;

Column(
  children: [
    Slider(
      value: _volume,
      min: 0.0,
      max: 1.0,
      onChanged: (double newValue) {
        setState(() => _volume = newValue);
      },
    ),
    Text('Volume: ${(_volume * 100).round()}%'),
  ],
)

// Discrete slider with tooltip label
double _fontSize = 16;

Slider(
  value: _fontSize,
  min: 10,
  max: 30,
  divisions: 10,
  label: '${_fontSize.round()} sp',
  onChanged: (double newValue) {
    setState(() => _fontSize = newValue);
  },
)
```

## Related Widgets

- **RangeSlider** — an extension of `Slider` with two thumbs for selecting a value range (minimum and maximum), ideal for filter panels.
- **TextField** — use when the user needs to type an exact numeric value rather than selecting from a range approximately.
- **DropdownButton** — use for discrete, named choices where a slider's continuum does not apply.
