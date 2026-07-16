# Stack

A widget that overlays its children on top of each other, enabling complex layered and positioned layouts.

## What is it?

`Stack` is a layout widget that paints its children in order from bottom to top, so the last child in the list appears on top. This makes it the primary tool in Flutter for overlapping widgets — use it to place a badge over an avatar, an action button over an image, or a gradient overlay on a background photo.

Children of a `Stack` can be either non-positioned or positioned. Non-positioned children are aligned according to the `alignment` property and sized according to the `fit` property. Positioned children are wrapped in a `Positioned` widget and placed using explicit offsets (`top`, `bottom`, `left`, `right`) relative to the `Stack`'s edges. You can also use `Positioned.fill` to make a child stretch to fill the entire `Stack`.

Material Design 3 uses layering extensively for effects like floating action buttons over scrollable content, image banners with overlay text, and bottom sheets that slide over the main view. `Stack` is the low-level primitive that enables all of these patterns.

## Constructor Signature

```dart
Stack({
  Key? key,
  AlignmentGeometry alignment = AlignmentDirectional.topStart,
  TextDirection? textDirection,
  StackFit fit = StackFit.loose,
  Clip clipBehavior = Clip.hardEdge,
  List<Widget> children = const <Widget>[],
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `alignment` | `AlignmentGeometry` | `AlignmentDirectional.topStart` | Aligns non-positioned children within the stack. |
| `textDirection` | `TextDirection?` | inherited | Resolves the `start` and `end` of `AlignmentDirectional` values. |
| `fit` | `StackFit` | `StackFit.loose` | How non-positioned children are sized to fit the stack. |
| `clipBehavior` | `Clip` | `Clip.hardEdge` | Whether children that paint outside the stack's bounds are clipped. |
| `children` | `List<Widget>` | `const []` | The widgets to stack; last child is drawn on top. |

**`StackFit` values:**

| Value | Description |
|---|---|
| `StackFit.loose` | Children are constrained loosely; they can be smaller than the stack. |
| `StackFit.expand` | Children are forced to match the stack's full size. |
| `StackFit.passthrough` | The stack passes its own parent constraints directly to children. |

## Usage Guidelines

- List children in bottom-to-top order: the first child in `children` appears at the back, the last appears in the front.
- Use `Positioned.fill` on a non-positioned child that should serve as a full-size background layer (e.g., an image or colored surface).
- Set `clipBehavior: Clip.none` only when you intentionally want children to paint outside the stack's bounds (e.g., a floating badge). Be mindful that this may affect hit-testing.
- Do not use `Stack` simply for centering one widget over another — prefer `Center` or `Align` for that purpose.
- For accessibility, ensure that overlapping interactive elements do not obstruct each other's touch targets; test with screen reader tools.
- Avoid deep `Stack` nesting, as each layer adds paint complexity. Prefer composing with `ClipRRect` or `Material` elevation for depth effects.

## Code Example

```dart
// An image with a gradient overlay and text label
Stack(
  alignment: Alignment.bottomLeft,
  children: [
    Image.network(
      'https://example.com/photo.jpg',
      width: 300,
      height: 200,
      fit: BoxFit.cover,
    ),
    Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black54],
          ),
        ),
      ),
    ),
    const Padding(
      padding: EdgeInsets.all(12),
      child: Text(
        'Mountain View',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    ),
  ],
)
```

## Related Widgets

- **`Positioned`** — wraps a child inside a `Stack` to place it at a specific offset from the stack's edges.
- **`Align`** — use within a `Stack` (or standalone) to align a single child without explicit pixel offsets.
- **`IndexedStack`** — a subclass of `Stack` that shows only one child at a time by index; useful for tab-like views without rebuilding.
- **`OverflowBox`** — allows a child to render outside its parent's bounds; useful alongside `Stack` for creative overflow effects.

