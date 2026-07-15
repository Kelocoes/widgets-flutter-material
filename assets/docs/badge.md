# Badge

A Material Design 3 status indicator overlaid on a child widget to communicate notifications, counts, or status changes.

## What is it?

The `Badge` widget overlays a small colored indicator on top of another widget, typically an icon. It is used to communicate real-time information such as unread message counts, notification numbers, or unseen item indicators. Material Design 3 defines two badge forms: a **small dot** (no label) for indicating the mere presence of new activity, and a **large badge** (with a label) for displaying a count or short status text up to four characters.

Flutter introduced the `Badge` widget as a first-class Material 3 component. Previously, developers had to build badge overlays manually using `Stack` and `Positioned`. The new `Badge` widget handles alignment and offset automatically, and it respects the `BadgeTheme` from the app's `ThemeData` for consistent styling.

The `Badge` is purely a display widget — it does not handle tap interactions. Wrap the entire badged widget in an `IconButton` or `GestureDetector` to make it interactive.

## Constructor Signature

```dart
Badge({
  Key? key,
  Widget? label,
  Widget? child,
  Color? backgroundColor,
  Color? textColor,
  TextStyle? textStyle,
  EdgeInsetsGeometry? padding,
  AlignmentGeometry? alignment,
  Offset? offset,
  bool isLabelVisible = true,
  double? largeSize,
  double? smallSize,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | The base widget the badge is drawn on top of (usually an `Icon`). |
| `label` | `Widget?` | `null` | Content of the badge, typically a `Text`. If `null`, renders as a small dot. |
| `isLabelVisible` | `bool` | `true` | Hides the badge when `false` without removing it from the tree; useful for conditional display. |
| `backgroundColor` | `Color?` | `colorScheme.error` | Fill color of the badge pill or dot. |
| `textColor` | `Color?` | `colorScheme.onError` | Color of the text inside the badge label. |
| `textStyle` | `TextStyle?` | `null` | Custom text style for the badge label. |
| `alignment` | `AlignmentGeometry?` | `AlignmentDirectional(1.2, -1.2)` | Alignment of the badge relative to its `child`. |
| `offset` | `Offset?` | `null` | Additional pixel offset applied after `alignment` to fine-tune position. |
| `largeSize` | `double?` | `16.0` | Height of the badge when a `label` is present. |
| `smallSize` | `double?` | `6.0` | Diameter of the dot badge when `label` is `null`. |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.symmetric(horizontal: 4)` | Internal padding between the badge border and label text. |

## Usage Guidelines

- Use the dot form (no `label`) to indicate that new content exists without specifying a count; use the label form to show an exact number of unread items.
- Cap badge label text at four characters (e.g., `"99+"` instead of `"100"`) to prevent the badge from growing too wide — this matches M3 specification.
- Use `isLabelVisible` to animate badge appearance and disappearance by toggling its value inside a `setState` call, rather than adding or removing the widget.
- The default `backgroundColor` is `colorScheme.error` (red), which provides high contrast and draws attention. Only override this for non-notification use cases where error semantics are inappropriate.
- Ensure the badged area has a sufficient touch target; if the child is an icon-only badge, wrap the `Badge` in an `IconButton` for proper 48 dp tap area.
- Do not place badges on text labels — they should overlay icons, images, or navigation items where visual glanceability is important.

## Code Example

```dart
// Badge showing unread message count on a mail icon
Badge(
  label: const Text('5'),
  backgroundColor: Theme.of(context).colorScheme.error,
  textColor: Theme.of(context).colorScheme.onError,
  child: const Icon(Icons.mail, size: 28),
)
```

## Related Widgets

- **IconButton** — the standard host for a badged icon; provides the correct 48 dp touch target and ink ripple effect.
- **NavigationBar** — M3 bottom navigation; its `destinations` accept `Badge`-wrapped icons to show unread counts per destination.
- **Stack** / **Positioned** — the manual alternative to `Badge` for custom overlay positioning; use when you need full layout control.
