# TabBar

A Material Design tab bar that renders a horizontal row of tabs and synchronizes with a `TabBarView` to switch content sections.

## What is it?

`TabBar` displays a row of tappable tabs at the top of a screen or section, allowing users to switch between related content views. Each tab is typically a `Tab` widget containing text, an icon, or both. The selected tab is highlighted with an animated indicator line or pill. `TabBar` works in conjunction with a `TabBarView` (for the page content) and a `TabController` (for shared state), which can be provided either explicitly or through a `DefaultTabController` ancestor.

In Material Design 3, `TabBar` comes in two variants: **primary tabs** (placed below an `AppBar`, used for top-level content organization) and **secondary tabs** (used within a page body to further divide sub-sections). Flutter reflects this distinction through the `TabBar.primary()` and `TabBar.secondary()` named constructors introduced in Flutter 3.16.

`TabBar` is best used when the content sections are closely related and users need to compare or switch between them frequently. For top-level app navigation between unrelated destinations, prefer `NavigationBar` or `NavigationRail` instead.

## Constructor Signature

```dart
TabBar({
  Key? key,
  required List<Widget> tabs,
  TabController? controller,
  bool isScrollable = false,
  EdgeInsetsGeometry? padding,
  Color? indicatorColor,
  bool automaticIndicatorColorAdjustment = true,
  double indicatorWeight = 2.0,
  EdgeInsetsGeometry indicatorPadding = EdgeInsets.zero,
  Decoration? indicator,
  TabBarIndicatorSize? indicatorSize,
  Color? dividerColor,
  double? dividerHeight,
  Color? labelColor,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  Color? unselectedLabelColor,
  TextStyle? unselectedLabelStyle,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  MaterialStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  bool? enableFeedback,
  void Function(int)? onTap,
  ScrollPhysics? physics,
  TabAlignment? tabAlignment,
  TextScaler? textScaler,
  TabIndicatorAnimation? indicatorAnimation,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `tabs` | `List<Widget>` | required | The tab widgets to display, usually `Tab` instances. |
| `controller` | `TabController?` | nearest `DefaultTabController` | The controller that syncs the bar with a `TabBarView`. |
| `isScrollable` | `bool` | `false` | When `true`, tabs can scroll horizontally instead of stretching to fill width. |
| `indicatorColor` | `Color?` | theme primary | Color of the active tab underline or indicator. |
| `indicatorWeight` | `double` | `2.0` | Thickness in logical pixels of the indicator line. |
| `indicatorSize` | `TabBarIndicatorSize?` | `tab` | Whether the indicator spans the whole tab or just the label. |
| `labelColor` | `Color?` | theme primary | Text/icon color of the selected tab. |
| `unselectedLabelColor` | `Color?` | theme onSurface with opacity | Text/icon color of unselected tabs. |
| `tabAlignment` | `TabAlignment?` | `start` (scrollable) / `fill` | How tabs are aligned within the bar. |
| `dividerColor` | `Color?` | theme surfaceVariant | Color of the horizontal divider drawn below the bar. |
| `dividerHeight` | `double?` | `1.0` | Height of the bottom divider line. |
| `onTap` | `void Function(int)?` | `null` | Optional callback when a tab is tapped, in addition to controller updates. |

## Usage Guidelines

- Always provide a `DefaultTabController` above the `TabBar` in the widget tree, or pass an explicit `TabController` — omitting both will throw a runtime error.
- Use scrollable tabs (`isScrollable: true`) when there are more tabs than can comfortably fit on a single screen width; for a small fixed count (2–5), let them fill the bar.
- Pair `TabBar` with `TabBarView` as siblings inside a `Column` or as part of a `Scaffold` with `AppBar.bottom`; they must share the same `TabController`.
- Prefer the `TabBar.secondary()` constructor when placing tabs inside a page body rather than in an `AppBar`, as it uses the correct M3 secondary-tab visual style.
- Keep tab labels short (one or two words) and distinct so users can quickly scan their options.
- Avoid using `TabBar` for top-level app navigation; use `NavigationBar` or `NavigationRail` for that purpose and reserve tabs for sub-sections within a screen.

## Code Example

```dart
// TabBar embedded in an AppBar's bottom slot
DefaultTabController(
  length: 3,
  child: Scaffold(
    appBar: AppBar(
      title: const Text('Catalog'),
      bottom: const TabBar(
        tabs: [
          Tab(icon: Icon(Icons.directions_car), text: 'Cars'),
          Tab(icon: Icon(Icons.directions_transit), text: 'Transit'),
          Tab(icon: Icon(Icons.directions_bike), text: 'Bikes'),
        ],
      ),
    ),
    body: const TabBarView(
      children: [
        Center(child: Text('Cars content')),
        Center(child: Text('Transit content')),
        Center(child: Text('Bikes content')),
      ],
    ),
  ),
)
```

## Related Widgets

- **TabBarView** — the page-switching companion to `TabBar`; must share the same `TabController`.
- **DefaultTabController** — an inherited controller that automatically wires `TabBar` and `TabBarView` together without manual state management.
- **NavigationBar** — use this instead of `TabBar` when switching between top-level app destinations.
- **PageView** — a lower-level swipeable page container when you need custom tab-like behavior without `TabBar` visuals.
