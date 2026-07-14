# TabBar

A Material Design tab bar. Typically displayed at the top of the app (e.g. under an AppBar) or inside a Scaffold body, showing a horizontal row of tabs.

## Description
A `TabBar` is a widget that displays a horizontal row of tabs, typically synchronised with a `TabBarView` using a `TabController` (or a `DefaultTabController` wrapped around the parent widget structure).

When tapped, a tab changes the selected page in the associated `TabBarView`.

## Key Properties
* **tabs**: The list of widgets to display as the tabs (usually `Tab` widgets).
* **isScrollable**: Whether this tab bar can be scrolled horizontally. If false, the tabs are stretched to fit the width.
* **indicatorColor**: The color of the line that appears below the selected tab.
* **indicatorWeight**: The thickness of the line that appears below the selected tab.
* **indicatorSize**: The size of the selected tab indicator (e.g. stretching across the entire tab width or only matching the text/label width).
* **labelColor**: The color of selected tab labels.
* **unselectedLabelColor**: The color of unselected tab labels.
* **tabAlignment**: How the tabs should be aligned within the tab bar (e.g. fill, center, start). Note that different alignments are supported depending on whether `isScrollable` is true.
* **dividerColor**: The color of the horizontal divider at the bottom of the tab bar.
* **dividerHeight**: The height of the horizontal divider at the bottom of the tab bar.

## Usage Guidelines
* **Tab Controller**: Ensure a `DefaultTabController` or custom `TabController` is present in the parent widget tree.
* **Scrollable Tabs**: Turn on scrollable tabs when there are many tabs that would otherwise look crowded on small screen widths.
* **Design Consistency**: Match the active indicator color and label styles to the overall app theme colors.
