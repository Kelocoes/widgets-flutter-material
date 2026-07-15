# Column

A widget that lays out its children in a vertical line, forming the primary tool for vertical composition in Flutter layouts.

## What is it?

`Column` is a flex layout container that arranges its children one above another along the vertical axis. It is the vertical counterpart of `Row` and, together with `Row`, makes up the core of Flutter's Flexbox-inspired layout system. Internally, `Column` extends `Flex` with `direction` set to `Axis.vertical`.

Children of a `Column` are first measured for their intrinsic height and then positioned based on `mainAxisAlignment`. If a child should claim the remaining vertical space, wrap it in an `Expanded` or `Flexible` widget. If the total height of all children exceeds the available space and no `Expanded` is present, Flutter shows a yellow-and-black overflow stripe — consider wrapping the `Column` in a `SingleChildScrollView` to make it scrollable.

Material Design 3 views and screens are almost always structured as a vertical composition of surfaces, sections, and components. `Column` is the natural widget for implementing that top-down structure, from app bars and hero sections down to footers and action rows.

## Constructor Signature

```dart
Column({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  List<Widget> children = const <Widget>[],
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `mainAxisAlignment` | `MainAxisAlignment` | `MainAxisAlignment.start` | How children are placed along the vertical axis. |
| `mainAxisSize` | `MainAxisSize` | `MainAxisSize.max` | Whether the column takes the full available height (`max`) or only wraps its children (`min`). |
| `crossAxisAlignment` | `CrossAxisAlignment` | `CrossAxisAlignment.center` | How children are aligned horizontally within the column. |
| `textDirection` | `TextDirection?` | inherited | Determines how `start` and `end` alignment values are resolved for horizontal placement. |
| `verticalDirection` | `VerticalDirection` | `VerticalDirection.down` | Controls the vertical order of children (`down` = top-to-bottom, `up` = bottom-to-top). |
| `textBaseline` | `TextBaseline?` | `null` | Required when `crossAxisAlignment` is `CrossAxisAlignment.baseline`. |
| `children` | `List<Widget>` | `const []` | The widgets to display inside this column. |

## Usage Guidelines

- Wrap children in `Expanded` to fill remaining vertical space proportionally; use the `flex` factor to control ratios between multiple expanded children.
- Use `mainAxisSize: MainAxisSize.min` when the column lives inside a scrollable or an `AlertDialog` and should shrink-wrap its content rather than stretching to fill the screen.
- To make a long column scrollable, wrap it in a `SingleChildScrollView` rather than using a `ListView`, which is preferable for dynamically-generated lists.
- Set `crossAxisAlignment: CrossAxisAlignment.stretch` to force all children to fill the full column width — useful for buttons and list items.
- Avoid nesting a `Column` directly inside an unbounded vertical space (such as another `Column` or a `ListView` without a fixed height) — this causes layout errors. Use `Flexible` or constrain the inner column explicitly.
- Material Design 3 recommends consistent vertical spacing between content sections (typically 8 dp, 16 dp, or 24 dp). Use `SizedBox(height: n)` between children to maintain rhythmic spacing.

## Code Example

```dart
// A profile card laid out vertically
Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    const CircleAvatar(radius: 40, backgroundImage: NetworkImage('...')),
    const SizedBox(height: 12),
    Text('Jane Doe', style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 4),
    Text('Flutter Developer', style: Theme.of(context).textTheme.bodyMedium),
    const SizedBox(height: 16),
    FilledButton(onPressed: () {}, child: const Text('Follow')),
  ],
)
```

## Related Widgets

- **`Row`** — the horizontal counterpart of `Column`; lays children out side by side.
- **`Expanded`** — wraps a `Column` child so it fills the remaining vertical space.
- **`SingleChildScrollView`** — wraps a `Column` to make it scrollable when content may exceed the screen height.
- **`Flex`** — the superclass of both `Column` and `Row`; useful when the axis direction needs to be determined at runtime.

