# Expanded

A widget that causes a child of a Row, Column, or Flex to fill the available space along the main axis.

## What is it?

`Expanded` is a single-purpose layout widget that forces its child to occupy all the remaining free space along the main axis of its parent `Row`, `Column`, or `Flex`. It is equivalent to wrapping a child in a `Flexible` widget with `fit: FlexFit.tight`, meaning the child is required to fill its allocated space — it cannot shrink below it.

When multiple `Expanded` widgets are present in the same flex container, the available space is divided proportionally according to each widget's `flex` factor (an integer defaulting to 1). For example, two `Expanded` children with `flex: 2` and `flex: 1` will receive two-thirds and one-third of the available space respectively.

The key conceptual difference between `Expanded` and `Flexible` is the fit: `Expanded` forces the child to fill its portion (`FlexFit.tight`), while `Flexible` merely gives the child permission to use up to its portion, allowing it to be smaller if its intrinsic size is less (`FlexFit.loose`). Use `Flexible` when you want proportional sizing but do not want to force the child to stretch.

## Constructor Signature

```dart
Expanded({
  Key? key,
  int flex = 1,
  required Widget child,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `flex` | `int` | `1` | The flex factor for this child. Higher values claim proportionally more available space. |
| `child` | `Widget` | required | The widget to expand along the main axis of the parent flex container. |

## Usage Guidelines

- `Expanded` must be a direct child of a `Row`, `Column`, or `Flex` — using it elsewhere will cause a runtime error.
- Use `flex` to create proportional layouts: for example, `flex: 2` on a left panel and `flex: 1` on a right panel gives a 2:1 split, common in M3 adaptive layouts on tablets and desktops.
- Prefer `Flexible` over `Expanded` when the child has a natural minimum size that should be respected (e.g., a text widget that should shrink if the text is short).
- Avoid placing another scrollable (like `ListView`) inside `Expanded` in a `Column` without also using a `ConstrainedBox` — the `Expanded` provides the height constraint the inner `ListView` needs to render correctly.
- Never use `Expanded` inside a `Stack` or any non-flex parent; it is only meaningful inside `Row`, `Column`, or `Flex`.
- In adaptive layouts following M3 guidelines, use `Expanded` to divide screen real estate between navigation panels and content areas on wider screens.

## Code Example

```dart
// A two-panel layout with a 1:2 flex ratio
Row(
  children: [
    Expanded(
      flex: 1,
      child: Container(
        color: Theme.of(context).colorScheme.secondaryContainer,
        padding: const EdgeInsets.all(16),
        child: const Text('Side Panel'),
      ),
    ),
    Expanded(
      flex: 2,
      child: Container(
        color: Theme.of(context).colorScheme.surface,
        padding: const EdgeInsets.all(16),
        child: const Text('Main Content'),
      ),
    ),
  ],
)
```

## Related Widgets

- **`Flexible`** — like `Expanded` but with `FlexFit.loose`, allowing the child to be smaller than its allocated space.
- **`Row`** / **`Column`** — the parent flex containers that `Expanded` must live inside.
- **`SizedBox`** — use for fixed-size spacing between flex children; does not participate in flex distribution.
- **`Spacer`** — a convenience widget that is equivalent to `Expanded(child: SizedBox.shrink())`; creates proportional empty space between siblings.

