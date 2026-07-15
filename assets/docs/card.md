# Card

A Material Design 3 surface container that groups related content and actions with a subtle elevation and rounded corners.

## What is it?

The `Card` widget represents a "sheet of material" used to group related pieces of information — such as an article summary, a product, a contact, or a setting — into a visually distinct, self-contained unit. It renders with rounded corners and an optional shadow that reflects its elevation above the surrounding surface.

Material Design 3 defines three variants of cards: **Elevated** (with a drop shadow), **Filled** (with a tinted surface color and no shadow), and **Outlined** (with a visible border and no elevation). In Flutter, you switch between these by adjusting the `elevation`, `color`, and `shape` properties, or by using the dedicated `Card.filled` and `Card.outlined` constructors introduced in later Flutter versions.

The `Card` widget itself is simply a styled container — it does not impose any layout on its content. You typically place a `Column`, `ListTile`, or `Padding` inside it to arrange the card's children. Cards should not be used as general-purpose backgrounds; use them to group genuinely related content.

## Constructor Signature

```dart
Card({
  Key? key,
  Color? color,
  Color? shadowColor,
  Color? surfaceTintColor,
  double? elevation,
  ShapeBorder? shape,
  bool borderOnForeground = true,
  EdgeInsetsGeometry? margin,
  Clip? clipBehavior,
  Widget? child,
  bool semanticContainer = true,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | The content inside the card. Usually a `Column`, `ListTile`, or `Padding`. |
| `elevation` | `double?` | `1.0` | Z-coordinate that controls the drop shadow size. Use `0` for flat cards. |
| `color` | `Color?` | theme surface | Background fill color of the card. |
| `shadowColor` | `Color?` | theme shadow | Color of the elevation shadow beneath the card. |
| `surfaceTintColor` | `Color?` | theme tint | M3 tonal overlay color applied on top of `color` based on elevation. |
| `shape` | `ShapeBorder?` | rounded 12 dp | Border shape; defaults to `RoundedRectangleBorder` with 12 dp radius per M3. |
| `margin` | `EdgeInsetsGeometry?` | `EdgeInsets.all(4)` | Empty space surrounding the card. |
| `clipBehavior` | `Clip?` | `Clip.none` | Whether to clip children to the card's shape. Set to `Clip.antiAlias` when using images. |
| `borderOnForeground` | `bool` | `true` | Whether to paint the border in front of the child. |
| `semanticContainer` | `bool` | `true` | Whether the card's semantics are merged into a single container node. |

## Usage Guidelines

- Use elevated cards to lift content off the background surface and draw attention to it; use filled cards for items that should blend more subtly into the screen.
- Always set `clipBehavior: Clip.antiAlias` when a card's `child` contains an image that should be cropped to the card's rounded corners.
- Avoid stacking multiple cards with high elevation — keep elevation values low (1–3 dp) for cards in lists to prevent visual clutter and follow M3 guidance.
- Cards should not be interactive by themselves; wrap them in an `InkWell` or use a `GestureDetector` if the entire card surface should respond to taps, and ensure the splash respects the card's shape.
- Maintain sufficient contrast between the card's `color` and the underlying `Scaffold` background to make the card surface perceivable, especially in dark theme.
- Do not use `Card` for full-page backgrounds or large surfaces — it is intended for small to medium content units.

## Code Example

```dart
// A simple card with title and subtitle
Card(
  elevation: 2,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Card Title', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text('Supporting content goes here.'),
      ],
    ),
  ),
)
```

## Related Widgets

- **ListTile** — a structured row widget commonly placed inside a `Card` to display an icon, title, subtitle, and trailing widget.
- **InkWell** — adds Material ink splash to any widget; wrap a `Card`'s child with it to make the card tappable with visual feedback.
- **Container** — a more general-purpose box; use `BoxDecoration` with `Container` when you need full control over decoration without Material semantics.
- **Surface** (conceptual) — in M3, `Card` is one expression of a Surface; `Dialog` and `BottomSheet` are others that follow the same elevation and tonal color rules.
