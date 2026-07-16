# AppBar

A Material Design top app bar that provides a consistent header with a title, leading navigation control, and action buttons.

## What is it?

`AppBar` is placed at the top of a `Scaffold` via the `Scaffold.appBar` property and serves as the primary branding and navigation surface of a screen. It typically shows the page title, a leading icon button (back arrow or hamburger menu), and trailing action icons such as search or more-options menus.

Material Design 3 defines four top app bar variants based on how the title behaves relative to scrolling: **CenterAligned**, **Small** (the default `AppBar`), **Medium**, and **Large**. The medium and large variants move the title into a larger flexible space that collapses as the user scrolls, implemented in Flutter through `SliverAppBar.medium()` and `SliverAppBar.large()`. The standard `AppBar` covers the small, always-visible variant.

`AppBar` integrates with `TabBar` through its `bottom` slot, with `FlexibleSpaceBar` for parallax hero images, and with the system status bar through `systemOverlayStyle`. It also automatically inserts a leading back button when a route can be popped, making it the central hub for navigation feedback in most Material apps.

## Constructor Signature

```dart
AppBar({
  Key? key,
  Widget? leading,
  bool automaticallyImplyLeading = true,
  Widget? title,
  List<Widget>? actions,
  Widget? flexibleSpace,
  PreferredSizeWidget? bottom,
  double? elevation,
  double? scrolledUnderElevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? backgroundColor,
  Color? foregroundColor,
  IconThemeData? iconTheme,
  IconThemeData? actionsIconTheme,
  bool centerTitle = false,
  double? titleSpacing,
  double toolbarOpacity = 1.0,
  double bottomOpacity = 1.0,
  double? toolbarHeight,
  double? leadingWidth,
  TextStyle? toolbarTextStyle,
  TextStyle? titleTextStyle,
  SystemUiOverlayStyle? systemOverlayStyle,
  bool forceMaterialTransparency = false,
  Clip? clipBehavior,
  ScrollNotificationPredicate? notificationPredicate,
  double? actionsPadding,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget?` | `null` | Primary widget displayed in the toolbar, typically a `Text`. |
| `leading` | `Widget?` | auto back/menu | Widget shown before the title; auto-filled with back arrow or drawer icon. |
| `actions` | `List<Widget>?` | `null` | Widgets shown after the title, typically `IconButton` items. |
| `bottom` | `PreferredSizeWidget?` | `null` | Widget placed below the toolbar (e.g., a `TabBar`). |
| `centerTitle` | `bool` | platform-dependent | Centers the title; defaults to `true` on iOS, `false` on Android. |
| `backgroundColor` | `Color?` | theme surface | Background color of the app bar material. |
| `foregroundColor` | `Color?` | theme onSurface | Default color for title text and icons. |
| `elevation` | `double?` | `0.0` | Shadow depth when the bar is not scrolled under. |
| `scrolledUnderElevation` | `double?` | `3.0` | Elevation applied when content scrolls beneath the bar. |
| `toolbarHeight` | `double?` | `56.0` | Height of the toolbar section. |
| `flexibleSpace` | `Widget?` | `null` | Widget stacked behind the toolbar (e.g., `FlexibleSpaceBar` for images). |
| `systemOverlayStyle` | `SystemUiOverlayStyle?` | `null` | Controls status bar icon brightness and background color. |

## Usage Guidelines

- Limit `actions` to two or three icon buttons; group additional actions under a `PopupMenuButton` with a three-dot icon to keep the bar uncluttered.
- Use `scrolledUnderElevation` to give visual depth when page content scrolls underneath the bar — this is the M3 recommended behavior instead of a permanent shadow.
- For screens with large hero images or collapsible headers, replace `AppBar` with `SliverAppBar` inside a `CustomScrollView`; use `SliverAppBar.medium()` or `SliverAppBar.large()` for M3 collapsing variants.
- Set `automaticallyImplyLeading: false` only on root screens (like the home screen) where a back button or drawer icon is not appropriate.
- Match `backgroundColor` and `foregroundColor` to your theme's color scheme rather than hard-coding colors, so the app responds correctly to light/dark mode switches.
- Provide meaningful `semanticLabel` values inside `IconButton` actions for screen reader accessibility; the framework uses the tooltip text as the semantic label by default.

## Code Example

```dart
// AppBar with title, a leading menu icon, and two action buttons
Scaffold(
  appBar: AppBar(
    leading: const Icon(Icons.menu),
    title: const Text('Home'),
    centerTitle: false,
    actions: [
      IconButton(
        icon: const Icon(Icons.search),
        tooltip: 'Search',
        onPressed: () {},
      ),
      PopupMenuButton<String>(
        onSelected: (value) {},
        itemBuilder: (context) => [
          const PopupMenuItem(value: 'settings', child: Text('Settings')),
          const PopupMenuItem(value: 'help', child: Text('Help')),
        ],
      ),
    ],
  ),
  body: const Center(child: Text('Main content')),
)
```

## Related Widgets

- **SliverAppBar** — a scrollable, collapsible app bar for use inside `CustomScrollView`; supports M3 medium and large variants.
- **TabBar** — can be placed in `AppBar.bottom` to add tab navigation below the toolbar.
- **PopupMenuButton** — the standard widget for a three-dot overflow menu in the actions list.
- **FlexibleSpaceBar** — used with `SliverAppBar` to create a collapsible hero image behind the toolbar.