# Switch

A Material Design selection control that allows users to toggle a single setting on or off.

## Description
A `Switch` widget is used to toggle the state of a single setting on or off. It is an interactive input control that supports touch, pointer, and keyboard interaction. Under Material 3, the switch features updated proportions, optional icon integration inside the thumb, and refreshed colors.

This implementation uses `Switch.adaptive` to render a native-style switch depending on the platform (Material Design on Android/Web/Windows/Linux, and Cupertino-style on iOS/macOS).

## Key Properties
* **value**: Whether this switch is on or off.
* **onChanged**: Called when the user toggles the switch. If null, the switch will be displayed as disabled.
* **activeColor**: The color to use for the thumb when this switch is on.
* **activeTrackColor**: The color to use for the track when this switch is on.
* **inactiveThumbColor**: The color to use for the thumb when this switch is off.
* **inactiveTrackColor**: The color to use for the track when this switch is off.

## Usage Guidelines
* **Instant Action**: Switches should take effect immediately upon being toggled, rather than requiring the user to press a "Submit" or "Save" button.
* **Clear Labels**: Ensure the switch is accompanied by a clear label describing what setting it controls. The label should be positive (e.g., "Mute sounds" rather than "Do not mute sounds").
* **Binary Choice**: Use a switch only for binary settings. For choices between three or more options, use a `DropdownButton`, `Radio` buttons, or `SegmentedButton`.
