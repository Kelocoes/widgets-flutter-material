# Table

A layout widget that arranges children in a rigid grid of rows and columns, providing precise control over column widths and cell alignment.

## What is it?

The `Table` widget implements the CSS-like table layout algorithm, organizing children into a fixed grid where each cell belongs to a specific row and column. Unlike `DataTable`, which is a Material-styled component, `Table` is a pure layout widget from the widgets layer — it provides no headers, sorting, or Material visual styling. This makes it flexible for displaying any tabular content with full control over appearance.

In a `Table`, each row is a `TableRow`, and each `TableRow` contains a list of child widgets that map to the columns. All rows must have the same number of children (equal to the number of columns). Column widths can be configured independently using `FlexColumnWidth`, `FixedColumnWidth`, `FractionColumnWidth`, `IntrinsicColumnWidth`, or `MaxColumnWidth` strategies, giving fine-grained control over how each column sizes itself.

`Table` is a good choice for data that does not need Material table chrome (sort arrows, checkboxes, row hover) — for example, displaying a simple schedule, a pricing comparison grid, or a data summary panel with custom cell widgets.

## Constructor Signature

```dart
Table({
  Key? key,
  List<TableRow> children = const [],
  Map<int, TableColumnWidth>? columnWidths,
  TableColumnWidth defaultColumnWidth = const FlexColumnWidth(),
  TextDirection? textDirection,
  TableBorder? border,
  TableCellVerticalAlignment defaultVerticalAlignment =
      TableCellVerticalAlignment.top,
  TextBaseline? textBaseline,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `children` | `List<TableRow>` | `[]` | The rows of the table; each `TableRow` contains a list of cell widgets. |
| `columnWidths` | `Map<int, TableColumnWidth>?` | `null` | Per-column width strategies keyed by column index. |
| `defaultColumnWidth` | `TableColumnWidth` | `FlexColumnWidth()` | Width strategy applied to columns not specified in `columnWidths`. |
| `border` | `TableBorder?` | `null` | Border drawn around the table and between cells. |
| `defaultVerticalAlignment` | `TableCellVerticalAlignment` | `top` | Vertical alignment of cells within their row: `top`, `middle`, `bottom`, `baseline`, `fill`. |
| `textBaseline` | `TextBaseline?` | `null` | Baseline type used when `defaultVerticalAlignment` is `baseline`. |
| `textDirection` | `TextDirection?` | `null` | Reading direction for the table columns (affects column ordering). |

## Usage Guidelines

- Use `FixedColumnWidth` for columns with known widths (like an index or icon column) and `FlexColumnWidth` for columns that should share remaining space proportionally.
- Add `TableBorder.all()` or `TableBorder.symmetric()` to draw visible grid lines; omit `border` for a borderless table that relies on spacing and background color for visual separation.
- Wrap individual cells in a `Padding` widget for cell-level spacing — `Table` does not provide `cellPadding` natively.
- For header rows, place a `TableRow` with styled header text (bold, different background) as the first child — wrap cells in a `Container` with `color` to apply a header background.
- If the table may exceed the screen width, wrap `Table` in a `SingleChildScrollView` with `scrollDirection: Axis.horizontal`.
- Prefer `DataTable` when you need Material-styled column headers, sort indicators, and row selection checkboxes — use `Table` only when you need total layout control.

## Code Example

```dart
// Simple pricing table with fixed first column and flexible value column
Table(
  border: TableBorder.all(color: Colors.grey.shade300),
  columnWidths: const {
    0: FixedColumnWidth(140),
    1: FlexColumnWidth(),
  },
  children: [
    TableRow(
      decoration: BoxDecoration(color: Colors.grey.shade100),
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text('Plan', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text('Price', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    ),
    const TableRow(children: [
      Padding(padding: EdgeInsets.all(8), child: Text('Basic')),
      Padding(padding: EdgeInsets.all(8), child: Text('\$9 / mo')),
    ]),
    const TableRow(children: [
      Padding(padding: EdgeInsets.all(8), child: Text('Pro')),
      Padding(padding: EdgeInsets.all(8), child: Text('\$29 / mo')),
    ]),
  ],
)
```

## Related Widgets

- **DataTable** — a Material 3 styled table with column headers, sort indicators, and row selection; use when you need M3 visual fidelity.
- **GridView** — an alternative for uniform-sized items in a grid; use when cells are equal-sized cards rather than mixed tabular data.
- **Row** / **Column** — for simple two-column layouts a `Row` of `Expanded` widgets is often simpler than a `Table`.
