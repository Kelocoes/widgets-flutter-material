# RangeSlider

A Material Design slider with two thumbs for selecting a continuous or discrete value range.

## What is it?

The `RangeSlider` widget extends the concept of a single-thumb `Slider` to support two independently draggable thumbs — a start (lower) thumb and an end (upper) thumb — allowing users to define both the minimum and maximum of a selected range. Common use cases include filtering products by price range, setting a minimum and maximum age in a search filter, or choosing the duration window for an event.

The selected range is represented by a `RangeValues` object containing `start` and `end` doubles, both constrained within the `min`..`max` bounds. The widget automatically prevents the start thumb from crossing the end thumb and vice versa, so the range is always valid. When `divisions` is specified, both thumbs snap to discrete steps, and optional floating `RangeLabels` appear above each thumb while dragging.

In Material Design 3, `RangeSlider` shares its theming with `Slider` through `SliderThemeData`. The active track segment (between the two thumbs) is drawn with the `activeColor`, and the inactive segments (outside the range) use `inactiveColor`. Both thumbs respond to focus, hover, and press states independently.

## Constructor Signature

```dart
RangeSlider({
  Key? key,
  required RangeValues values,
  double? secondaryTrackValue,
  required ValueChanged<RangeValues>? onChanged,
  ValueChanged<RangeValues>? onChangeStart,
  ValueChanged<RangeValues>? onChangeEnd,
  double min = 0.0,
  double max = 1.0,
  int? divisions,
  RangeLabels? labels,
  Color? activeColor,
  Color? inactiveColor,
  Color? secondaryActiveColor,
  WidgetStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  SemanticFormatterCallback? semanticFormatterCallback,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `values` | `RangeValues` | required | The current start and end values of the selected range. |
| `onChanged` | `ValueChanged<RangeValues>?` | required | Called continuously while the user drags either thumb. Set to `null` to disable. |
| `min` | `double` | `0.0` | The minimum possible value (lower bound of the track). |
| `max` | `double` | `1.0` | The maximum possible value (upper bound of the track). |
| `divisions` | `int?` | `null` | Number of discrete steps. When `null`, the slider is continuous. |
| `labels` | `RangeLabels?` | `null` | Labels shown above the start and end thumbs during drag (requires `divisions` to be set). |
| `activeColor` | `Color?` | theme primary | Color of the track between the two thumbs and the thumbs themselves. |
| `inactiveColor` | `Color?` | theme surfaceContainerHighest | Color of the track outside the selected range. |
| `onChangeStart` | `ValueChanged<RangeValues>?` | `null` | Called once when the user starts dragging a thumb. |
| `onChangeEnd` | `ValueChanged<RangeValues>?` | `null` | Called once when the user releases a thumb. Use for expensive operations. |
| `semanticFormatterCallback` | `SemanticFormatterCallback?` | `null` | Formats values for screen reader announcements (e.g., `'$50'` instead of `'50'`). |

## Usage Guidelines

- Display the current `start` and `end` values in a `Text` widget alongside the slider so users always know the exact selected range without relying on the tooltip labels alone.
- Use `onChangeEnd` for expensive side effects like network filtering requests. The `onChanged` callback fires on every intermediate drag position, which can cause excessive rebuilds or API calls if used for such operations.
- Set `divisions` when the range values map to meaningful discrete steps (e.g., age brackets of 5 years, price tiers of $10). Leave it as `null` for inherently continuous values like geographic coordinates.
- Always provide `labels` alongside `divisions` so users see clear textual feedback of their selection while dragging. Format the labels with appropriate units or abbreviations (e.g., `RangeLabels('\$${start.round()}', '\$${end.round()}')`).
- Provide a `semanticFormatterCallback` that returns human-readable strings (e.g., including currency symbols or units). Screen readers will speak these instead of the raw `double` value.
- Ensure the `RangeSlider` is given sufficient horizontal space — a constrained width makes the two thumbs difficult to manipulate independently, especially when the range is narrow.

## Code Example

```dart
// Price range filter
RangeValues _priceRange = const RangeValues(20, 80);

Column(
  children: [
    RangeSlider(
      values: _priceRange,
      min: 0,
      max: 200,
      divisions: 20,
      labels: RangeLabels(
        '\$${_priceRange.start.round()}',
        '\$${_priceRange.end.round()}',
      ),
      onChanged: (RangeValues newValues) {
        setState(() => _priceRange = newValues);
      },
    ),
    Text(
      'Price: \$${_priceRange.start.round()} – \$${_priceRange.end.round()}',
    ),
  ],
)
```

## Related Widgets

- **Slider** — use when only a single value needs to be selected rather than a range.
- **TextField** — use when users need to type exact numeric boundary values for precision (e.g., in an advanced search form).
- **FilterChip** — use for discrete, named filter categories as an alternative to range selection when values are enumerable.
