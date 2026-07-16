# CircularProgressIndicator

A Material Design circular progress indicator that communicates an ongoing operation, either with a known completion percentage or as an indefinite spinner.

## What is it?

`CircularProgressIndicator` renders an arc that sweeps around a circle to indicate progress. It operates in two modes: **determinate** (when `value` is set to a number between 0.0 and 1.0) and **indeterminate** (when `value` is `null`), in which case it animates continuously as a spinning arc, commonly used as a loading spinner.

It is part of a broader family of progress indicators in Material Design 3 that communicate activity state to users. The M3 specification recommends using circular indicators for small, self-contained loading contexts — such as inside a button, an avatar placeholder, or a list item — while linear indicators are better suited to full-width progress bars (e.g., file download progress).

`CircularProgressIndicator` does not size itself; it takes the available space from its parent. Wrap it in a `SizedBox` to constrain its dimensions. The widget is purely visual; it does not manage the async operation itself — you must provide the `value` from your own state or animation.

## Constructor Signature

```dart
CircularProgressIndicator({
  Key? key,
  double? value,
  Color? backgroundColor,
  Color? color,
  Animation<Color?>? valueColor,
  double strokeWidth = 4.0,
  double strokeAlign = BorderSide.strokeAlignCenter,
  String? semanticsLabel,
  String? semanticsValue,
  StrokeCap? strokeCap,
  @Deprecated() double? year2023,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `double?` | `null` | Progress from 0.0 to 1.0. `null` produces an indeterminate spinner. |
| `strokeWidth` | `double` | `4.0` | Thickness of the circular arc line. |
| `strokeCap` | `StrokeCap?` | `StrokeCap.round` (M3) | Shape of the arc's endpoints: `round`, `butt`, or `square`. |
| `strokeAlign` | `double` | `0.0` (center) | Positions the stroke inside (-1.0), centered (0.0), or outside (1.0) the bounds. |
| `backgroundColor` | `Color?` | `null` | Color of the unfilled circular track behind the arc. |
| `color` | `Color?` | theme primary | Color of the sweeping arc (shorthand for a static `valueColor`). |
| `valueColor` | `Animation<Color?>?` | `null` | Animated color for the arc; overrides `color` when set. |
| `semanticsLabel` | `String?` | `null` | Accessibility label describing the purpose of the indicator. |
| `semanticsValue` | `String?` | `null` | Accessibility value announcing the current progress percentage. |

## Usage Guidelines

- Always wrap `CircularProgressIndicator` in a `SizedBox` (or `ConstrainedBox`) with explicit dimensions, because the indicator expands to fill available space and may become unexpectedly large.
- Provide `semanticsLabel` (e.g., `'Loading profile'`) and, for determinate indicators, `semanticsValue` (e.g., `'50%'`) so screen reader users receive meaningful progress information.
- Use the indeterminate mode (`value: null`) when the total duration of the operation is unknown; switch to determinate mode when you can accurately report completion percentage.
- For full-screen loading screens, center the indicator and optionally add a short label below it explaining what is loading.
- Avoid showing a circular indicator inside a `ListTile` or small widget without constraining its size — use a small fixed `SizedBox(width: 24, height: 24)` wrap.
- Do not block user interaction with a modal loading overlay for operations longer than a few seconds; show a loading state within the relevant widget instead and allow the rest of the UI to remain usable.

## Code Example

```dart
// Determinate circular indicator inside a SizedBox
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    SizedBox(
      width: 64,
      height: 64,
      child: CircularProgressIndicator(
        value: 0.65, // 65% complete
        strokeWidth: 6,
        backgroundColor: Colors.grey.shade300,
        semanticsLabel: 'Upload progress',
        semanticsValue: '65%',
      ),
    ),
    const SizedBox(height: 16),
    const Text('Uploading... 65%'),
  ],
)
```

## Related Widgets

- **LinearProgressIndicator** — a horizontal progress bar; prefer for full-width or file-download-style progress.
- **RefreshIndicator** — uses a circular indicator as part of the pull-to-refresh gesture pattern.
- **FutureBuilder** — a widget that reacts to async state; pair with `CircularProgressIndicator` to show a spinner while a `Future` is pending.
- **AnimatedBuilder** — use to drive a determinate indicator's `value` from a custom `AnimationController`.
