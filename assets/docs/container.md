# Container Documentation

A convenience widget that combines common painting, positioning, and sizing widgets.

## Description
A `Container` surrounds the child with padding and then applies additional constraints to the padded extent. It can also apply decorations (like backgrounds, borders, or rounded corners) or transform it in 3D space.

## Key Properties
* **width & height**: Controls the sizing constraints.
* **color**: Background color of the container. If decoration is used, color must be defined inside it instead.
* **padding**: Empty space inside the container borders.
* **margin**: Empty space outside the container borders.
* **alignment**: Aligns the child within the container.
* **borderRadius**: Rounds the corners of the container (requires decoration).
