# NavigationBar

A Material Design 3 bottom navigation bar that allows users to switch between primary destinations in an application.

## Description
A `NavigationBar` is usually placed at the bottom of a `Scaffold` using the `Scaffold.bottomNavigationBar` property. It displays a list of destinations, typically represented by `NavigationDestination` widgets, each containing an icon and a text label. It is the modern Material 3 successor to the older `BottomNavigationBar` widget.

## Key Properties
* **selectedIndex**: The index of the currently selected destination in the `destinations` list.
* **onDestinationSelected**: A callback triggered when one of the destinations is tapped. It should be used to update the selected index state.
* **destinations**: The list of navigation items (typically `NavigationDestination` instances) to display in the bar.
* **labelBehavior**: Controls how text labels are shown for destinations (e.g. always show, always hide, or show only when selected).
* **height**: The vertical height of the navigation bar.
* **elevation**: The elevation shadow or overlay opacity.
* **backgroundColor**: The color of the navigation bar's background.
* **indicatorColor**: The color of the visual selection indicator pill behind the active destination icon.

## Usage Guidelines
* **Destination Count**: Keep the number of destinations between 3 and 5. For fewer than 3 destinations, consider alternative layouts or tab bars. For more than 5, consider a navigation drawer.
* **Consistent Icons**: Use filled icons for the selected destination and outlined icons for the unselected states to match Material 3 design guidelines.
* **Top-Level Navigation**: Use the navigation bar for high-level destinations that represent distinct sections of your application.
