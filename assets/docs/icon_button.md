# IconButton

A Material Design button that displays a single icon and triggers an action when tapped, used for compact, icon-only interactions.

## What is it?

The `IconButton` widget renders a pressable icon with an ink splash effect on a transparent background. It is primarily used in `AppBar` actions, toolbars, cards, and lists where space is limited and the icon itself communicates the action clearly enough without a text label. Accessibility is maintained via the `tooltip` property, which screen readers announce when the button receives focus.

In Material Design 3, `IconButton` was expanded to support four distinct variants through named constructors: **Standard** (default — transparent background), **Filled** (`IconButton.filled` — solid `primary` background), **Filled Tonal** (`IconButton.filledTonal` — `secondaryContainer` background), and **Outlined** (`IconButton.outlined` — transparent with a visible border). These variants allow icon buttons to carry varying levels of visual emphasis, similar to how `ElevatedButton`, `FilledButton`, `OutlinedButton`, and `TextButton` serve different emphasis levels for labeled buttons.

The `selected` property enables a stateful toggle behavior — when `true`, the button renders using the `selectedIcon` (if provided) and adopts a visually distinct filled/active state defined by the variant's style. This makes `IconButton` suitable for like/bookmark/favorite toggles.

## Constructor Signature

```dart
IconButton({
  Key? key,
  double? iconSize,
  VisualDensity? visualDensity,
  EdgeInsetsGeometry? padding,
  AlignmentGeometry? alignment,
  double? splashRadius,
  Color? color,
  Color? focusColor,
  Color? hoverColor,
  Color? highlightColor,
  Color? splashColor,
  Color? disabledColor,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  FocusNode? focusNode,
  bool autofocus = false,
  String? tooltip,
  bool? enableFeedback,
  BoxConstraints? constraints,
  ButtonStyle? style,
  bool? isSelected,
  Widget? selectedIcon,
  required Widget icon,
})

// Variants: IconButton.filled(...), IconButton.filledTonal(...), IconButton.outlined(...)
// All share the same parameters as the default constructor.
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `icon` | `Widget` | required | The icon widget to display, typically `Icon(Icons.someIcon)`. |
| `onPressed` | `VoidCallback?` | required | Called when the button is tapped. Set to `null` to disable. |
| `tooltip` | `String?` | `null` | Descriptive text shown on long press and read by screen readers. Essential for accessibility. |
| `iconSize` | `double?` | `24.0` | The size of the icon in logical pixels. |
| `color` | `Color?` | theme onSurfaceVariant | The color applied to the icon when enabled. |
| `disabledColor` | `Color?` | theme onSurface (38%) | The icon color when the button is disabled (`onPressed` is `null`). |
| `style` | `ButtonStyle?` | `null` | Full `ButtonStyle` override for precise control of colors, shape, and padding. |
| `isSelected` | `bool?` | `null` | When provided, enables toggle behavior — `true` renders the selected visual state. |
| `selectedIcon` | `Widget?` | `null` | Icon to display when `isSelected` is `true`. Defaults to `icon` if not set. |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.all(8.0)` | Padding around the icon inside the tap target. |
| `constraints` | `BoxConstraints?` | min 48x48 dp | Size constraints for the button. The default ensures a 48 dp minimum tap target. |

## Usage Guidelines

- Always set `tooltip` on every `IconButton`. Without it, the action is invisible to screen readers and to users who are unfamiliar with the icon's meaning.
- Choose the correct M3 variant for the needed emphasis: use Standard for toolbar/navigation actions, Filled for the most prominent actions in a card or dialog, Filled Tonal for secondary prominence, and Outlined for bordered toggle states.
- Use `isSelected` and `selectedIcon` to implement stateful toggles (e.g., a favorite button that switches between an outlined and filled heart icon) rather than rebuilding the widget with different icons manually.
- Maintain the 48 dp minimum touch target. If you reduce `iconSize` for a compact layout, leave the `constraints` and `padding` at their defaults so the tap target remains accessible.
- When placing multiple icon buttons in a row (e.g., in an `AppBar`), keep them spaced consistently. The default 8 dp padding already provides natural spacing between adjacent buttons.
- Avoid using `IconButton` for actions that require a text label to be understood. If the icon alone is ambiguous in the context of your app, use an `ElevatedButton.icon` or `TextButton.icon` that includes a label.

## Code Example

```dart
// Standard icon button in an AppBar
AppBar(
  title: const Text('My App'),
  actions: [
    IconButton(
      icon: const Icon(Icons.share),
      tooltip: 'Share',
      onPressed: () {
        // Handle share
      },
    ),
  ],
)

// Filled toggle icon button (like/unlike)
bool _isLiked = false;

IconButton.filled(
  isSelected: _isLiked,
  icon: const Icon(Icons.favorite_border),
  selectedIcon: const Icon(Icons.favorite),
  tooltip: _isLiked ? 'Unlike' : 'Like',
  onPressed: () {
    setState(() => _isLiked = !_isLiked);
  },
)
```

## Related Widgets

- **ElevatedButton.icon / TextButton.icon** — use when the action needs a text label alongside the icon for clarity.
- **FloatingActionButton** — use for the single most prominent action on an entire screen, not for secondary or toolbar actions.
- **PopupMenuButton** — use when tapping an icon should reveal a dropdown list of multiple actions rather than triggering a single action.
- **InkWell / InkResponse** — use for custom pressable areas with ink effects when neither `IconButton` nor a labeled button fits the design.
