# AnimatedList

A scrollable container widget that animates the insertion and removal of items, providing fluid visual transitions when items change.

## Description

The `AnimatedList` widget functions similarly to a standard `ListView`, but it requires items to be inserted and removed through its `AnimatedListState` (accessed via a `GlobalKey`). When items are added or removed, you define custom animations (e.g. `SizeTransition`, `FadeTransition`, or `SlideTransition`) that determine how the layout changes.

## Key Properties

- **key**: Essential for obtaining the `AnimatedListState` to trigger `insertItem` and `removeItem` transitions programmatically.
- **initialItemCount**: The number of items to start with when the list is initially created.
- **scrollDirection**: The axis along which the list scrolls (either horizontal or vertical).
- **reverse**: Whether the list scrolls in the reading direction (bottom-to-top/right-to-left instead of top-to-bottom/left-to-right).
- **itemBuilder**: A builder function called to construct the list items, providing access to the index and an animation token.
