# AppBar

A Material Design app bar that displays page title, navigation actions, and branding controls.

## Description
An AppBar consists of a toolbar and potentially other widgets, such as a TabBar or a FlexibleSpaceBar. AppBars typically display a leading widget (like a menu button), a title widget, and a list of action items. It usually sits at the top of a Scaffold and provides a consistent branding and navigation header.

## Key Properties
* **title**: The primary widget displayed in the app bar, typically a Text widget containing the page name.
* **centerTitle**: Whether the title should be centered. Defaults to true on iOS and false on Android.
* **elevation**: The size of the shadow below the app bar.
* **toolbarHeight**: The height of the toolbar portion of the app bar. Defaults to 56.0.
* **titleSpacing**: The spacing around the title widget on the horizontal axis.
* **backgroundColor**: The color to use for the app bar's material background.
* **foregroundColor**: The default color for text and icons within the app bar.
* **shadowColor**: The color of the shadow below the app bar.
* **leading**: A widget to display before the toolbar's title (typically an IconButton for navigation).
* **actions**: A list of Widgets to display after the toolbar's title (typically IconButtons for page actions).