# Clip

A family of widgets that restrict the rendering of their child to a specific geometric shape — covering ClipRRect (rounded rectangle), ClipOval (oval/circle), and ClipPath (custom path).

## What is it?

Flutter provides several clip widgets that use a `Canvas.clipRect`, `Canvas.clipRRect`, `Canvas.clipPath`, or `Canvas.clipOval` call to restrict the painted area of a child widget to a specific shape. Content that falls outside the clip boundary is not rendered. This enables rounded corners on images, circular avatars built from arbitrary widgets, and fully custom shapes.

**ClipRRect** clips its child to a rounded rectangle defined by a `BorderRadius`. It is the most commonly used clip widget and is ideal for giving images, containers, or any widget rounded corners without needing a full `BoxDecoration`. **ClipOval** clips to an oval shape inscribed in the child's bounding box — when the child is square, this produces a perfect circle. **ClipPath** accepts a custom `CustomClipper<Path>` object, allowing arbitrary polygon, star, wave, or any path-based clip shape.

All clip widgets share the `clipBehavior` property, which controls the antialiasing and compositing strategy used during clipping. Performance-sensitive UIs should prefer `Clip.hardEdge` when antialiasing is not required.

## Constructor Signatures

```dart
// Rounded rectangle clip
ClipRRect({
  Key? key,
  BorderRadiusGeometry? borderRadius = BorderRadius.zero,
  CustomClipper<RRect>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

// Oval / circular clip
ClipOval({
  Key? key,
  CustomClipper<Rect>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

// Custom path clip
ClipPath({
  Key? key,
  CustomClipper<Path>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | The widget whose rendering is clipped. |
| `borderRadius` | `BorderRadiusGeometry?` | `BorderRadius.zero` | (ClipRRect only) Corner radii for the rounded rectangle clip. |
| `clipper` | `CustomClipper<T>?` | `null` | Optional custom clipper that dynamically computes the clip shape from the widget's size. |
| `clipBehavior` | `Clip` | `Clip.antiAlias` | Clipping quality: `hardEdge` (fastest), `antiAlias` (smooth edges), `antiAliasWithSaveLayer` (best quality, slowest). |

## Usage Guidelines

- Use `ClipRRect` with a `borderRadius` to apply rounded corners to images displayed in cards or list tiles — this is often simpler than wrapping an `Image` inside a `Container` with `BoxDecoration`.
- Use `ClipOval` when you want a perfectly circular widget from a square child (e.g., circular user photos). For non-square children, `ClipOval` produces an ellipse.
- Avoid using `clipBehavior: Clip.antiAliasWithSaveLayer` in frequently rebuilt or scrolling lists — it is the most expensive clip mode and can cause frame drops. Prefer `Clip.antiAlias` for good quality at lower cost.
- Do not use `ClipRRect` on widgets that already handle their own clipping (e.g., `CircleAvatar`, which clips internally). Redundant clipping wastes rendering resources.
- For animated clip shapes (e.g., a reveal animation), use `ClipPath` with a `CustomClipper` that returns a different `Path` each frame, combined with an `AnimationController`.
- When clipping is applied for purely aesthetic reasons (rounded corners on a `Container`), consider using `BoxDecoration` with `borderRadius` instead — it avoids the compositing overhead of a clip layer.

## Code Example

```dart
// ClipRRect: rounded corners on a network image
ClipRRect(
  borderRadius: BorderRadius.circular(16),
  child: Image.network(
    'https://picsum.photos/300/200',
    width: 300,
    height: 200,
    fit: BoxFit.cover,
  ),
)

// ClipOval: circular clip for a custom widget
ClipOval(
  child: Container(
    width: 80,
    height: 80,
    color: Colors.blue,
    child: const Icon(Icons.person, size: 48, color: Colors.white),
  ),
)

// ClipPath: custom wave-shaped clip
ClipPath(
  clipper: _WaveClipper(),
  child: Container(height: 150, color: Colors.teal),
)
```

## Related Widgets

- **CircleAvatar** — uses `ClipOval` internally; prefer it over a manual `ClipOval` when displaying user avatars with fallback color and image.
- **BoxDecoration** — applying `borderRadius` to a `Container`'s `BoxDecoration` achieves rounded corners without a separate clip layer, which is more performant.
- **PhysicalModel** — clips a widget to a rounded rectangle or circle and also paints a Material shadow; combines clipping and elevation in one widget.
- **CustomPaint** — use alongside `ClipPath` when the clip shape needs to be drawn with custom graphics rather than just constraining an existing child.
