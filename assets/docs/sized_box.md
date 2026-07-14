# SizedBox

A widget with a specified size.

## Description
SizedBox is a layout widget that forces its child to have a specific width and/or height. If a width or height is not specified, that dimension matches the child's natural size. If SizedBox has no child, it will size itself to the specified width and height, effectively acting as an empty spacer.

## Key Properties
- **width**: The width of the box. If null, the width is determined by the child or the parent's constraints.
- **height**: The height of the box. If null, the height is determined by the child or the parent's constraints.
- **child**: The widget to be sized by the SizedBox.
