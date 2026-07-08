# Padding

A widget that insets its child by the given padding.

## Description
The `Padding` widget is one of the most fundamental layout widgets in Flutter. It takes a single child and applies empty space around it according to the specified `EdgeInsets` geometry. This helps create breathing room, align elements, and maintain clean visual rhythm in your user interface.

## Key Properties
* **padding**: The amount of space by which to inset the child. This is defined using the `EdgeInsets` class:
  * `EdgeInsets.all(value)`: Applies the same padding offset to all four sides (left, top, right, bottom).
  * `EdgeInsets.symmetric(vertical, horizontal)`: Applies different padding offsets to the vertical axes (top/bottom) and horizontal axes (left/right).
  * `EdgeInsets.only(left, top, right, bottom)`: Customizes padding offsets for specific sides individually.
* **child**: The widget inside the padding bounds.
