# ExpansionTile

A Material Design list tile that expands and collapses to reveal or hide a set of child widgets, implementing an accordion pattern.

## What is it?

`ExpansionTile` combines the familiar `ListTile` header with an animated expand/collapse mechanism. When the user taps the tile, it toggles between a collapsed state (showing only the header) and an expanded state (revealing the `children` list below). The expand/collapse animation is smooth and driven by the `AnimationController` built into the widget.

This widget is a direct Flutter implementation of the accordion pattern described in Material Design, useful for FAQ sections, settings panels, nested navigation menus, and any UI where progressive disclosure helps manage information density. Unlike a simple `ListTile` with a manual expansion state, `ExpansionTile` manages its own open/closed state internally (or can be controlled externally via `ExpansionTileController`).

Material Design 3 does not have a dedicated "ExpansionTile" component spec, but it aligns with the concept of expandable list items described in the navigation and lists guidelines. The widget respects the app's `ExpansionTileTheme` for consistent styling across all tiles.

## Constructor Signature

```dart
ExpansionTile({
  Key? key,
  Widget? leading,
  required Widget title,
  Widget? subtitle,
  ValueChanged<bool>? onExpansionChanged,
  List<Widget> children = const [],
  Widget? trailing,
  bool showTrailingIcon = true,
  bool initiallyExpanded = false,
  bool maintainState = false,
  EdgeInsetsGeometry? tilePadding,
  CrossAxisAlignment? expandedCrossAxisAlignment,
  EdgeInsetsGeometry? childrenPadding,
  Color? backgroundColor,
  Color? collapsedBackgroundColor,
  Color? textColor,
  Color? collapsedTextColor,
  Color? iconColor,
  Color? collapsedIconColor,
  ShapeBorder? shape,
  ShapeBorder? collapsedShape,
  Clip? clipBehavior,
  ListTileControlAffinity? controlAffinity,
  ExpansionTileController? controller,
  bool dense = false,
  VisualDensity? visualDensity,
  bool? enableFeedback,
  bool enabled = true,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget` | required | Primary header content, typically a `Text`. |
| `children` | `List<Widget>` | `[]` | Widgets revealed when the tile is expanded. |
| `leading` | `Widget?` | `null` | Widget displayed before the title (icon, image, avatar). |
| `subtitle` | `Widget?` | `null` | Secondary text below the title in the header. |
| `initiallyExpanded` | `bool` | `false` | Whether the tile starts in the expanded state. |
| `onExpansionChanged` | `ValueChanged<bool>?` | `null` | Callback receiving `true` when expanded, `false` when collapsed. |
| `backgroundColor` | `Color?` | `null` | Background color of the tile and children area when expanded. |
| `collapsedBackgroundColor` | `Color?` | `null` | Background color of the tile when collapsed. |
| `textColor` | `Color?` | `null` | Color of title text when expanded. |
| `collapsedTextColor` | `Color?` | `null` | Color of title text when collapsed. |
| `iconColor` | `Color?` | `null` | Color of the trailing arrow icon when expanded. |
| `childrenPadding` | `EdgeInsetsGeometry?` | `null` | Padding applied around the `children` area. |
| `controlAffinity` | `ListTileControlAffinity?` | `platform` | Position of the expand arrow: `leading`, `trailing`, or `platform`. |
| `maintainState` | `bool` | `false` | If `true`, children remain in the tree when collapsed (preserves state). |
| `controller` | `ExpansionTileController?` | `null` | External controller to programmatically expand or collapse the tile. |

## Usage Guidelines

- Use `maintainState: true` if the `children` contain stateful widgets (e.g., form fields, scroll positions) that should not reset when the tile is collapsed.
- Use `ExpansionTileController` to programmatically expand or collapse a tile from outside the widget, such as from a button that expands all sections at once.
- Set `childrenPadding: EdgeInsets.symmetric(horizontal: 16)` for children that contain text, to align them with the tile's title and match M3 indentation.
- Avoid nesting `ExpansionTile` more than two levels deep — deeply nested expansion tiles can confuse users and indicate that the information architecture needs rethinking.
- Use `onExpansionChanged` to track analytics events or to ensure that only one tile in a group is expanded at a time (implementing exclusive accordion behavior).
- Do not put large or complex widget trees in `children` without `maintainState: true` — repeated build/dispose cycles can cause noticeable jank.

## Code Example

```dart
// FAQ-style expansion tile
ExpansionTile(
  leading: const Icon(Icons.question_answer),
  title: const Text('What is Flutter?'),
  subtitle: const Text('Tap to learn more'),
  childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  children: const [
    Text(
      'Flutter is Google\'s UI toolkit for building natively compiled '
      'applications for mobile, web, and desktop from a single codebase.',
    ),
  ],
)
```

## Related Widgets

- **ListTile** — the base component that `ExpansionTile` extends; use `ListTile` when the row is not expandable.
- **ExpansionPanelList** — a Material widget that manages a group of exclusive expansion panels; each panel can only be expanded one at a time.
- **AnimatedCrossFade** — a lower-level alternative for custom expand/collapse animations between two widgets.
- **Stepper** — another M3 progressive disclosure widget; use when collapsible sections represent sequential steps.