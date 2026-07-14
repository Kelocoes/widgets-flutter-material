# SegmentedButton Documentation

A SegmentedButton allows users to select a value from a small set of mutually exclusive or multiple options. It replaces the deprecated ToggleButtons widget.

## Description
This interactive explorer showcases a Material 3 SegmentedButton configured with three options (Day, Week, Month). SegmentedButtons are commonly used for view controls, filters, or switching between datasets.

## Key Properties
* **multiSelectionEnabled**: If true, allows selecting multiple segments at the same time.
* **emptySelectionAllowed**: If true, allows having zero segments selected. Otherwise, at least one segment must always remain active.
* **showSelectedIcon**: If true, displays a selected checkmark icon next to the active choice.
* **isEnabled**: Disables the SegmentedButton by setting onSelectionChanged to null.
* **Segment Icons & Labels**: Configures whether the segments contain text labels, icons, or both.
* **selectedBackgroundColor & selectedForegroundColor**: Styles the background and foreground colors for active segments.
