# NavigationRail

A Material Design widget that is layout-wise positioned on the side of an app (usually the left) to navigate between a small number of destinations (typically 3 to 7).

## Description
A `NavigationRail` is most commonly used in larger screens (tablets, foldables, desktops) to provide navigation side-by-side with the main content area. It consists of multiple `NavigationRailDestination` items. It can be collapsed to show icons only, or extended to display labels alongside icons.

## Key Properties
* **selectedIndex**: The index of the currently selected destination.
* **onDestinationSelected**: A callback triggered when one of the destinations is tapped.
* **destinations**: The list of vertical navigation items (typically `NavigationRailDestination` instances).
* **extended**: Whether the rail is expanded to show labels next to icons. When true, `labelType` must be `NavigationRailLabelType.none`.
* **labelType**: Controls when labels are visible (always, only when selected, or never).
* **groupAlignment**: Position destinations vertically inside the rail (e.g. top alignment -1.0, center 0.0, or bottom 1.0).
* **minWidth**: The width of the rail when it is collapsed/unextended.
* **minExtendedWidth**: The width of the rail when it is extended.
* **elevation**: The elevation shadow or overlay opacity of the rail.
* **backgroundColor**: The background color of the navigation rail.

## Usage Guidelines
* **Responsive Layouts**: Combine `NavigationRail` (for wider screens) with `NavigationBar` (for narrower mobile screens) using a responsive layout builder to create a highly adaptive application.
* **Extended Option**: Provide a collapse/expand button (often in the leading or trailing slot of the rail) to let users toggle the `extended` state.
* **Vertical Space**: Keep destinations at a reasonable count (typically between 3 and 7) so they fit comfortably on standard vertical screens.
