# Row

A widget that lays out its children in a horizontal line, forming the backbone of horizontal composition in Flutter layouts.

## What is it?

`Row` is a flex layout container that arranges its children side by side along the horizontal axis. It is one of the two fundamental layout primitives in Flutter (along with `Column`) and maps directly to the CSS Flexbox concept of a row-direction flex container. Under the hood, `Row` extends `Flex` with `direction` set to `Axis.horizontal`.

Children of a `Row` are sized first (their intrinsic width is measured), and then positioned along the main axis based on `mainAxisAlignment`. If any child needs to claim the remaining free space, wrap it in an `Expanded` or `Flexible` widget. If the total width of all children exceeds the available space and no `Expanded` or `Flexible` is present, Flutter will show a yellow-and-black "overflow" warning stripe at runtime.

Material Design 3 uses horizontal layouts extensively — for example, inside `AppBar` actions, `BottomNavigationBar` items, `ButtonBar`, and `ListTile` leading/trailing slots. Understanding `Row` deeply is essential to building those components from scratch or customising them.

## Constructor Signature

```dart
Row({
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
| `mainAxisAlignment` | `MainAxisAlignment` | `MainAxisAlignment.start` | How children are placed along the horizontal axis. |
| `mainAxisSize` | `MainAxisSize` | `MainAxisSize.max` | Whether the row takes the full available width (`max`) or only wraps its children (`min`). |
| `crossAxisAlignment` | `CrossAxisAlignment` | `CrossAxisAlignment.center` | How children are aligned vertically within the row. |
| `textDirection` | `TextDirection?` | inherited | Determines the order of children (LTR or RTL). Affects `start` and `end` alignment values. |
| `verticalDirection` | `VerticalDirection` | `VerticalDirection.down` | Controls the meaning of `start` and `end` for the cross axis. |
| `textBaseline` | `TextBaseline?` | `null` | Required when `crossAxisAlignment` is `CrossAxisAlignment.baseline`. |
| `children` | `List<Widget>` | `const []` | The widgets to display inside this row. |

## Usage Guidelines

- Wrap children in `Expanded` to distribute remaining horizontal space proportionally; use the `flex` factor to control ratios.
- Avoid placing an unconstrained scrollable (such as `ListView`) directly inside a `Row` — it will cause an unbounded-width layout error. Use `Expanded` or provide a fixed width instead.
- Use `mainAxisSize: MainAxisSize.min` when you want the row to shrink-wrap its children instead of occupying the full available width (e.g., inside a `Center` or `Card`).
- When mixing text of different sizes, set `crossAxisAlignment: CrossAxisAlignment.baseline` and provide `textBaseline: TextBaseline.alphabetic` to align text on the reading line.
- Ensure touch targets for any tappable children are at least 48 x 48 dp, as recommended by Material Design 3 accessibility guidelines.
- For layouts where children may not all fit in one line, use `Wrap` instead of `Row` — it automatically wraps overflow children onto a new line.

## Code Example

```dart
// A row with a leading icon, expanding text, and a trailing button
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    const Icon(Icons.info_outline),
    const SizedBox(width: 8),
    Expanded(
      child: Text(
        'Distributed across the available space',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ),
    TextButton(
      onPressed: () {},
      child: const Text('Action'),
    ),
  ],
)
```

## Related Widgets

- **`Column`** — the vertical counterpart of `Row`; lays children out along the vertical axis.
- **`Expanded`** — wraps a `Row` child so it fills the remaining horizontal space.
- **`Wrap`** — similar to `Row` but wraps overflowing children onto a new line instead of clipping or overflowing.
- **`Flex`** — the superclass of both `Row` and `Column`; use it when you need a runtime-configurable axis direction.

