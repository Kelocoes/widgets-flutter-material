# NavigationRail

A Material Design side navigation component for medium and large screens that displays destinations vertically alongside the main content.

## What is it?

`NavigationRail` provides a compact vertical navigation bar that runs along the left side of the screen. It is designed for use on tablets, foldable devices, and desktop windows where there is enough horizontal space to show navigation and content simultaneously. Each destination is represented by a `NavigationRailDestination`, which holds an icon and an optional label.

The rail can be displayed in two modes: collapsed (showing icons only with an optional label below) or extended (showing icons with labels side-by-side, triggered by setting `extended: true`). The `labelType` property gives finer control over when labels appear when the rail is not extended.

The standard Material Design 3 responsive pattern is to render a `NavigationBar` at the bottom on small screens (width < 600 dp) and switch to a `NavigationRail` on medium screens (600–1200 dp) and a `NavigationDrawer` on large screens (> 1200 dp). Implement this switch using `LayoutBuilder` or the `adaptive_breakpoints` package.

## Constructor Signature

```dart
NavigationRail({
  Key? key,
  Color? backgroundColor,
  bool extended = false,
  Widget? leading,
  Widget? trailing,
  required List<NavigationRailDestination> destinations,
  required int? selectedIndex,
  void Function(int)? onDestinationSelected,
  double? elevation,
  double? groupAlignment,
  NavigationRailLabelType? labelType,
  TextStyle? unselectedLabelTextStyle,
  TextStyle? selectedLabelTextStyle,
  IconThemeData? unselectedIconTheme,
  IconThemeData? selectedIconTheme,
  double? minWidth,
  double? minExtendedWidth,
  bool? useIndicator,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `destinations` | `List<NavigationRailDestination>` | required | Vertical list of navigation destinations. |
| `selectedIndex` | `int?` | required | Index of the currently active destination. |
| `onDestinationSelected` | `void Function(int)?` | `null` | Callback fired when the user taps a destination. |
| `extended` | `bool` | `false` | When `true`, the rail widens to show labels beside icons. |
| `labelType` | `NavigationRailLabelType?` | `none` | Controls label visibility: `all`, `selected`, or `none`. |
| `leading` | `Widget?` | `null` | Widget placed above the destinations (e.g., a FAB or toggle button). |
| `trailing` | `Widget?` | `null` | Widget placed below the destinations (e.g., settings icon). |
| `groupAlignment` | `double?` | `-1.0` | Vertical alignment of destinations: -1.0 top, 0.0 center, 1.0 bottom. |
| `backgroundColor` | `Color?` | theme surface | Background color of the rail. |
| `minWidth` | `double?` | `72.0` | Width of the collapsed rail. |
| `minExtendedWidth` | `double?` | `256.0` | Width of the extended rail. |
| `useIndicator` | `bool?` | `true` | Whether to show a pill-shaped indicator behind the selected icon. |
| `indicatorColor` | `Color?` | theme secondaryContainer | Fill color of the selection indicator. |

## Usage Guidelines

- Use `NavigationRail` as the medium-screen counterpart to `NavigationBar`. Wrap your layout in a `Row` with the rail on the left and the main content in an `Expanded` widget on the right.
- Place a toggle `IconButton` in the `leading` slot to let users collapse or expand the rail (`extended` property) on demand, giving them control over screen real estate.
- Keep the destination count between 3 and 7. Fewer than 3 destinations are better served by tabs; more than 7 creates a long scrollable list that is hard to navigate.
- When `extended` is `true`, set `labelType` to `NavigationRailLabelType.none` — otherwise Flutter will throw an assertion error because labels would be shown in both places.
- Ensure selected and unselected icon pairs are visually distinct (filled vs. outlined) to help users immediately identify the active section.
- On screens narrower than 600 dp, replace the rail with a `NavigationBar`; do not attempt to render both simultaneously.

## Code Example

```dart
// NavigationRail alongside main content in a Row
class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            labelType: NavigationRailLabelType.selected,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: Text('Home')),
              NavigationRailDestination(icon: Icon(Icons.star_outline), selectedIcon: Icon(Icons.star), label: Text('Favorites')),
              NavigationRailDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: Text('Profile')),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: Center(child: Text('Page $_selectedIndex')),
          ),
        ],
      ),
    );
  }
}
```

## Related Widgets

- **NavigationBar** — the M3 bottom navigation bar for small screens; pair with `NavigationRail` in adaptive layouts.
- **NavigationDrawer** — full-height overlay drawer for large screens or apps with many destinations.
- **Drawer** — a lower-level drawer container when you need custom layout inside the navigation panel.
- **BottomNavigationBar** — the older M2 bottom nav; replaced by `NavigationBar` in M3.
