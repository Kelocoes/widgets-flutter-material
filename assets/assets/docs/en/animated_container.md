# AnimatedContainer

An animated version of `Container` that automatically interpolates its properties whenever they change, enabling smooth implicit animations without explicit animation controllers.

## What is it?

`AnimatedContainer` is an **implicit animation** widget — it listens for changes to its properties (size, color, padding, alignment, decoration, etc.) and automatically animates between the old and new values over a specified `duration`, following a given `curve`. You do not need to manage an `AnimationController` or any `Tween` objects; simply call `setState` with new property values and the animation plays automatically.

This makes `AnimatedContainer` one of the easiest ways to add motion to a Flutter UI. Common uses include expanding/collapsing panels, color transitions, shape morphing, and loading skeletons. It is the animated counterpart of `Container` and accepts the same layout properties.

Implicit animations (the `Animated*` family) are ideal for simple, one-off state-driven transitions. When you need full control over an animation — repeating it, sequencing multiple animations, or driving it from external events — use explicit animation widgets like `AnimatedBuilder` with a dedicated `AnimationController`.

## Constructor Signature

```dart
AnimatedContainer({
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
  required Duration duration,
  Curve curve = Curves.linear,
  VoidCallback? onEnd,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `duration` | `Duration` | required | The time over which to animate property changes. |
| `curve` | `Curve` | `Curves.linear` | The animation easing curve (e.g., `Curves.easeInOut`, `Curves.bounceOut`). |
| `width` | `double?` | `null` | Target width; animates from old to new when changed in `setState`. |
| `height` | `double?` | `null` | Target height; animates from old to new when changed in `setState`. |
| `color` | `Color?` | `null` | Background color; animates between color values. Cannot be set if `decoration` is also set. |
| `decoration` | `Decoration?` | `null` | Full decoration (color, gradient, border, radius, shadow); animates between values. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Internal padding; animates its size change. |
| `margin` | `EdgeInsetsGeometry?` | `null` | External margin; animates its size change. |
| `alignment` | `AlignmentGeometry?` | `null` | Alignment of the child within the container; animates position. |
| `constraints` | `BoxConstraints?` | `null` | Min/max width and height constraints; animates between constraint values. |
| `onEnd` | `VoidCallback?` | `null` | Callback invoked when an animation completes; useful for chaining transitions. |
| `transform` | `Matrix4?` | `null` | 3D transformation matrix; animates between transform values. |

## Usage Guidelines

- You must use a `StatefulWidget` with `setState` to trigger `AnimatedContainer` animations — simply changing the values passed to it causes the animation to play.
- Use `curve: Curves.easeInOut` for most UI transitions; it feels natural for expand/collapse and size changes. Use `Curves.elasticOut` for playful spring-like effects.
- Do not set both `color` and `decoration` simultaneously — they conflict. If you need a gradient or border alongside a color, put everything inside `BoxDecoration`.
- Keep `duration` between `200ms` and `400ms` for most interactions — shorter feels responsive, longer feels deliberate. Avoid durations above `600ms` for user-triggered transitions.
- Use `onEnd` to chain follow-up actions after the animation completes, such as navigating to another screen or triggering a second animation.
- For animating opacity, use `AnimatedOpacity` instead of layering `AnimatedContainer` with a color alpha transition, as the dedicated widget is more efficient.

## Code Example

```dart
// Toggle between expanded and collapsed state on tap
bool _expanded = false;

GestureDetector(
  onTap: () => setState(() => _expanded = !_expanded),
  child: AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
    width: _expanded ? 200.0 : 100.0,
    height: _expanded ? 200.0 : 100.0,
    decoration: BoxDecoration(
      color: _expanded
          ? Theme.of(context).colorScheme.primaryContainer
          : Theme.of(context).colorScheme.surfaceVariant,
      borderRadius: BorderRadius.circular(_expanded ? 24 : 8),
    ),
    child: const Center(child: Text('Tap me')),
  ),
)
```

## Related Widgets

- **Container** — the non-animated counterpart; identical properties but changes apply instantly without animation.
- **AnimatedOpacity** — a dedicated implicit animation widget for fading widgets in and out; more efficient than alpha-animating color.
- **AnimatedPadding** — animates only the padding property, useful when you only need to animate spacing changes.
- **AnimatedBuilder** — for explicit, controller-driven animations where you need precise control over timing and sequencing.
