# Drawer

A Material Design navigation panel that slides in from the side of a `Scaffold` to expose the app's primary destinations.

## What is it?

The `Drawer` widget is a side panel that slides in horizontally from the left (or right) edge of the screen, typically triggered by tapping a hamburger icon in the `AppBar`. It is connected to a `Scaffold` via its `drawer` or `endDrawer` properties and is used to give users access to navigation links, settings, and other app sections that do not need to be constantly visible.

In Material Design 3, drawers are best suited for apps with five or more top-level destinations, or whenever the navigation bar would become too crowded. The drawer presents a full-height panel that overlays the main content area, keeping the primary layout clean. On larger screens a navigation drawer can also be made persistent, staying permanently visible alongside the content.

The `Drawer` widget itself is a simple container; you fill it with a `ListView` (usually starting with a `DrawerHeader` or `UserAccountsDrawerHeader`) followed by `ListTile` widgets for each destination. Calling `Navigator.pop(context)` inside a tile callback closes the drawer after navigation.

## Constructor Signature

```dart
Drawer({
  Key? key,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  double? width,
  Widget? child,
  String? semanticLabel,
  Clip? clipBehavior,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | The widget shown inside the drawer, usually a `ListView`. |
| `width` | `double?` | `304.0` | Horizontal width of the drawer panel. |
| `backgroundColor` | `Color?` | theme surface | Background color of the drawer container. |
| `elevation` | `double?` | `1.0` | Z-coordinate shadow depth of the panel. |
| `shadowColor` | `Color?` | theme shadowColor | Color of the drop shadow cast by the drawer. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | Tint overlay applied to the surface to indicate elevation in M3. |
| `shape` | `ShapeBorder?` | rounded right corners | Outline shape of the panel; used to apply rounded corners. |
| `clipBehavior` | `Clip?` | `Clip.hardEdge` | Whether child content is clipped to the shape boundary. |
| `semanticLabel` | `String?` | system default | Accessibility label announced when the drawer opens or closes. |

## Usage Guidelines

- Assign the drawer to `Scaffold.drawer` for left-side access; use `Scaffold.endDrawer` for right-side drawers (useful for filters or secondary menus).
- Always close the drawer after the user selects a destination by calling `Navigator.pop(context)` or `Scaffold.of(context).closeDrawer()` to avoid leaving the overlay open.
- Prefer `NavigationDrawer` (the M3 opinionated variant) over raw `Drawer` when you want built-in destination highlighting and the standard M3 visual style.
- Populate the drawer with a `DrawerHeader` or `UserAccountsDrawerHeader` at the top, followed by `ListTile` items — this matches Material Design's recommended structure.
- Set `semanticLabel` to a localized string (e.g., `"Navigation menu"`) so screen readers correctly announce the panel when it opens.
- Avoid placing too many items in the drawer without grouping them with `Divider` widgets; long unstructured lists are hard to scan.

## Code Example

```dart
// Scaffold with a navigation drawer containing two destinations
Scaffold(
  appBar: AppBar(title: const Text('My App')),
  drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color: Colors.blue),
          child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Home'),
          onTap: () => Navigator.pop(context),
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text('Settings'),
          onTap: () => Navigator.pop(context),
        ),
      ],
    ),
  ),
  body: const Center(child: Text('Main content')),
)
```

## Related Widgets

- **NavigationDrawer** — the Material 3 opinionated drawer with built-in selection indicators and `NavigationDrawerDestination` items; prefer this for new apps.
- **NavigationBar** — bottom navigation alternative for apps with 3–5 destinations on small screens.
- **NavigationRail** — side navigation for medium and large screens that stays permanently visible alongside content.
- **DrawerHeader** — a themed header widget designed to sit at the top of a `Drawer`'s child list.
