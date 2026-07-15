# BottomAppBar

A Material Design bottom app bar that anchors navigation and primary actions at the bottom of a `Scaffold`.

## What is it?

`BottomAppBar` is placed at the bottom of a `Scaffold` via the `Scaffold.bottomNavigationBar` property. Unlike `NavigationBar` (which is dedicated to top-level destination switching), `BottomAppBar` is designed to host a combination of navigation icons and a primary action — most commonly a `FloatingActionButton` that is docked into the bar via a notch cutout.

In Material Design 3, the bottom app bar was redesigned with a fixed height and a built-in `child` slot for its content. The `FloatingActionButton` is positioned separately via `Scaffold.floatingActionButton` and `Scaffold.floatingActionButtonLocation`; the notch is drawn automatically when you set `shape` to `CircularNotchedRectangle()`. The M3 spec recommends placing no more than four icon buttons inside the bar alongside the FAB.

`BottomAppBar` is most useful for screens where users need quick access to both contextual actions and a prominent primary action (e.g., a compose button in a messaging app). For pure destination switching, `NavigationBar` is the better choice.

## Constructor Signature

```dart
BottomAppBar({
  Key? key,
  Color? color,
  double? elevation,
  NotchedShape? shape,
  Clip clipBehavior = Clip.none,
  double notchMargin = 4.0,
  Widget? child,
  bool? padding,
  double? height,
  Color? surfaceTintColor,
  Color? shadowColor,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | The content of the bar, usually a `Row` of `IconButton` widgets. |
| `color` | `Color?` | theme surfaceContainer | Background color of the bar. |
| `elevation` | `double?` | `3.0` | Shadow depth beneath the bar. |
| `height` | `double?` | `80.0` | Vertical height of the bar. |
| `shape` | `NotchedShape?` | `null` | Notch shape cut into the bar for a FAB (e.g., `CircularNotchedRectangle()`). |
| `notchMargin` | `double` | `4.0` | Gap in logical pixels between the notch edge and the FAB. |
| `clipBehavior` | `Clip` | `Clip.none` | How to clip content at the bar's edges. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | M3 tint overlay used to indicate elevation. |
| `shadowColor` | `Color?` | theme shadowColor | Color of the drop shadow beneath the bar. |

## Usage Guidelines

- Position the `FloatingActionButton` using `Scaffold.floatingActionButtonLocation = FloatingActionButtonLocation.endDocked` or `centerDocked` when you want it docked into the `BottomAppBar`'s notch.
- Set `shape: const CircularNotchedRectangle()` to create the cutout for the FAB; without a shape the bar renders as a flat rectangle with no notch.
- Keep the number of icon buttons in the bar to a maximum of four so the bar does not become too crowded.
- Do not use `BottomAppBar` as a replacement for `NavigationBar`. It is best for screens with contextual actions, not top-level navigation.
- Set `elevation` to `0` if you want the bar to blend seamlessly with the background, or use the default to lift it visually above the content.
- In M3, prefer `BottomAppBar` with a `Row` child over the older pattern of using `BottomNavigationBar` for action-oriented bottom bars.

## Code Example

```dart
// BottomAppBar with icon buttons and a docked FAB
Scaffold(
  bottomNavigationBar: BottomAppBar(
    shape: const CircularNotchedRectangle(),
    notchMargin: 8.0,
    child: Row(
      children: [
        IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        IconButton(icon: const Icon(Icons.favorite_outline), onPressed: () {}),
        IconButton(icon: const Icon(Icons.share), onPressed: () {}),
      ],
    ),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: const Icon(Icons.add),
  ),
  floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
  body: const Center(child: Text('Main content')),
)
```

## Related Widgets

- **NavigationBar** — use for top-level destination switching; `BottomAppBar` is for action-oriented bars with a FAB.
- **FloatingActionButton** — the primary action button that docks into the `BottomAppBar` notch.
- **AppBar** — the top-of-screen counterpart for titles, leading nav, and actions.
- **NavigationDrawer** — alternative for apps with many navigation destinations that won't fit in a bottom bar.
