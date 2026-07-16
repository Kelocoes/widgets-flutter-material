# DataTable

A Material Design widget for displaying structured data in a sortable table with rows and labeled columns.

## What is it?

`DataTable` renders a Material-styled HTML-like table with a heading row and any number of data rows. Each column is defined by a `DataColumn` object (specifying a label and optional sort callback), and each row is defined by a `DataRow` object containing `DataCell` widgets for each column's value. The widget automatically handles the alignment, padding, and typography prescribed by the Material Design specification for data tables.

Material Design 3's data table guidelines specify that tables should be used to present sets of comparable, structured data — financial data, analytics, or administration panels — where users need to scan values across rows and columns. M3 recommends generous row heights for readability, clear column headers with sort indicators, and optional row-level selection via checkboxes.

`DataTable` handles sorting indicators (an arrow icon on the sorted column header) and row selection checkboxes, but it does not manage sort state internally — you must update `sortColumnIndex` and `sortAscending` in a `StatefulWidget` when the user taps a column header. For large datasets, wrap `DataTable` in a `SingleChildScrollView` or consider `PaginatedDataTable` for built-in pagination.

## Constructor Signature

```dart
DataTable({
  Key? key,
  required List<DataColumn> columns,
  int? sortColumnIndex,
  bool sortAscending = true,
  ValueSetter<bool?>? onSelectAll,
  MaterialStateProperty<Color?>? dataRowColor,
  double? dataRowMinHeight,
  double? dataRowMaxHeight,
  TextStyle? dataTextStyle,
  MaterialStateProperty<Color?>? headingRowColor,
  double? headingRowHeight,
  TextStyle? headingTextStyle,
  double? horizontalMargin,
  double? columnSpacing,
  bool showCheckboxColumn = true,
  bool showBottomBorder = false,
  double? dividerThickness,
  required List<DataRow> rows,
  double? checkboxHorizontalMargin,
  TableBorder? border,
  Clip clipBehavior = Clip.none,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `columns` | `List<DataColumn>` | required | Column definitions; each has a `label` widget and optional `onSort` callback. |
| `rows` | `List<DataRow>` | required | Row data; each has a list of `DataCell` widgets and optional `onSelectChanged`. |
| `sortColumnIndex` | `int?` | `null` | Index of the currently sorted column; displays a sort arrow on that column header. |
| `sortAscending` | `bool` | `true` | Direction of the sort indicator: ascending or descending. |
| `headingRowColor` | `MaterialStateProperty<Color?>?` | `null` | Background color of the heading row; supports hover/pressed states. |
| `dataRowColor` | `MaterialStateProperty<Color?>?` | `null` | Background color of data rows; supports selected state. |
| `columnSpacing` | `double?` | `56.0` | Minimum horizontal space between columns. |
| `horizontalMargin` | `double?` | `24.0` | Left and right margin between the table edge and the first/last column. |
| `headingRowHeight` | `double?` | `56.0` | Height of the heading row. |
| `dataRowMinHeight` | `double?` | `48.0` | Minimum height of data rows. |
| `showCheckboxColumn` | `bool` | `true` | Whether to show a leading checkbox column for row selection. |
| `dividerThickness` | `double?` | `1.0` | Thickness of the horizontal dividers between rows. |

## Usage Guidelines

- Wrap `DataTable` in a `SingleChildScrollView` with `scrollDirection: Axis.horizontal` to handle tables that exceed the screen width, which is common on mobile devices.
- Manage sort state externally: when a `DataColumn`'s `onSort` is called, update both `sortColumnIndex` and `sortAscending` in your state, then re-sort the `rows` list.
- Set `showCheckboxColumn: false` if row selection is not needed — this recovers the leftmost column width and reduces visual clutter.
- Use `DataRow.byIndex` with `color: MaterialStateProperty.resolveWith(...)` to apply alternating row background colors for improved readability.
- For very large datasets, use `PaginatedDataTable` (which wraps `DataTable`) to avoid rendering hundreds of rows at once, which would degrade performance.
- Ensure column header labels (inside `DataColumn`) use clear, concise titles (1–2 words) and provide `onSort` for all sortable columns so users know which columns are interactive.

## Code Example

```dart
// Simple two-column data table with sort support
DataTable(
  sortColumnIndex: 0,
  sortAscending: true,
  columns: const [
    DataColumn(label: Text('Name')),
    DataColumn(label: Text('Score'), numeric: true),
  ],
  rows: const [
    DataRow(cells: [
      DataCell(Text('Alice')),
      DataCell(Text('95')),
    ]),
    DataRow(cells: [
      DataCell(Text('Bob')),
      DataCell(Text('87')),
    ]),
  ],
)
```

## Related Widgets

- **PaginatedDataTable** — wraps `DataTable` with built-in page navigation controls; use for large datasets.
- **Table** — a lower-level layout widget with no Material styling; use when you need precise column width control without M3 table appearance.
- **ListView** — an alternative to tables for long lists of uniform items where column alignment is not critical.
- **SingleChildScrollView** — wrap `DataTable` in this to make wide tables horizontally scrollable on small screens.
