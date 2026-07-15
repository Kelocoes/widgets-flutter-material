# Buttons (ElevatedButton, OutlinedButton, TextButton)

Material Design buttons let users trigger actions and navigate between screens, with three emphasis levels matching the importance of each action.

## What is it?

Material Design 3 defines a clear hierarchy of button types, each communicating a different level of importance. Flutter implements these through three main classes: `ElevatedButton`, `OutlinedButton`, and `TextButton`. Choosing the right button type helps users understand which actions are primary, secondary, or supplementary at a glance.

`ElevatedButton` is a filled button with a subtle shadow, meant for the single most important action on a screen — such as "Submit" or "Buy Now." `OutlinedButton` has a visible border but no fill, making it suitable for secondary actions that accompany a primary action but should not dominate attention. `TextButton` has neither fill nor border and is used for low-emphasis actions like "Cancel", navigation links, or contextual inline actions.

In Material Design 3, all three variants gained updated shape (fully rounded by default — stadium shape), richer color role assignments from the color scheme, and improved state-layer behavior for hover, press, and focus. Buttons can optionally display a leading icon using the `.icon` named constructor available on each class.

## Constructor Signature

```dart
// ElevatedButton
ElevatedButton({
  Key? key,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool autofocus = false,
  Clip? clipBehavior,
  WidgetStatesController? statesController,
  required Widget child,
  IconAlignment iconAlignment = IconAlignment.start,
})

// OutlinedButton and TextButton share the same constructor signature.
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `onPressed` | `VoidCallback?` | required | Callback invoked when the button is tapped. Set to `null` to disable. |
| `onLongPress` | `VoidCallback?` | `null` | Callback invoked when the button is long-pressed. |
| `child` | `Widget` | required | The label widget displayed inside the button, usually a `Text`. |
| `style` | `ButtonStyle?` | `null` | Overrides the default visual appearance (colors, shape, padding, etc.). |
| `autofocus` | `bool` | `false` | Whether the button is the initial focus target when the widget tree is built. |
| `focusNode` | `FocusNode?` | `null` | An optional focus node to control keyboard focus behavior. |
| `clipBehavior` | `Clip?` | `null` | How to clip the button's content. Rarely needs to be set explicitly. |
| `statesController` | `WidgetStatesController?` | `null` | Provides fine-grained control over the widget's material states. |
| `iconAlignment` | `IconAlignment` | `IconAlignment.start` | Controls whether the icon appears at the start or end (`.icon` constructor only). |

## Usage Guidelines

- Use at most one `ElevatedButton` per screen section. Overusing high-emphasis buttons reduces their visual impact and makes the interface feel chaotic.
- Pair an `ElevatedButton` with an `OutlinedButton` or `TextButton` when two related actions are needed — for example, "Save" (elevated) alongside "Cancel" (text).
- Never disable a button without providing contextual feedback. Use helper text or a `Tooltip` to explain why an action is unavailable.
- Ensure button touch targets meet the 48x48 dp minimum recommended by Material Design 3. Flutter applies this automatically via `MaterialTapTargetSize`.
- Use the `.icon` constructor when adding a leading or trailing icon to reinforce the button's action (e.g., a save icon next to "Save"). Keep label text short — ideally one to two words.
- Avoid placing buttons so close together that users accidentally tap the wrong one; maintain at least 8 dp of spacing between adjacent buttons.

## Code Example

```dart
// Three-button row demonstrating all emphasis levels
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ElevatedButton(
      onPressed: () {},
      child: const Text('Save'),
    ),
    const SizedBox(width: 8),
    OutlinedButton(
      onPressed: () {},
      child: const Text('Preview'),
    ),
    const SizedBox(width: 8),
    TextButton(
      onPressed: () {},
      child: const Text('Cancel'),
    ),
  ],
)

// ElevatedButton with a leading icon
ElevatedButton.icon(
  onPressed: () {},
  icon: const Icon(Icons.upload),
  label: const Text('Upload'),
)
```

## Related Widgets

- **FloatingActionButton** — used for the single primary action of an entire screen, displayed floating above the content rather than inline.
- **IconButton** — a button that shows only an icon without a text label; appropriate for toolbar actions where space is limited.
- **SegmentedButton** — groups two to five mutually exclusive or multi-select options into a single connected control, replacing the deprecated `ToggleButtons`.
- **FilledButton** — a fully filled button variant introduced in Material 3; similar emphasis to `ElevatedButton` but without the shadow, recommended for containers that already have elevation.
