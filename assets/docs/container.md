# Container

A convenience widget that combines painting, positioning, sizing, and decoration into a single composable building block.

## What is it?

`Container` is one of the most versatile layout widgets in Flutter. It wraps a single child and lets you apply a collection of visual and positional transformations — background color, borders, border radius, shadows, padding, margin, and size constraints — all in one place. Internally, `Container` composes several lower-level widgets such as `ConstrainedBox`, `DecoratedBox`, `Padding`, `Align`, and `Transform`, choosing only the ones that are actually needed based on the properties you set.

Use `Container` when you need to style or constrain a single widget. If you only need padding, prefer the lighter `Padding` widget. If you only need a fixed size, prefer `SizedBox`. Material Design 3 does not prescribe a specific component for `Container`, but it is the primary tool for implementing surface shapes, card outlines, and decorative backgrounds described in the M3 color and shape systems.

Because `Container` has no required parameters, it can also be used as an empty rectangular placeholder that takes up space in the layout tree, similar to an HTML `<div>` element.

## Constructor Signature

```dart
Container({
  Key? key,
  AlignmentGeometry? alignment,
  EdgeInsetsGeometry? padding,
  Color? color,
  Decoration? decoration,
  Decoration? foregroundDecoration,
  double? width,
  double? height,
  BoxConstraints? constraints,
  EdgeInsetsGeometry? margin,
  Matrix4? transform,
  AlignmentGeometry? transformAlignment,
  Widget? child,
  Clip clipBehavior = Clip.none,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `alignment` | `AlignmentGeometry?` | `null` | Aligns the child within the container. Has no effect if there is no child. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Empty space inside the container borders, between the border and the child. |
| `color` | `Color?` | `null` | Background fill color. Cannot be set alongside `decoration`; put color inside `BoxDecoration` instead. |
| `decoration` | `Decoration?` | `null` | Paints behind the child. Use `BoxDecoration` for borders, radius, gradients, and shadows. |
| `foregroundDecoration` | `Decoration?` | `null` | Paints in front of the child. |
| `width` | `double?` | `null` | Forces the container to have this width. Uses `ConstrainedBox` internally. |
| `height` | `double?` | `null` | Forces the container to have this height. Uses `ConstrainedBox` internally. |
| `constraints` | `BoxConstraints?` | `null` | Arbitrary min/max width and height constraints applied to the child. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Empty space outside the container decoration, separating it from neighbors. |
| `transform` | `Matrix4?` | `null` | A transformation matrix applied before painting the container. |
| `clipBehavior` | `Clip` | `Clip.none` | Controls how content that overflows the decoration bounds is clipped. |
| `child` | `Widget?` | `null` | The single widget placed inside the container. |

## Usage Guidelines

- Do not set both `color` and `decoration` simultaneously — this will throw an assertion error at runtime. Instead, specify the color inside `BoxDecoration(color: ...)`.
- For simple spacing only, prefer `Padding` over `Container` — it is lighter and communicates intent more clearly to teammates reading your code.
- When applying `borderRadius`, always set `clipBehavior` to `Clip.antiAlias` so the child is visually clipped to the rounded shape.
- Follow Material Design 3 shape guidelines: use small radii (4–8 dp) for compact elements like chips and text fields, medium radii (12 dp) for cards, and large radii (16–28 dp) for dialogs and bottom sheets.
- Ensure sufficient color contrast between the container background and any text or icons inside, following WCAG 2.1 AA (minimum 4.5:1 ratio for normal text).
- On small screens, avoid hard-coded `width` values; use `constraints` with a `maxWidth` or rely on parent flex widgets to keep your layout responsive.

## Code Example

```dart
// A card-like container with rounded corners, shadow, and padding
Container(
  width: 300,
  padding: const EdgeInsets.all(16),
  margin: const EdgeInsets.symmetric(vertical: 8),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  ),
  child: const Text('Hello, Container!'),
)
```

## Related Widgets

- **`Padding`** — use when you only need insets around a child; avoids the overhead of a full `Container`.
- **`SizedBox`** — use when you only need to fix the size of a child or create a blank spacer.
- **`DecoratedBox`** — use when you need decoration (background, border, shadow) without size constraints or padding.
- **`Card`** — a Material Design 3 surface widget that provides elevation, color tinting, and rounded corners out of the box.
