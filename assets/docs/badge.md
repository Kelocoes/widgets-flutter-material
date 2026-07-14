# Badge

A Material Design badge widget used to decorate a child widget with a status indicator, notification count, or short text.

## Description
Badges are small status descriptors that are typically drawn on the corner of another widget, like an Icon (e.g., mail count on an inbox icon). If the badge has no label, it displays as a small colored dot. If a label is provided, it expands to show the number or status text.

## Key Properties
* **child**: The primary widget that the badge overlays (usually an Icon).
* **label**: An optional widget (usually Text) containing the content of the badge. If null, the badge renders as a small dot.
* **isLabelVisible**: Controls whether the badge is visible.
* **backgroundColor**: The color used to fill the badge background.
* **textColor**: The default color for the label text.
* **largeSize**: The height/width size of the badge when a label is present.
* **smallSize**: The diameter of the badge when it renders as a dot (no label).
* **alignment**: The alignment relative to the child widget (e.g., Alignment.topRight).
* **offset**: An optional Offset to shift the badge relative to the alignment position.
