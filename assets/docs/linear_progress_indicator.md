# LinearProgressIndicator

A Material Design horizontal progress bar that shows how far along an operation is, or animates indefinitely when duration is unknown.

## What is it?

`LinearProgressIndicator` renders a thin horizontal bar that fills from left to right to visualize progress. Like `CircularProgressIndicator`, it operates in two modes: **determinate** (when `value` is a number from 0.0 to 1.0, representing percentage complete) and **indeterminate** (when `value` is `null`, showing a continuous animated shimmer).

In Material Design 3, the linear progress indicator was updated with a rounded `borderRadius` by default, a stop indicator dot at the trailing end for determinate progress, and distinct colors for the active track and the buffer track. The `LinearProgressIndicator` is best suited for progress that occupies a wide horizontal span — such as file downloads, form step completions, or media buffering — where a full-width visual cue is more informative than a small spinner.

The widget always fills its horizontal parent's width. Use it inside a `SizedBox` or within a layout widget that constrains its width and height as needed.

## Constructor Signature

```dart
LinearProgressIndicator({
  Key? key,
  double? value,
  Color? backgroundColor,
  Color? color,
  Animation<Color?>? valueColor,
  double? minHeight,
  String? semanticsLabel,
  String? semanticsValue,
  BorderRadiusGeometry borderRadius = BorderRadius.zero,
  Color? stopIndicatorColor,
  double? stopIndicatorRadius,
  double? trackGap,
  double? year2023,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `double?` | `null` | Progress from 0.0 to 1.0; `null` makes the indicator indeterminate. |
| `minHeight` | `double?` | `4.0` | Minimum height of the progress bar track. |
| `borderRadius` | `BorderRadiusGeometry` | `BorderRadius.zero` | Rounds the corners of the track and progress fill. |
| `backgroundColor` | `Color?` | theme surfaceVariant | Color of the unfilled track behind the progress fill. |
| `color` | `Color?` | theme primary | Color of the filled progress portion (shorthand for a static `valueColor`). |
| `valueColor` | `Animation<Color?>?` | `null` | Animated color for the fill; overrides `color` when set. |
| `stopIndicatorColor` | `Color?` | theme primary | Color of the M3 stop indicator dot at the progress endpoint. |
| `stopIndicatorRadius` | `double?` | `2.0` | Radius of the M3 stop indicator dot. |
| `trackGap` | `double?` | `4.0` | Gap in logical pixels between the progress fill and the stop indicator. |
| `semanticsLabel` | `String?` | `null` | Accessibility label describing the purpose of the indicator. |
| `semanticsValue` | `String?` | `null` | Accessibility value announcing the current progress percentage. |

## Usage Guidelines

- Use `LinearProgressIndicator` at the top of a screen or section (e.g., just below an `AppBar`) for page-level loading, and inline within content (e.g., inside a card) for item-level progress.
- Set `borderRadius: BorderRadius.circular(8)` to match the M3 rounded-corner style recommended for modern Material apps.
- For determinate progress, compute `value` as `completedUnits / totalUnits` and update it with `setState` as progress advances.
- Provide `semanticsLabel` so screen readers can describe what is loading, and `semanticsValue` (e.g., `'${(value! * 100).toStringAsFixed(0)}%'`) for determinate progress.
- Keep `minHeight` at `4.0` for standard use. Increase it (e.g., to `8.0`) only when the indicator needs to be more prominent, such as in a media player seek bar.
- Do not use `LinearProgressIndicator` as a step/wizard progress bar — use `Stepper` for that interaction pattern.

## Code Example

```dart
// Determinate linear indicator showing download progress
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Text('Downloading update...'),
    const SizedBox(height: 8),
    LinearProgressIndicator(
      value: 0.45,
      minHeight: 6,
      borderRadius: BorderRadius.circular(8),
      backgroundColor: Colors.grey.shade200,
      semanticsLabel: 'Download progress',
      semanticsValue: '45%',
    ),
    const SizedBox(height: 4),
    const Text('45%'),
  ],
)
```

## Related Widgets

- **CircularProgressIndicator** — use for compact, inline loading spinners where horizontal space is limited.
- **Stepper** — for step-by-step form or wizard progress with explicit step indicators.
- **RefreshIndicator** — wraps a scroll view and shows a circular spinner on pull-to-refresh; uses a circular indicator internally.
- **FutureBuilder** — pair with `LinearProgressIndicator` to show indeterminate progress while a `Future` is pending.