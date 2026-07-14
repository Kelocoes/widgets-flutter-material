# RangeSlider

A Material Design slider for selecting a range of values.

## Description
A range slider allows selecting a range (minimum and maximum values) from a set of values. It consists of a track, a highlight selection, and two draggable thumbs.

Useful for filtering products by price, setting min/max age limits, etc.

## Key Properties
- **values**: The currently selected start and end values.
- **min**: The minimum value the user can select (default is 0.0).
- **max**: The maximum value the user can select (default is 1.0).
- **divisions**: The number of discrete divisions (if null, the slider is continuous).
- **labels**: Labels to show above the slider thumbs when they are active.
- **activeColor**: The color to use for the active portion of the track and thumbs.
- **inactiveColor**: The color to use for the inactive portions of the track.
- **onChanged**: Callback called when the user drags either thumb. If null, the slider is disabled.
