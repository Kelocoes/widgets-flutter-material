# Slider

A Material Design control for selecting a single value from a continuous or discrete range of values.

## Description
A `Slider` allows users to select a value by dragging a thumb along a horizontal track. It can be continuous (allowing selection of any value within the range) or discrete (limiting selection to specific increments defined by the `divisions` parameter).

When divisions are specified, a tooltip showing the string representation of the current value (or the custom `label`) is shown above the thumb while it is being dragged.

## Key Properties
* **value**: The currently selected value for the slider. Must be between `min` and `max`.
* **min**: The minimum value the user can select. Defaults to 0.0.
* **max**: The maximum value the user can select. Defaults to 1.0.
* **divisions**: The number of discrete divisions. If null, the slider is continuous.
* **label**: A label to display above the slider thumb when dragging. Typically only shown when `divisions` is non-null.
* **activeColor**: The color to use for the track segment between the minimum value and the current value, and for the thumb.
* **inactiveColor**: The color to use for the track segment between the current value and the maximum value.
* **onChanged**: Called when the user drags the slider to a new value. If null, the slider is disabled.

## Usage Guidelines
* **Readability**: If the exact value is important (e.g., setting a precise temperature), display the current numeric value next to or below the slider.
* **Immediate Feedback**: Changes made via the slider should reflect in the UI in real-time (e.g., adjusting volume or brightness).
* **Appropriate Range**: Keep the range realistic and intuitive. Use discrete divisions if the setting only makes sense in step increments (e.g., rating from 1 to 5 stars).
