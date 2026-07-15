# Wrap

A layout widget that displays its children in multiple runs, automatically wrapping to a new line when space runs out.

## What is it?

`Wrap` is a flex-like layout widget that places children along a main axis (horizontal by default) and starts a new "run" — a new row or column — whenever the remaining space on the current run cannot fit the next child. This makes `Wrap` the ideal choice for responsive tag lists, filter chip groups, action button rows, and any layout where the number of items is variable or the available width is unpredictable.

Unlike `Row`, which overflows when children are too wide, `Wrap` gracefully handles overflow by reflowing children to additional runs. Each run is independently aligned, and runs themselves are distributed according to `runAlignment`. The `Wrap` widget respects text direction (LTR/RTL) when laying out children horizontally.

Material Design 3 uses wrapping layouts in components such as Filter Chips and Input Chips groups, where a user-selected set of chips must flow naturally across varying screen widths. The Wrap widget is the natural Flutter primitive for implementing these M3 patterns.

## Constructor Signature

```dart
Wrap({
  Key? key,
  Axis direction = Axis.horizontal,
  WrapAlignment alignment = WrapAlignment.start,
  double spacing = 0.0,
  WrapAlignment runAlignment = WrapAlignment.start,
  double runSpacing = 0.0,
  WrapCrossAlignment crossAxisAlignment = WrapCrossAlignment.start,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  Clip clipBehavior = Clip.none,
  List<Widget> children = const <Widget>[],
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `direction` | `Axis` | `Axis.horizontal` | The main axis along which children are placed before wrapping. |
| `alignment` | `WrapAlignment` | `WrapAlignment.start` | How children within a single run are aligned along the main axis. |
| `spacing` | `double` | `0.0` | Gap between children within the same run, along the main axis. |
| `runAlignment` | `WrapAlignment` | `WrapAlignment.start` | How the runs themselves are aligned along the cross axis. |
| `runSpacing` | `double` | `0.0` | Gap between consecutive runs, along the cross axis. |
| `crossAxisAlignment` | `WrapCrossAlignment` | `WrapCrossAlignment.start` | How children within a run are aligned in the cross axis direction. |
| `textDirection` | `TextDirection?` | inherited | Determines whether children flow left-to-right or right-to-left. |
| `clipBehavior` | `Clip` | `Clip.none` | Whether to clip children that overflow the wrap bounds. |
| `children` | `List<Widget>` | `const []` | The widgets to lay out in wrapping runs. |

## Usage Guidelines

- Use `Wrap` instead of `Row` whenever the number of children is unknown at build time or the screen width may not accommodate all children in a single line.
- Set `spacing` and `runSpacing` consistently (e.g., 8 dp) to create a visually uniform grid-like appearance, as recommended by M3 chip group guidelines.
- For filter or input chip groups, each chip should have a minimum touch target of 32 dp height (M3 compact) to 48 dp (M3 full), plus sufficient horizontal spacing.
- Avoid placing `Wrap` inside an unconstrained width (e.g., a `Row` without `Expanded`) — it needs bounded constraints to calculate when to start new runs.
- Use `direction: Axis.vertical` when you want children to flow downward first and start new columns when the height is full — useful for multi-column tag layouts on wide screens.

## Code Example

```dart
// A group of selectable filter chips that wraps across lines
Wrap(
  spacing: 8,
  runSpacing: 8,
  children: [
    'Flutter',
    'Dart',
    'Material 3',
    'Widgets',
    'Layout',
    'Animation',
  ].map((label) => FilterChip(
    label: Text(label),
    selected: false,
    onSelected: (_) {},
  )).toList(),
)
```

## Related Widgets

- **`Row`** — use when you know all children fit on a single line and you need fine-grained alignment control.
- **`GridView`** — use when children have uniform sizes and you want a structured grid with a fixed number of columns.
- **`Flow`** — a lower-level alternative to `Wrap` with a custom `FlowDelegate` for more complex flowing layouts.
- **`FilterChip`** / **`InputChip`** — common children of a `Wrap` in Material Design 3 interfaces.