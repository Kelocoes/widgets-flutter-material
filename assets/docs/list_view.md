# ListView

A scrollable, linear list of widgets.

## Description
ListView is the most commonly used scrolling widget. It displays its children one after another in the scroll direction. In the vertical direction, the children are required to fill the width of the ListView, and in the horizontal direction, they are required to fill the height.

`ListView.builder` creates items on-demand, making it highly efficient for long or infinite lists.

## Key Properties
- **scrollDirection**: The axis along which the scroll view scrolls (default is Axis.vertical).
- **reverse**: Whether the scroll view scrolls in the reading direction (default is false).
- **shrinkWrap**: Whether the extent of the scroll view should be determined by the contents being viewed (default is false).
- **physics**: How the scroll view should respond to user input (e.g. BouncingScrollPhysics, ClampingScrollPhysics).
- **padding**: The amount of space by which to inset the children.
- **itemCount**: The total number of items the builder can construct.
