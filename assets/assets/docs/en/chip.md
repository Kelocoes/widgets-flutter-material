# Chip

A compact Material Design 3 element that represents an attribute, filter, action, or user input in a small pill-shaped container.

## What is it?

The `Chip` widget is a versatile, compact component used to display discrete pieces of information or offer actions within a bounded space. Material Design 3 defines four chip variants, each serving a distinct purpose: **Assist chips** suggest contextual actions; **Filter chips** represent toggle-able filter options; **Input chips** display user-entered tags that can be removed; and **Suggestion chips** offer dynamic alternatives.

In Flutter, the base `Chip` widget corresponds most closely to an Input chip — a non-interactive label that can carry an avatar and a delete icon. For interactive scenarios, use `FilterChip` (toggleable), `ActionChip` (triggers an action), or `ChoiceChip` (single-selection from a group). All chip types share the same underlying properties but differ in their interactivity and default M3 styling.

Chips are ideal for compact spaces such as search bars, tag lists, and filter panels. They should not replace buttons for primary actions — buttons are more prominent and discoverable.

## Constructor Signature

```dart
Chip({
  Key? key,
  Widget? avatar,
  required Widget label,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  Widget? deleteIcon,
  VoidCallback? onDeleted,
  Color? deleteIconColor,
  String? deleteButtonTooltipMessage,
  BorderSide? side,
  OutlinedBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialStateProperty<Color?>? color,
  Color? backgroundColor,
  EdgeInsetsGeometry? padding,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? materialTapTargetSize,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  IconThemeData? iconTheme,
  Color? selectedColor,
  String? tooltip,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `label` | `Widget` | required | Primary content of the chip, typically a `Text` widget. |
| `avatar` | `Widget?` | `null` | Optional leading widget (e.g., `CircleAvatar`, `Icon`) shown before the label. |
| `onDeleted` | `VoidCallback?` | `null` | Callback when the delete icon is pressed. If set, a delete icon appears automatically. |
| `deleteIcon` | `Widget?` | `Icon(Icons.cancel)` | Custom widget for the delete affordance; only visible when `onDeleted` is set. |
| `deleteIconColor` | `Color?` | `null` | Color of the delete icon. |
| `backgroundColor` | `Color?` | `null` | Background fill color of the chip. |
| `shape` | `OutlinedBorder?` | `StadiumBorder` | Border shape; defaults to a fully rounded pill shape per M3. |
| `elevation` | `double?` | `0.0` | Shadow elevation of the chip. |
| `padding` | `EdgeInsetsGeometry?` | theme value | Internal padding between the chip border and its content. |
| `labelStyle` | `TextStyle?` | `null` | Text style applied to the `label` widget. |
| `side` | `BorderSide?` | `null` | The border stroke drawn around the chip. |

## Usage Guidelines

- Use `FilterChip` instead of `Chip` when the chip must be toggled on or off — `Chip` itself does not manage a selected/unselected state.
- Keep chip labels short — one to three words. If the label is long, consider a different component such as a `ChoiceChip` group or a dropdown.
- When chips represent user-added tags (input chips), always provide `onDeleted` so users can remove them, and show a delete icon.
- Place chips in a `Wrap` widget rather than a `Row` so they reflow naturally onto the next line when the available width is exceeded.
- Ensure chip touch targets are at least 48 x 48 dp; use `materialTapTargetSize: MaterialTapTargetSize.padded` if the chip appears too small.
- Do not use chips as the primary call-to-action — use `ElevatedButton` or `FilledButton` for important actions.

## Code Example

```dart
// An input chip representing a selected tag, removable by the user
Chip(
  avatar: CircleAvatar(
    backgroundColor: Colors.blue.shade100,
    child: const Text('F'),
  ),
  label: const Text('Flutter'),
  onDeleted: () {
    // Remove the chip from the list
  },
)
```

## Related Widgets

- **FilterChip** — a toggleable chip variant for filter states; shows a checkmark when selected, following M3 filter chip guidelines.
- **ActionChip** — an interactive chip that triggers an action on tap; equivalent to a compact button.
- **ChoiceChip** — used in a set where only one chip can be selected at a time; equivalent to a radio button group in chip form.
- **InputChip** — the M3 input chip variant representing user-entered content; supports avatar, label, and delete icon simultaneously.
