# SegmentedButton

A Material Design 3 control that groups two to five options into a single connected button row for mutually exclusive or multi-select choices.

## What is it?

The `SegmentedButton<T>` widget displays a set of selectable segments joined together in a single visual unit. It is the Material Design 3 successor to the deprecated `ToggleButtons` widget and is built specifically to let users choose between a small number of related options — for example, switching between Day/Week/Month views, selecting a size (S/M/L/XL), or filtering a list by category.

Each segment is described by a `ButtonSegment<T>` that carries a value of generic type `T`, an optional label widget, and an optional icon. The currently selected values are tracked in a `Set<T>` held by the parent widget. By default, exactly one segment must be selected at all times (single-select mode). Setting `multiSelectionEnabled: true` allows more than one segment to be active simultaneously, and `emptySelectionAllowed: true` permits zero selected segments.

In Material Design 3, the selected segment is visually distinguished by a filled container drawn with the `secondaryContainer` color role, and an optional check icon (shown when `showSelectedIcon` is `true`). All segments share equal width by default, and the entire control has a stadium-shaped (pill) outline formed by the `OutlinedBorder` from `SegmentedButtonTheme`.

## Constructor Signature

```dart
SegmentedButton<T>({
  Key? key,
  required List<ButtonSegment<T>> segments,
  required Set<T> selected,
  void Function(Set<T>)? onSelectionChanged,
  bool multiSelectionEnabled = false,
  bool emptySelectionAllowed = false,
  bool showSelectedIcon = true,
  Widget? selectedIcon,
  ButtonStyle? style,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `segments` | `List<ButtonSegment<T>>` | required | The list of segments to display. Each has a `value`, optional `label`, and optional `icon`. |
| `selected` | `Set<T>` | required | The set of currently selected segment values. |
| `onSelectionChanged` | `void Function(Set<T>)?` | required | Called with the updated selection set when the user taps a segment. Set to `null` to disable. |
| `multiSelectionEnabled` | `bool` | `false` | When `true`, multiple segments can be active at the same time. |
| `emptySelectionAllowed` | `bool` | `false` | When `true`, the user can deselect all segments. |
| `showSelectedIcon` | `bool` | `true` | Whether to display a check mark icon next to the label of selected segments. |
| `selectedIcon` | `Widget?` | check icon | The icon shown for selected segments when `showSelectedIcon` is `true`. |
| `style` | `ButtonStyle?` | `null` | Overrides the visual style of all segments (colors, shape, text style, etc.). |

## Usage Guidelines

- Limit segments to two to five options. More than five segments become crowded and hard to tap accurately; use a `DropdownButton` or navigation for larger option sets.
- Each segment must contain at least one of `label` or `icon` — a segment with neither is invisible. Prefer including both for maximum clarity.
- In single-select mode, never allow all segments to become deselected unless you explicitly set `emptySelectionAllowed: true`. An empty selection leaves the UI in an ambiguous state.
- Use `SegmentedButton` for view-type switching (e.g., list vs. grid, calendar views) and `Checkbox` or `FilterChip` for multi-select filtering lists, as the chip pattern scales better to many options.
- Keep segment labels short — one to two words or a single icon — so the entire control stays compact and legible at standard text sizes.
- Ensure the combined control width provides at least 48 dp of height per segment for comfortable touch targets on mobile.

## Code Example

```dart
// Single-select view switcher
enum CalendarView { day, week, month }

Set<CalendarView> _selected = {CalendarView.week};

SegmentedButton<CalendarView>(
  segments: const [
    ButtonSegment(
      value: CalendarView.day,
      label: Text('Day'),
      icon: Icon(Icons.calendar_view_day),
    ),
    ButtonSegment(
      value: CalendarView.week,
      label: Text('Week'),
      icon: Icon(Icons.calendar_view_week),
    ),
    ButtonSegment(
      value: CalendarView.month,
      label: Text('Month'),
      icon: Icon(Icons.calendar_view_month),
    ),
  ],
  selected: _selected,
  onSelectionChanged: (Set<CalendarView> newSelection) {
    setState(() => _selected = newSelection);
  },
)
```

## Related Widgets

- **Radio** — use for mutually exclusive single-choice lists where all options need to be visible and there are more than five choices.
- **DropdownButton** — use when the option list is long or the options change dynamically; saves horizontal space.
- **FilterChip** — use for multi-select filtering with many options; chips can wrap onto multiple lines, unlike `SegmentedButton`.
- **TabBar** — use for switching between content views in a tab-based layout rather than in-page option toggling.
