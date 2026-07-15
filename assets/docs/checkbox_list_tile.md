# CheckboxListTile

A Material Design list tile that combines a `Checkbox` with a tappable `ListTile` layout, providing a built-in title, subtitle, and large touch target for selection controls.

## What is it?

The `CheckboxListTile` widget is a convenience composite that fuses a `Checkbox` with a full-width `ListTile`. Instead of manually positioning a `Checkbox` next to a `Text` label and wrapping them in a `GestureDetector`, you get a single widget that handles layout, tap behavior, and accessibility out of the box. Tapping anywhere on the tile — not just the checkbox control — toggles the checked state, which significantly improves usability on touch screens.

It is the idiomatic Flutter way to build checkbox-based form rows, settings screens, and multi-select lists. The `title` is the primary label; `subtitle` is optional secondary text shown below the title; and `secondary` places an additional widget (such as an icon) on the opposite side of the checkbox. The position of the checkbox relative to the text is controlled by `controlAffinity`.

In Material Design 3, `CheckboxListTile` inherits the updated `Checkbox` appearance — rounded check container, richer color roles — and the tile respects `ThemeData.listTileTheme` for global styling.

## Constructor Signature

```dart
CheckboxListTile({
  Key? key,
  required bool? value,
  required ValueChanged<bool?>? onChanged,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? checkColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
  ShapeBorder? checkboxShape,
  BorderSide? side,
  bool isError = false,
  bool? enabled,
  Widget? title,
  Widget? subtitle,
  bool isThreeLine = false,
  bool? dense,
  Widget? secondary,
  bool selected = false,
  ListTileControlAffinity controlAffinity = ListTileControlAffinity.platform,
  EdgeInsetsGeometry? contentPadding,
  bool tristate = false,
  ShapeBorder? shape,
  Color? tileColor,
  Color? selectedTileColor,
  bool? enableFeedback,
  double? checkboxSemanticLabel,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `bool?` | required | The checked state of the checkbox. `null` is the indeterminate state when `tristate` is `true`. |
| `onChanged` | `ValueChanged<bool?>?` | required | Called when the user taps the tile or the checkbox. Set to `null` to disable. |
| `title` | `Widget?` | `null` | The primary text label for the tile, usually a `Text` widget. |
| `subtitle` | `Widget?` | `null` | Additional descriptive text displayed below the title. |
| `secondary` | `Widget?` | `null` | A widget placed on the opposite side of the tile from the checkbox (e.g., an `Icon`). |
| `controlAffinity` | `ListTileControlAffinity` | platform default | Position of the checkbox: `leading` (left), `trailing` (right), or `platform` (platform convention). |
| `tristate` | `bool` | `false` | Enables a three-state cycle: `false` -> `true` -> `null` (indeterminate). |
| `activeColor` | `Color?` | theme primary | Color of the checkbox when checked. |
| `checkColor` | `Color?` | theme onPrimary | Color of the check mark icon. |
| `tileColor` | `Color?` | `null` | Background color of the entire tile when not selected. |
| `selectedTileColor` | `Color?` | `null` | Background color of the tile when `selected` is `true`. |
| `selected` | `bool` | `false` | When `true`, renders the tile title and icon in the active color (highlight). |
| `dense` | `bool?` | `null` | When `true`, reduces the tile's vertical height for compact list layouts. |
| `isError` | `bool` | `false` | Renders the checkbox in an error visual state. |

## Usage Guidelines

- Use `CheckboxListTile` over a manual `Row(children: [Checkbox(...), Text(...)])` arrangement in any list context — the tile provides correct padding, larger touch targets, and better screen reader support automatically.
- Set `controlAffinity: ListTileControlAffinity.leading` when building multi-select lists where the checkbox is conventionally placed before the label (consistent with many mobile patterns).
- Use the `tristate` property only for hierarchical "select all" controls where a parent checkbox reflects a mixed state of its children. For simple on/off lists, leave `tristate: false`.
- Keep `title` concise. If more context is needed, use `subtitle` for a secondary line rather than wrapping long text in `title`.
- When `onChanged` is `null`, the tile and checkbox are visually disabled. Set `enabled: false` as well to prevent the tile from responding to hover/focus states unexpectedly.
- In settings screens, separate logical groups of `CheckboxListTile` items with dividers or padding rather than running them together without visual grouping.

## Code Example

```dart
// Multi-select permissions list
final Map<String, bool> _permissions = {
  'Camera': false,
  'Microphone': true,
  'Location': false,
};

Column(
  children: _permissions.entries.map((entry) {
    return CheckboxListTile(
      title: Text(entry.key),
      value: entry.value,
      onChanged: (bool? newValue) {
        setState(() {
          _permissions[entry.key] = newValue ?? false;
        });
      },
      controlAffinity: ListTileControlAffinity.leading,
    );
  }).toList(),
)
```

## Related Widgets

- **Checkbox** — use when you need just the checkbox control without the built-in list tile layout and wide tap area.
- **SwitchListTile** — the same composite pattern but with a `Switch` instead of a `Checkbox`; prefer for binary settings that apply immediately.
- **RadioListTile** — combines a `Radio` button with a `ListTile` for mutually exclusive single-choice lists.
- **ListTile** — the base widget underlying `CheckboxListTile`; use directly when you need a custom trailing widget that is not a checkbox.
