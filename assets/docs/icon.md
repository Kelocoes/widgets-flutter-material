# Icon

A visual glyph widget that renders a single symbol from a font-based icon set, aligned with Material Design 3 iconography principles.

## What is it?

The `Icon` widget draws a single icon from an `IconData` source, most commonly the built-in `Icons` class which provides over 1,000 Material Design icons. Under the hood, each icon is a text character from a special icon font, which means it scales crisply at any resolution — no image assets required.

In Material Design 3, icons are used to communicate actions, statuses, and navigation items in a compact, universally understandable way. The specification distinguishes between filled and outlined icon styles to convey state (e.g., a filled bookmark vs. an outlined one to indicate selection). Flutter supports this through different `IconData` constants in the `Icons` class (e.g., `Icons.bookmark` vs. `Icons.bookmark_border`).

Note that `Icon` is a non-interactive widget. If you need a tappable icon, wrap it in an `IconButton` or use a `GestureDetector`. The widget inherits its default size and color from the nearest `IconTheme` ancestor in the widget tree.

## Constructor Signature

```dart
Icon(
  IconData? icon, {
  Key? key,
  double? size,
  double? fill,
  double? weight,
  double? grade,
  double? opticalSize,
  Color? color,
  List<Shadow>? shadows,
  String? semanticLabel,
  TextDirection? textDirection,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `icon` | `IconData?` | required | The icon glyph to display (e.g., `Icons.home`, `Icons.star`). |
| `size` | `double?` | `24.0` | Width and height of the icon in logical pixels. |
| `color` | `Color?` | inherited | The color to paint the icon. Falls back to `IconTheme.of(context).color`. |
| `fill` | `double?` | `null` | For variable fonts: `0.0` = outlined, `1.0` = filled. |
| `weight` | `double?` | `null` | Stroke weight of the icon glyph (100–700). |
| `grade` | `double?` | `null` | Fine-tune icon emphasis (-25–200). Affects visual weight without changing size. |
| `opticalSize` | `double?` | `null` | Optical size in dp (20–48). Adjusts detail level to match text size. |
| `semanticLabel` | `String?` | `null` | Description announced by accessibility tools in place of a visual icon. |
| `shadows` | `List<Shadow>?` | `null` | Shadows to paint beneath the icon. |

## Usage Guidelines

- Always provide a `semanticLabel` when an icon conveys meaning that is not accompanied by a visible text label, so screen readers can describe it to users with visual impairments.
- Use `IconTheme` at the widget-tree level to set a consistent icon size and color across a group of icons, rather than setting `size` and `color` on each individual icon.
- Follow M3 guidelines: use filled icon variants (e.g., `Icons.home`) for selected/active states and outlined variants (e.g., `Icons.home_outlined`) for unselected states, particularly in `NavigationBar` and `NavigationRail`.
- Avoid making `Icon` itself interactive — use `IconButton` to get proper ink splash feedback, hit-area padding, and accessibility semantics for tap actions.
- Do not hardcode `color` values; reference `Theme.of(context).colorScheme` to keep icons consistent across light and dark themes.

## Code Example

```dart
// Icon that adapts to the theme's primary color
Icon(
  Icons.favorite,
  size: 32.0,
  color: Theme.of(context).colorScheme.primary,
  semanticLabel: 'Favorite',
)
```

## Related Widgets

- **IconButton** — wraps `Icon` in an interactive button with splash effect and standard touch target; the correct choice for tappable icons.
- **ImageIcon** — displays an icon from an `ImageProvider` (e.g., a PNG asset); use when the symbol is not available in the Material icon font.
- **IconTheme** — ancestor widget that provides default `size`, `color`, and font variable settings to all descendant `Icon` widgets.
