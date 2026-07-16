# Switch

A Material Design toggle control that lets users instantly turn a single setting on or off.

## What is it?

The `Switch` widget represents a binary on/off state and is specifically designed for settings that take effect immediately when toggled — without requiring confirmation. Common use cases include enabling dark mode, muting notifications, turning Wi-Fi on or off, or activating any feature in an app's settings screen.

In Material Design 3, the switch was redesigned with a larger thumb, an optional icon inside the thumb (to reinforce the on/off meaning), and updated color roles from the `ColorScheme`. The track and thumb colors are automatically derived from the theme, but can be fully overridden using `WidgetStateProperty` for per-state customization. Flutter also provides `Switch.adaptive`, which renders a native `CupertinoSwitch` on iOS and macOS while using the Material switch on all other platforms.

The `Switch` is stateless — the parent widget manages the `value` and calls `setState` in `onChanged`. For a ready-made layout with a descriptive label, use `SwitchListTile`.

## Constructor Signature

```dart
Switch({
  Key? key,
  required bool value,
  required ValueChanged<bool>? onChanged,
  Color? activeColor,
  Color? activeTrackColor,
  Color? inactiveThumbColor,
  Color? inactiveTrackColor,
  ImageProvider? activeThumbImage,
  ImageErrorListener? onActiveThumbImageError,
  ImageProvider? inactiveThumbImage,
  ImageErrorListener? onInactiveThumbImageError,
  MaterialTapTargetSize? materialTapTargetSize,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  MouseCursor? mouseCursor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  FocusNode? focusNode,
  ValueChanged<bool>? onFocusChange,
  bool autofocus = false,
  WidgetStateProperty<Color?>? thumbColor,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackOutlineColor,
  WidgetStateProperty<double?>? trackOutlineWidth,
  WidgetStateProperty<Icon?>? thumbIcon,
  bool? applyCupertinoTheme,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `bool` | required | Whether the switch is currently on (`true`) or off (`false`). |
| `onChanged` | `ValueChanged<bool>?` | required | Called with the new value when the user toggles the switch. Set to `null` to disable. |
| `activeColor` | `Color?` | theme primary | Color of the thumb when the switch is on. |
| `activeTrackColor` | `Color?` | theme primaryContainer | Color of the track when the switch is on. |
| `inactiveThumbColor` | `Color?` | theme outline | Color of the thumb when the switch is off. |
| `inactiveTrackColor` | `Color?` | theme surfaceContainerHighest | Color of the track when the switch is off. |
| `thumbColor` | `WidgetStateProperty<Color?>?` | `null` | Per-state thumb color control — overrides `activeColor` and `inactiveThumbColor`. |
| `trackColor` | `WidgetStateProperty<Color?>?` | `null` | Per-state track color control — overrides `activeTrackColor` and `inactiveTrackColor`. |
| `thumbIcon` | `WidgetStateProperty<Icon?>?` | `null` | Optional icon displayed inside the thumb, e.g., a check for on and an X for off. |
| `splashRadius` | `double?` | `null` | Radius of the splash overlay around the switch on interaction. |
| `autofocus` | `bool` | `false` | Whether the switch receives focus automatically when the widget tree is built. |
| `dragStartBehavior` | `DragStartBehavior` | `DragStartBehavior.start` | How drag gestures are interpreted at the start. |

## Usage Guidelines

- Use a switch for settings that apply immediately when toggled. If the change requires a save/confirm step, use a `Checkbox` instead.
- Always accompany a switch with a descriptive label. Frame the label as a positive statement (e.g., "Enable notifications" rather than "Disable muting").
- Prefer `SwitchListTile` in settings screens — it provides a pre-built layout with title, subtitle, and correct tap-target sizing.
- Use `Switch.adaptive` when building cross-platform apps to give iOS/macOS users the native Cupertino switch appearance.
- Avoid using switches for multi-select or more-than-two-option scenarios; use `Checkbox`, `Radio`, or `SegmentedButton` instead.
- Ensure sufficient color contrast between the thumb and track in both on and off states to meet WCAG 2.1 AA contrast requirements.

## Code Example

```dart
// Stateful switch in a settings row
bool _notificationsEnabled = true;

SwitchListTile(
  title: const Text('Enable notifications'),
  subtitle: const Text('Receive alerts for new messages'),
  value: _notificationsEnabled,
  onChanged: (bool newValue) {
    setState(() {
      _notificationsEnabled = newValue;
    });
  },
)

// Standalone Switch with thumb icons
Switch(
  value: _notificationsEnabled,
  thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
    if (states.contains(WidgetState.selected)) {
      return const Icon(Icons.check);
    }
    return const Icon(Icons.close);
  }),
  onChanged: (bool newValue) {
    setState(() {
      _notificationsEnabled = newValue;
    });
  },
)
```

## Related Widgets

- **SwitchListTile** — a convenience widget that combines a `Switch` with a `ListTile` layout, ideal for settings screens.
- **Checkbox** — use when the user needs to select one or more items from a group rather than toggle a single setting.
- **Radio** — use for mutually exclusive single-choice selection from a small, visible set of options.
- **SegmentedButton** — use when toggling between two or more named modes rather than a simple binary on/off.
