# AnimatedList

A scrollable list widget that animates item insertion and removal, providing fluid, physics-based visual transitions when the list content changes.

## What is it?

`AnimatedList` is a variant of `ListView` that makes items appear and disappear with custom animations rather than abruptly popping in or out. When you add an item, you call `AnimatedListState.insertItem` and the framework calls your `itemBuilder` with an `Animation<double>` token you use to drive a widget transition (such as `SizeTransition`, `FadeTransition`, or `SlideTransition`). When you remove an item, you call `AnimatedListState.removeItem`, which calls a separate builder with the final state of the item and an outgoing animation.

The `AnimatedListState` is accessed through a `GlobalKey<AnimatedListState>`, which must be passed to the `key` parameter of the `AnimatedList`. This state object is the only way to trigger animated insertions and removals — direct manipulation of the underlying data without going through the state will cause mismatches and errors.

Material Design 3 recommends motion that feels natural and purposeful. For list changes, use short, subtly eased transitions (150–250 ms) so users understand what changed without being distracted. `AnimatedList` combined with M3 transitions provides an elegant way to animate collection changes that matches the M3 motion principles.

## Constructor Signature

```dart
AnimatedList({
  Key? key,
  required AnimatedListItemBuilder itemBuilder,
  int initialItemCount = 0,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  Clip clipBehavior = Clip.hardEdge,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `key` | `GlobalKey<AnimatedListState>` | — | Required to access `insertItem` and `removeItem` on the state. |
| `itemBuilder` | `AnimatedListItemBuilder` | required | Builds each visible list item; receives the `BuildContext`, item `index`, and an `Animation<double>`. |
| `initialItemCount` | `int` | `0` | The number of items present when the list is first built (not animated). |
| `scrollDirection` | `Axis` | `Axis.vertical` | The primary scroll direction of the list. |
| `reverse` | `bool` | `false` | If true, items scroll from bottom to top. |
| `controller` | `ScrollController?` | `null` | Used to programmatically control the scroll position. |
| `physics` | `ScrollPhysics?` | platform default | How the list responds to user scroll gestures. |
| `shrinkWrap` | `bool` | `false` | If true, the list sizes itself to its content height. Disables lazy loading. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Padding around the list content area. |

## Usage Guidelines

- Always store the `GlobalKey<AnimatedListState>` in a `StatefulWidget`'s state so it persists across rebuilds; do not create it inside the `build` method.
- When removing an item, call `removeItem` before removing the data from your underlying list — the builder callback needs to render the item one last time with the outgoing animation.
- Keep insert/remove animations short (150–300 ms) and use standard M3 easing curves (`Easing.standard` or `Easing.emphasizedDecelerate`) to ensure transitions feel polished without being slow.
- Combine `SizeTransition` with `FadeTransition` for a natural-feeling list item entry/exit — size brings the item into existence while fade softens the appearance.
- For lists where many items change simultaneously (e.g., re-ordering, filtering), consider `AnimatedList` with batched operations or switch to `implicitly_animated_list` packages for diff-based animation.
- Always update your data model and call `insertItem`/`removeItem` in the same logical step; keep the model and the list state in sync.

## Code Example

```dart
// An animated to-do list with add and remove transitions
final _listKey = GlobalKey<AnimatedListState>();
final _items = <String>[];

void _addItem(String text) {
  final index = _items.length;
  _items.insert(index, text);
  _listKey.currentState!.insertItem(index, duration: const Duration(milliseconds: 300));
}

void _removeItem(int index) {
  final removed = _items.removeAt(index);
  _listKey.currentState!.removeItem(
    index,
    (context, animation) => SizeTransition(
      sizeFactor: animation,
      child: ListTile(title: Text(removed)),
    ),
    duration: const Duration(milliseconds: 200),
  );
}

Widget build(BuildContext context) {
  return AnimatedList(
    key: _listKey,
    initialItemCount: _items.length,
    itemBuilder: (context, index, animation) {
      return SizeTransition(
        sizeFactor: animation,
        child: ListTile(
          title: Text(_items[index]),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _removeItem(index),
          ),
        ),
      );
    },
  );
}
```

## Related Widgets

- **`ListView`** — use when items are static or updated without per-item animations; simpler and faster than `AnimatedList`.
- **`SizeTransition`** / **`FadeTransition`** / **`SlideTransition`** — the standard animation widgets used inside `AnimatedList`'s `itemBuilder` to drive insert/remove effects.
- **`AnimatedListState`** — the state object accessed via `GlobalKey`; exposes `insertItem` and `removeItem` methods.
- **`ReorderableListView`** — use when you need drag-to-reorder functionality with built-in animations instead of explicit insert/remove management.

