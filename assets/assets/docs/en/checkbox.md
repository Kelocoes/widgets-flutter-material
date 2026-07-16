# Checkbox

A Material Design selection control that lets users independently toggle one or more options on or off within a set.

## What is it?

The `Checkbox` widget is a small, square interactive control that represents a boolean state — checked, unchecked, or, when tristate is enabled, indeterminate. Unlike `Radio`, each checkbox in a group operates independently, allowing users to select any combination of options. This makes checkboxes ideal for feature toggles, consent forms, permission lists, and multi-select filter panels.

In Material Design 3, the checkbox received a visual refresh with updated corner rounding on the check container, richer color roles drawn from the theme's color scheme, and cleaner state-layer animations. The `Checkbox` widget in Flutter respects the `ThemeData.checkboxTheme` for global styling and supports per-instance overrides through direct properties.

The `Checkbox` is a stateless widget from a rendering perspective — the parent widget is always responsible for holding the `value` and calling `setState` in response to `onChanged`. A convenient alternative that bundles a checkbox with a descriptive label and list tile layout is `CheckboxListTile`.

## Constructor Signature

```dart
Checkbox({
  Key? key,
  required bool? value,
  bool tristate = false,
  required ValueChanged<bool?>? onChanged,
  MouseCursor? mouseCursor,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? checkColor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
  OutlinedBorder? shape,
  BorderSide? side,
  bool isError = false,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `bool?` | required | The current checked state. `null` represents the indeterminate state when `tristate` is true. |
| `onChanged` | `ValueChanged<bool?>?` | required | Called when the user taps the checkbox. Set to `null` to disable. |
| `tristate` | `bool` | `false` | When `true`, the value can cycle through `false`, `true`, and `null` (indeterminate). |
| `activeColor` | `Color?` | theme primary | Background color of the checkbox when checked. |
| `checkColor` | `Color?` | theme onPrimary | Color of the check mark icon when the box is checked. |
| `fillColor` | `WidgetStateProperty<Color?>?` | `null` | Fine-grained color control across all material states (hovered, pressed, etc.). |
| `overlayColor` | `WidgetStateProperty<Color?>?` | `null` | Color of the ripple/splash overlay on interaction. |
| `splashRadius` | `double?` | `null` | Radius of the circular ripple splash around the checkbox. |
| `isError` | `bool` | `false` | When `true`, renders the checkbox in an error/warning visual state. |
| `shape` | `OutlinedBorder?` | rounded square | The shape of the checkbox container. |
| `side` | `BorderSide?` | `null` | The border style drawn around the unchecked checkbox. |
| `materialTapTargetSize` | `MaterialTapTargetSize?` | theme default | Controls the minimum size of the interactive tap target. |

## Usage Guidelines

- Use checkboxes when users need to select multiple independent items from a list. For mutually exclusive single-choice selection, use `Radio` instead.
- Always pair a checkbox with a visible text label. A standalone uncaptioned checkbox is inaccessible — screen readers and sighted users alike need context.
- Keep the label short and action-oriented (e.g., "Receive notifications" rather than "Notifications enabled or not").
- Use the `tristate` property to represent a "select all / partial / none" state in hierarchical lists (parent checkbox reflecting children's mixed states).
- Ensure the tap target meets the 48x48 dp minimum. The `materialTapTargetSize` property can be set to `MaterialTapTargetSize.padded` to enforce this even when the visual size is small.
- Group related checkboxes vertically with consistent alignment. Avoid mixing horizontal and vertical checkbox groups on the same form.

## Code Example

```dart
// Stateful checkbox with label
bool _isChecked = false;

CheckboxListTile(
  title: const Text('Accept terms and conditions'),
  value: _isChecked,
  onChanged: (bool? newValue) {
    setState(() {
      _isChecked = newValue ?? false;
    });
  },
)

// Standalone Checkbox
Checkbox(
  value: _isChecked,
  onChanged: (bool? newValue) {
    setState(() {
      _isChecked = newValue ?? false;
    });
  },
)
```

## Related Widgets

- **CheckboxListTile** — combines a `Checkbox` with a `ListTile` for a pre-built layout that includes a title, subtitle, and proper tap-target sizing.
- **Radio** — use when only one option from a group can be selected at a time (mutually exclusive choices).
- **Switch** — a toggle control better suited for binary on/off settings that take effect immediately.
- **FilterChip** — an alternative for multi-select filtering in compact, chip-based UIs.
