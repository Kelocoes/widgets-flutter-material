# NavigationDrawer

A Material Design 3 navigation drawer with built-in destination highlighting and an opinionated visual style for primary app navigation.

## What is it?

`NavigationDrawer` is the Material Design 3 high-level drawer widget that wraps a list of `NavigationDrawerDestination` items and manages the active selection indicator automatically. It is the recommended way to build a side navigation panel in M3 apps, replacing the pattern of manually building a `Drawer` with a `ListView` of `ListTile` items.

Like the lower-level `Drawer`, it is connected to a `Scaffold` via `Scaffold.drawer` or `Scaffold.endDrawer`. The drawer slides in from the side and overlays the content on small screens, or can be made persistent on larger screens by placing it directly in a `Row` next to the main content area.

`NavigationDrawer` manages the `selectedIndex` externally — the parent must track the currently selected destination in its state and update it inside `onDestinationSelected`. Custom content such as section headers, dividers, or non-destination widgets can be freely mixed into the `children` list alongside `NavigationDrawerDestination` items.

## Constructor Signature

```dart
NavigationDrawer({
  Key? key,
  int? selectedIndex,
  void Function(int)? onDestinationSelected,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  required List<Widget> children,
  String? tilePadding,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `children` | `List<Widget>` | required | List of `NavigationDrawerDestination` items, optionally mixed with headers or `Divider` widgets. |
| `selectedIndex` | `int?` | `null` | Index of the currently active destination among `NavigationDrawerDestination` children. |
| `onDestinationSelected` | `void Function(int)?` | `null` | Callback fired with the tapped destination's index. |
| `backgroundColor` | `Color?` | theme surfaceContainerLow | Background color of the drawer panel. |
| `elevation` | `double?` | `1.0` | Shadow depth of the panel. |
| `shadowColor` | `Color?` | theme shadowColor | Color of the drop shadow. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | M3 tint overlay used to indicate elevation. |
| `indicatorColor` | `Color?` | theme secondaryContainer | Fill color of the selection pill indicator behind the active destination. |
| `indicatorShape` | `ShapeBorder?` | `StadiumBorder` | Shape of the selection indicator. |

## Usage Guidelines

- Close the drawer after a destination is selected by calling `Navigator.pop(context)` or `Scaffold.of(context).closeDrawer()` inside `onDestinationSelected`.
- Mix `NavigationDrawerDestination` items with plain `Text` headers and `Divider` widgets in the `children` list to organize destinations into logical groups.
- Use `NavigationDrawer` (instead of raw `Drawer`) when you want the M3 visual style out of the box — selection indicators, correct color roles, and padding are all handled automatically.
- On large screens (> 1200 dp), place the `NavigationDrawer` persistently in a `Row` alongside the main content area rather than as a slide-over modal.
- Ensure the `selectedIndex` counts only `NavigationDrawerDestination` items, not heading or divider widgets in the list.
- Provide short, descriptive labels for each destination and pair icons with text for clarity; icon-only drawers are hard to navigate without labels.

## Code Example

```dart
// NavigationDrawer with grouped destinations
Scaffold(
  drawer: NavigationDrawer(
    selectedIndex: _selectedIndex,
    onDestinationSelected: (index) {
      setState(() => _selectedIndex = index);
      Navigator.pop(context);
    },
    children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(28, 16, 16, 10),
        child: Text('Mail', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      const NavigationDrawerDestination(
        icon: Icon(Icons.inbox_outlined),
        selectedIcon: Icon(Icons.inbox),
        label: Text('Inbox'),
      ),
      const NavigationDrawerDestination(
        icon: Icon(Icons.send_outlined),
        selectedIcon: Icon(Icons.send),
        label: Text('Sent'),
      ),
      const Divider(indent: 28, endIndent: 28),
      const NavigationDrawerDestination(
        icon: Icon(Icons.settings_outlined),
        selectedIcon: Icon(Icons.settings),
        label: Text('Settings'),
      ),
    ],
  ),
  appBar: AppBar(title: const Text('My App')),
  body: const Center(child: Text('Main content')),
)
```

## Related Widgets

- **Drawer** — the lower-level container widget; use it when you need fully custom drawer content not conforming to the standard destination list layout.
- **NavigationBar** — bottom navigation alternative for small screens with 3–5 destinations.
- **NavigationRail** — side navigation for medium screens that stays visible alongside content without sliding.
- **NavigationDrawerDestination** — the individual destination item widget used inside `NavigationDrawer.children`.
