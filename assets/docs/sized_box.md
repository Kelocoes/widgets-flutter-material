# SizedBox

A widget that imposes specific size constraints on its child or creates fixed-size blank space in a layout.

## What is it?

`SizedBox` is a lightweight layout widget with a single purpose: force a specific width, height, or both onto its child. If a child is provided, the `SizedBox` overrides the constraints passed from its parent and tells the child it must be exactly the specified size (subject to the parent's own constraints). If no child is provided, `SizedBox` acts as a blank spacer that occupies the given dimensions.

Because `SizedBox` is a single-render-object widget with no decoration logic, it is far more efficient than `Container` for fixed-size spacing. The named constructor `SizedBox.expand()` creates a box that grows to fill all available space in both axes, and `SizedBox.shrink()` creates a zero-size box — useful as an invisible placeholder.

In Material Design 3, consistent spacing between components is fundamental. Rather than relying on `Padding` for every gap, many Flutter developers use `SizedBox(height: 8)` or `SizedBox(width: 16)` between children in a `Column` or `Row` to create precise, intentional spacing that aligns with M3 spacing tokens.

## Constructor Signature

```dart
SizedBox({
  Key? key,
  double? width,
  double? height,
  Widget? child,
})

// Named constructors
SizedBox.expand({Key? key, Widget? child})
SizedBox.shrink({Key? key, Widget? child})
SizedBox.fromSize({Key? key, Widget? child, Size? size})
SizedBox.square({Key? key, Widget? child, double? dimension})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `width` | `double?` | `null` | Forces the child (or the box itself) to be exactly this wide. |
| `height` | `double?` | `null` | Forces the child (or the box itself) to be exactly this tall. |
| `child` | `Widget?` | `null` | The widget to size. If null, the box is an empty spacer. |

## Usage Guidelines

- Use `SizedBox(height: n)` or `SizedBox(width: n)` between items in a `Column` or `Row` for explicit, readable spacing — it is more intentional than using `Padding` for gaps.
- Use `SizedBox.expand()` as an alternative to `Expanded` when you need a child to fill all available space without being inside a `Row`/`Column` flex layout.
- Use `SizedBox.shrink()` as an invisible zero-size widget — a common pattern to conditionally show/hide a widget without re-ordering the widget tree.
- Avoid using `SizedBox` to set a size that could conflict with the parent's tight constraints — Flutter will clamp the size to the parent's bounds and may show no effect.
- For responsive layouts, use `FractionallySizedBox` instead of hardcoded `SizedBox` values when you want the size to scale with the parent's available space.
- Material Design 3 spacing tokens suggest multiples of 4 dp (4, 8, 12, 16, 24, 32, 48 dp). Use those values for `SizedBox` spacers to maintain design consistency.

## Code Example

```dart
// Spacing items in a Column using SizedBox
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Title', style: Theme.of(context).textTheme.headlineSmall),
    const SizedBox(height: 8),
    Text('Subtitle', style: Theme.of(context).textTheme.bodyMedium),
    const SizedBox(height: 16),
    SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(
        onPressed: () {},
        child: const Text('Continue'),
      ),
    ),
  ],
)
```

## Related Widgets

- **`Padding`** — use when you need space inside a widget's borders rather than fixed-size spacing between siblings.
- **`Container`** — use when you need size constraints combined with decoration, color, or alignment in one widget.
- **`Expanded`** — use inside `Row`/`Column` to fill remaining space proportionally rather than with a fixed size.
- **`FractionallySizedBox`** — use when you want the size to be a fraction of the parent's size rather than a fixed pixel value.

