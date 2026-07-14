# CircularProgressIndicator

A Material Design circular progress indicator, which spins to indicate that the application is busy.

## Description
A `CircularProgressIndicator` is a widget that shows progress along a circular arc. It can be either **determinate** or **indeterminate**:
- **Determinate**: Shows how much progress has been made (value is from 0.0 to 1.0).
- **Indeterminate**: Spins continuously without showing how much progress is remaining (value is null).

## Key Properties
* **value**: The proportion of progress completed, from 0.0 to 1.0. If null, the indicator is indeterminate and spins continuously.
* **strokeWidth**: The width of the line used to draw the circle. Defaults to 4.0.
* **strokeAlign**: The relative alignment of the stroke on the boundary of the widget.
* **strokeCap**: The shape of the stroke's ends (butt, round, square).
* **valueColor**: The indicator's color, animated using an `Animation<Color>`. Typically wrapped in an `AlwaysStoppedAnimation`.
* **backgroundColor**: The color of the circular track behind the indicator arc.

## Usage Guidelines
* **Sizing**: Circular progress indicators do not resize themselves; wrap them in a `SizedBox` or similar layout widget to control their size.
* **Choice of Indicator**: Use circular indicators for short tasks or when space is constrained (such as inside buttons or cards). For full-screen loading or long-running tasks, a linear progress bar or progress percentage text is preferred.
