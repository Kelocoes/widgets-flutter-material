# Column

A widget that displays its children in a vertical array.

## Description
The `Column` widget is a layout container that lays out its child widgets vertically. Along with `Row`, it forms the backbone of layout design in Flutter. By customizing alignments along the vertical (main) and horizontal (cross) axes, you can design structured, readable, and responsive user interfaces.

To make a child expand to fill the remaining vertical space, wrap the child in an `Expanded` or `Flexible` widget.

## Key Properties
* **mainAxisAlignment**: Controls how the children are aligned along the vertical (main) axis. Options include:
  * `start`: Aligns children at the top of the Column.
  * `end`: Aligns children at the bottom of the Column.
  * `center`: Centers children vertically.
  * `spaceBetween`: Places free space evenly between the children.
  * `spaceAround`: Places free space evenly between the children, with half-size space at the ends.
  * `spaceEvenly`: Places free space evenly between the children and at both ends.
* **crossAxisAlignment**: Controls how the children are aligned along the horizontal (cross) axis. Options include:
  * `start`: Aligns children at the left side of the Column (for LTR languages).
  * `end`: Aligns children at the right side of the Column.
  * `center`: Centers children horizontally.
  * `stretch`: Forces children to stretch horizontally to match the Column width.
* **mainAxisSize**: Determines how much vertical space the Column should occupy.
  * `max`: Occupies the maximum possible vertical space.
  * `min`: Shrinks to wrap the children tightly.
