# ListTile

A Material Design 3 single-row list item that provides a standardized layout for a leading widget, title, subtitle, and trailing widget.

## What is it?

`ListTile` is one of the most commonly used widgets in Flutter. It renders a fixed-height row following the Material Design specification for list items, automatically handling padding and alignment between a leading element (icon or avatar), a primary title, an optional subtitle, and an optional trailing element (icon, switch, or text).

In Material Design 3, list items are used inside scrollable `ListView` containers to present collections of related data — contacts, settings, messages, or results. M3 defines three line variants: one-line (title only), two-line (title + subtitle), and three-line (title + two-line subtitle). `ListTile` supports all three via the `subtitle` and `isThreeLine` properties.

`ListTile` integrates with Material ink effects: when `onTap` is provided, the tile displays a ripple splash that respects the tile's `shape`. It also adapts its padding and height to the `ListTileTheme` defined in the app's `ThemeData`, making it easy to style all tiles consistently without modifying each one.

## Constructor Signature

```dart
ListTile({
  Key? key,
  Widget? leading,
  Widget? title,
  Widget? subtitle,
  Widget? trailing,
  bool isThreeLine = false,
  bool? dense,
  VisualDensity? visualDensity,
  ShapeBorder? shape,
  ListTileStyle? style,
  Color? selectedColor,
  Color? iconColor,
  Color? textColor,
  EdgeInsetsGeometry? contentPadding,
  bool enabled = true,
  GestureTapCallback? onTap,
  GestureLongPressCallback? onLongPress,
  bool selected = false,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Color? tileColor,
  Color? selectedTileColor,
  bool? enableFeedback,
  double? horizontalTitleGap,
  double? minVerticalPadding,
  double? minLeadingWidth,
  ListTileTitleAlignment? titleAlignment,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget?` | `null` | Primary content, typically a `Text` widget. |
| `subtitle` | `Widget?` | `null` | Secondary content displayed below the title. |
| `leading` | `Widget?` | `null` | Widget shown before the title (icon, avatar, image). |
| `trailing` | `Widget?` | `null` | Widget shown after the title (icon, switch, checkbox). |
| `onTap` | `GestureTapCallback?` | `null` | Callback when the tile is tapped; enables the ink ripple effect. |
| `selected` | `bool` | `false` | If `true`, renders title and icons in `selectedColor` (or the theme's primary color). |
| `tileColor` | `Color?` | `null` | Background color when the tile is not selected. |
| `selectedTileColor` | `Color?` | `null` | Background color when `selected` is `true`. |
| `dense` | `bool?` | `null` | If `true`, reduces the tile's vertical height for denser lists. |
| `isThreeLine` | `bool` | `false` | Forces the tile to reserve space for three lines of text. |
| `contentPadding` | `EdgeInsetsGeometry?` | `EdgeInsets.symmetric(horizontal: 16)` | Internal padding between the tile border and its content. |
| `shape` | `ShapeBorder?` | `null` | Ink splash shape and background shape of the tile. |

## Usage Guidelines

- Use `ListTile` inside a `ListView` or `Column` for displaying collections of items — it provides correct M3 padding and touch targets out of the box.
- Always provide `onTap` (even if empty) to enable the ink ripple that communicates interactivity to the user.
- Use `leading` with a `CircleAvatar` or `Icon` to visually distinguish items; keep the leading widget within the standard 40 dp width.
- For items that perform navigation, combine `ListTile` with a trailing `Icon(Icons.chevron_right)` to signal that tapping opens a new screen.
- Set `selected: true` and `selectedTileColor` together to highlight the active item in a navigation list or side drawer.
- Avoid placing too much content in `subtitle` — keep it to one or two lines. If you need more detail, navigate to a detail screen on tap.

## Code Example

```dart
// A contact-style list tile with avatar, name, and phone number
ListTile(
  leading: const CircleAvatar(
    child: Text('AB'),
  ),
  title: const Text('Alice Brown'),
  subtitle: const Text('+1 (555) 000-0000'),
  trailing: const Icon(Icons.call),
  onTap: () {
    // Handle call action
  },
)
```

## Related Widgets

- **ExpansionTile** — a `ListTile` that expands to show additional child widgets when tapped; useful for accordion-style sections.
- **CheckboxListTile** — a `ListTile` with a built-in `Checkbox` as the trailing widget; handles selection state automatically.
- **SwitchListTile** — a `ListTile` with a built-in `Switch`; commonly used in settings screens.
- **CircleAvatar** — the standard widget for the `leading` slot when displaying user profile images or initials.
