# BoxDecoration

An immutable, composable description of how to paint a rectangular box, supporting colors, gradients, borders, rounded corners, shadows, and background images.

## What is it?

`BoxDecoration` is not a widget itself — it is a `Decoration` object passed to the `decoration` property of a `Container` (or `AnimatedContainer`). It describes the visual appearance of the container's box in rich detail: a solid fill or a `Gradient`, a rounded-corner `BorderRadius`, a `Border` stroke, one or more `BoxShadow` values, a `DecorationImage` background, and a `BoxShape` (rectangle or circle).

Because `BoxDecoration` is immutable and data-only, it is easy to compose, compare, and animate. Flutter's `BoxDecoration.lerp` method smoothly interpolates between two decorations, which is how `AnimatedContainer` animates decoration changes.

`BoxDecoration` is one of the core tools for custom widget appearance in Flutter. It replaces the need for many common CSS-style background declarations and is heavily used in custom card designs, button overlays, profile headers, image frames, and any widget where you want visual styling without introducing a full Material component.

## Constructor Signature

```dart
BoxDecoration({
  Color? color,
  DecorationImage? image,
  BoxBorder? border,
  BorderRadiusGeometry? borderRadius,
  List<BoxShadow>? boxShadow,
  Gradient? gradient,
  BlendMode? backgroundBlendMode,
  BoxShape shape = BoxShape.rectangle,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `color` | `Color?` | `null` | Solid background fill color. Cannot be used together with `gradient`. |
| `gradient` | `Gradient?` | `null` | Gradient fill: `LinearGradient`, `RadialGradient`, or `SweepGradient`. |
| `image` | `DecorationImage?` | `null` | Background image painted inside the box; supports `fit`, `alignment`, and `colorFilter`. |
| `border` | `BoxBorder?` | `null` | A `Border` painted along the edges of the box. |
| `borderRadius` | `BorderRadiusGeometry?` | `null` | Rounded corners for the box. Only valid when `shape` is `BoxShape.rectangle`. |
| `boxShadow` | `List<BoxShadow>?` | `null` | List of shadows painted behind the box. Each shadow has color, blur radius, and offset. |
| `shape` | `BoxShape` | `BoxShape.rectangle` | `rectangle` (supports `borderRadius`) or `circle` (clips to a perfect circle, ignores `borderRadius`). |
| `backgroundBlendMode` | `BlendMode?` | `null` | Blend mode applied when compositing `color` or `gradient` with the `image`. |

## Usage Guidelines

- Do not set both `color` and `gradient` — they are mutually exclusive. Use `gradient` when you need a multi-color fill, and `color` for a solid fill.
- Setting `shape: BoxShape.circle` makes the box circular and ignores `borderRadius` — use this for circular profile frames without needing `ClipOval`.
- When using `DecorationImage`, set `fit: BoxFit.cover` to ensure the image fills the container without distortion; combine with `borderRadius` to create rounded image frames.
- Provide meaningful `boxShadow` values to convey elevation in custom components: a spread radius of `0`, blur radius of `8`, and a semi-transparent black shadow color gives a natural Material-like shadow.
- `BoxDecoration` is passed to a `Container`'s `decoration` property — not `color`. If you set both `Container(color: ...)` and `Container(decoration: BoxDecoration(color: ...))`, Flutter will throw an assertion error.
- To animate a `BoxDecoration` (e.g., changing border radius or color), use `AnimatedContainer` with a new `BoxDecoration` value — the framework interpolates between them using `BoxDecoration.lerp`.

## Code Example

```dart
// A styled card-like container with gradient, rounded corners, and shadow
Container(
  width: 300,
  height: 150,
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xFF6750A4), Color(0xFF9C7CB8)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: const [
      BoxShadow(
        color: Color(0x446750A4),
        blurRadius: 12,
        offset: Offset(0, 6),
      ),
    ],
    border: Border.all(color: Colors.white24, width: 1),
  ),
  child: const Center(
    child: Text('Hello', style: TextStyle(color: Colors.white, fontSize: 24)),
  ),
)
```

## Related Widgets

- **Container** — the widget that consumes `BoxDecoration` via its `decoration` property; the primary host for custom box styling.
- **AnimatedContainer** — animates changes to a `BoxDecoration` automatically using `BoxDecoration.lerp` for smooth transitions.
- **DecoratedBox** — a lighter alternative to `Container` that applies a `Decoration` without providing padding, sizing, or alignment.
- **ClipRRect** — use alongside `BoxDecoration` when you need children of a decorated container to also be clipped to the rounded corners.
