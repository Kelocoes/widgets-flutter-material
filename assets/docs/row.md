# Row

A widget that displays its children in a horizontal array.

## Description
The `Row` widget is a flexible layout container that lays out its child widgets horizontally. It is one of the most widely used layout primitives in Flutter. By configuring alignments along the horizontal and vertical axes, you can construct versatile, responsive user interfaces.

To make a child expand to fill the remaining horizontal space, wrap the child in an `Expanded` or `Flexible` widget.

## Key Properties
* **mainAxisAlignment**: Controls how the children are aligned along the horizontal (main) axis. Options include:
  * `start`: Aligns children at the start (left for LTR languages).
  * `end`: Aligns children at the end (right).
  * `center`: Centers children horizontally.
  * `spaceBetween`: Places free space evenly between the children.
  * `spaceAround`: Places free space evenly between the children, with half-size space at the ends.
  * `spaceEvenly`: Places free space evenly between the children and at both ends.
* **crossAxisAlignment**: Controls how the children are aligned along the vertical (cross) axis. Options include:
  * `start`: Aligns children at the top of the Row.
  * `end`: Aligns children at the bottom of the Row.
  * `center`: Centers children vertically.
  * `stretch`: Forces children to stretch vertically to match the Row height.
* **mainAxisSize**: Determines how much horizontal space the Row should occupy.
  * `max`: Occupies the maximum possible horizontal space.
  * `min`: Shrinks to wrap the children tightly.
