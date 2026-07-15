# FloatingActionButton

A Material Design button that floats above the screen content to represent the single most prominent action on a page.

## What is it?

The `FloatingActionButton` (FAB) is a circular or extended button that sits above the main UI content — typically anchored to the bottom-right corner of a `Scaffold`. It is reserved for the one action that is most important and most frequently used on the current screen, such as composing a new message, adding an item, or starting a recording. Because of its visual prominence (it floats with an elevation shadow), it should never be used for generic or low-priority actions.

In Material Design 3, the FAB comes in four variants: **Small** (`FloatingActionButton.small`), **Standard** (`FloatingActionButton`), **Large** (`FloatingActionButton.large`), and **Extended** (`FloatingActionButton.extended`). Each occupies a different amount of visual space. The Extended FAB — which includes a text label alongside the icon — is preferred over the standard circular form when horizontal space is available, as the label provides additional context without relying on a tooltip.

M3 FABs use the `ColorScheme.primaryContainer` and `ColorScheme.onPrimaryContainer` roles by default, giving them a distinctive appearance that is clearly differentiated from regular buttons. The shape default is a rounded rectangle (large corner radius) rather than a perfect circle, reflecting the M3 design language.

## Constructor Signature

```dart
// Standard FAB
FloatingActionButton({
  Key? key,
  Widget? child,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag = const _DefaultHeroTag(),
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  bool mini = false,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  bool? enableFeedback,
  bool isExtended = false,
})

// Extended FAB
FloatingActionButton.extended({
  Key? key,
  required VoidCallback? onPressed,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  required Widget label,
  Widget? icon,
  double? elevation,
  ShapeBorder? shape,
  bool isExtended = true,
  // ... other shared parameters
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `onPressed` | `VoidCallback?` | required | Callback when the FAB is tapped. Set to `null` to disable (not recommended — hide instead). |
| `child` | `Widget?` | `null` | The icon widget displayed inside the FAB (usually an `Icon`). |
| `tooltip` | `String?` | `null` | Text shown on long press, essential for accessibility on icon-only FABs. |
| `backgroundColor` | `Color?` | `ColorScheme.primaryContainer` | The FAB's fill color. |
| `foregroundColor` | `Color?` | `ColorScheme.onPrimaryContainer` | Color for the icon and label text. |
| `elevation` | `double?` | `6.0` | Shadow depth when the FAB is not focused or hovered. |
| `highlightElevation` | `double?` | `12.0` | Shadow depth when the FAB is pressed. |
| `shape` | `ShapeBorder?` | `RoundedRectangleBorder(...)` | The FAB's border shape. In M3 the default is a large-radius rounded rectangle. |
| `mini` | `bool` | `false` | When `true`, renders a smaller 40x40 dp FAB (deprecated; prefer `FloatingActionButton.small`). |
| `heroTag` | `Object?` | default tag | Used for hero animations. Set unique tags if you have multiple FABs on the same route. |
| `isExtended` | `bool` | `false` | When `true`, the FAB displays a text label alongside the icon (stadium shape). |

## Usage Guidelines

- Use only one FAB per screen. If a screen genuinely requires two primary actions, reconsider the layout — one action may belong in an `AppBar` action or a secondary button.
- Always set `tooltip` on icon-only FABs. Screen readers will announce the tooltip text instead of the icon, which is the only textual description of the action.
- Prefer the Extended FAB when the action label helps users understand the button's purpose on first use. Switch to the standard circular FAB on scroll (using `AnimatedSwitcher` or `isExtended` changes) to save space.
- Do not disable the FAB by passing `onPressed: null`. If the action is unavailable, hide the FAB entirely or navigate the user to a state where it becomes available.
- Set a unique `heroTag` for each FAB if you navigate between screens that both display a FAB — otherwise Flutter will attempt a shared-element hero transition between the two and may throw an error.
- Anchor the FAB using `Scaffold.floatingActionButtonLocation` for precise positioning (e.g., `FloatingActionButtonLocation.centerFloat` for a centered layout).

## Code Example

```dart
// Standard FAB in a Scaffold
Scaffold(
  appBar: AppBar(title: const Text('Inbox')),
  floatingActionButton: FloatingActionButton(
    tooltip: 'Compose new message',
    onPressed: () {
      // Open compose screen
    },
    child: const Icon(Icons.edit_outlined),
  ),
  body: const MessageList(),
)

// Extended FAB that collapses on scroll
FloatingActionButton.extended(
  onPressed: () {},
  icon: const Icon(Icons.add),
  label: const Text('New Task'),
)
```

## Related Widgets

- **ElevatedButton** — for inline primary actions within the page content, not floating above it.
- **IconButton** — for icon-only actions in toolbars or app bars without the prominent floating style.
- **BottomAppBar** — often used together with a FAB docked or notched into the bottom navigation bar.
- **SpeedDial** (third-party) — a pattern that reveals multiple sub-actions from a single FAB; not a built-in Flutter widget.
