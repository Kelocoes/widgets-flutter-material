# NavigationBar

A Material Design 3 bottom navigation bar for switching between the primary top-level destinations of an application.

## What is it?

`NavigationBar` is the Material Design 3 successor to the older `BottomNavigationBar`. It sits at the bottom of the screen, attached to `Scaffold.bottomNavigationBar`, and displays between three and five destination items. Each destination is represented by a `NavigationDestination` widget containing an icon and a label. When a destination is selected, an animated pill-shaped indicator highlights the active icon, providing clear visual feedback.

Compared to its predecessor, `NavigationBar` ships with M3 color roles, built-in indicator animations, and a more opinionated default style. It is stateless by design: the parent widget must track `selectedIndex` and call `setState` inside `onDestinationSelected` to update the active destination.

Use `NavigationBar` for apps with a small number of equally important, always-accessible sections. For more than five destinations, a `NavigationDrawer` or `Drawer` is more appropriate. On wider screens (tablets, desktops), consider pairing it with a `NavigationRail` inside an adaptive layout.

## Constructor Signature

```dart
NavigationBar({
  Key? key,
  Duration animationDuration = const Duration(milliseconds: 500),
  int selectedIndex = 0,
  required List<Widget> destinations,
  void Function(int)? onDestinationSelected,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  double? height,
  NavigationDestinationLabelBehavior? labelBehavior,
  OverlayAutoAdaptStrategy? overlayColor,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `selectedIndex` | `int` | `0` | Index of the currently active destination. |
| `destinations` | `List<Widget>` | required | List of `NavigationDestination` widgets (3–5 recommended). |
| `onDestinationSelected` | `void Function(int)?` | `null` | Callback fired when the user taps a destination. |
| `labelBehavior` | `NavigationDestinationLabelBehavior?` | `alwaysShow` | Controls when labels are visible: always, never, or only when selected. |
| `height` | `double?` | `80.0` | Vertical height of the navigation bar. |
| `backgroundColor` | `Color?` | theme surfaceContainer | Background color of the bar. |
| `elevation` | `double?` | `3.0` | Shadow depth beneath the bar. |
| `indicatorColor` | `Color?` | theme secondaryContainer | Fill color of the selection pill indicator. |
| `indicatorShape` | `ShapeBorder?` | `StadiumBorder` | Shape of the selection indicator behind the active icon. |
| `animationDuration` | `Duration` | `500ms` | Duration of the indicator slide and fade animations. |

## Usage Guidelines

- Keep the destination count between 3 and 5. Fewer than 3 destinations rarely justify a full navigation bar; more than 5 makes the bar visually crowded and should be moved to a `Drawer`.
- Use filled icons for the selected destination and outlined icons for unselected ones — this is the standard M3 convention and helps users identify the active section at a glance.
- Always manage state externally: store `selectedIndex` in a `StatefulWidget` and update it inside `onDestinationSelected` with `setState`.
- Do not mix `NavigationBar` with `BottomNavigationBar` in the same app; pick one style consistently.
- Pair with a `PageView` or `IndexedStack` in the body to switch content without losing each page's scroll position.
- Ensure each destination label is short (one or two words) and descriptive; avoid icon-only designs unless `labelBehavior` is intentionally set to `onlyShowSelected` or `alwaysHide`.

## Code Example

```dart
// Simple NavigationBar with three destinations
class MyShell extends StatefulWidget {
  const MyShell({super.key});

  @override
  State<MyShell> createState() => _MyShellState();
}

class _MyShellState extends State<MyShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          Center(child: Text('Home')),
          Center(child: Text('Search')),
          Center(child: Text('Profile')),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
```

## Related Widgets

- **NavigationRail** — vertical side navigation for medium and large screens; combine with `NavigationBar` in an adaptive layout.
- **NavigationDrawer** — M3 drawer for apps with more than five destinations.
- **BottomNavigationBar** — the older M2 equivalent; prefer `NavigationBar` for new projects.
- **TabBar** — horizontal tab-based navigation for content within a single screen section, not for top-level app destinations.
