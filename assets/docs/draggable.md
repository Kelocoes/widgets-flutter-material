# Draggable

A widget that can be dragged from its original position on the screen to a different location, typically interacting with a `DragTarget` to receive the dropped data.

## Description

The `Draggable` widget allows developers to build intuitive, drag-and-drop user interfaces. When dragging begins, a `feedback` widget is created to follow the user's gesture, while the optional `childWhenDragging` is displayed in the original widget's position. The target area is defined by a `DragTarget` widget, which tracks when Draggables are hovering over it and handles receiving the data payload upon release.

## Key Properties

- **data**: The data payload that will be passed to and received by the `DragTarget` upon drop.
- **axis**: Restricts the drag motion to only the horizontal or vertical axis. If null, the draggable can move freely in any direction.
- **maxSimultaneousDrags**: Limits the number of concurrent active drags. Setting this to 0 prevents dragging altogether.
- **feedback**: The widget shown underneath the pointer or finger while the drag is active.
- **childWhenDragging**: The widget displayed at the draggable's original position while the widget is being dragged.
- **dragAnchorStrategy**: Determines how the feedback widget is anchored to the drag gesture pointer (e.g. alignment to the child's top-left corner or directly tracking the pointer's coordinates).
