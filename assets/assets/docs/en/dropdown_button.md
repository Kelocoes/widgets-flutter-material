# DropdownButton

A Material Design button that reveals a scrollable menu of items when tapped, allowing the user to select one option from a list.

## What is it?

The `DropdownButton<T>` widget displays the currently selected item as a labeled button. When tapped, it opens a floating overlay menu listing all available `DropdownMenuItem<T>` widgets for the user to choose from. The selected value is passed back through the `onChanged` callback, and the parent widget is responsible for updating its state.

Dropdown menus are appropriate when there are five or more options, or when displaying all options simultaneously (as radio buttons would) would consume too much vertical space. For fewer than five options, prefer `SegmentedButton` or `Radio` buttons which keep all choices visible without requiring an extra tap to expand.

In Material Design 3, the preferred replacement for `DropdownButton` is `DropdownMenu<T>`, which offers a text-field-based trigger with built-in filtering and closer alignment to the M3 spec. The classic `DropdownButton` remains supported for backward compatibility but does not fully adopt M3 styling by default. Consider `DropdownMenu` for new M3-themed applications.

## Constructor Signature

```dart
DropdownButton<T>({
  Key? key,
  required List<DropdownMenuItem<T>>? items,
  DropdownButtonBuilder? selectedItemBuilder,
  T? value,
  Widget? hint,
  Widget? disabledHint,
  required ValueChanged<T?>? onChanged,
  VoidCallback? onTap,
  int elevation = 8,
  TextStyle? style,
  Widget? underline,
  Widget? icon,
  Color? iconDisabledColor,
  Color? iconEnabledColor,
  double iconSize = 24.0,
  bool isDense = false,
  bool isExpanded = false,
  double? itemHeight = kMinInteractiveDimension,
  Color? focusColor,
  FocusNode? focusNode,
  bool autofocus = false,
  Color? dropdownColor,
  double? menuMaxHeight,
  bool? enableFeedback,
  AlignmentGeometry alignment = AlignmentDirectional.centerStart,
  BorderRadius? borderRadius,
  EdgeInsetsGeometry? padding,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `List<DropdownMenuItem<T>>?` | required | The list of selectable items, each wrapping a value and a child widget. |
| `value` | `T?` | `null` | The currently selected value. Must match one of the `items` values, or be `null` for no selection. |
| `onChanged` | `ValueChanged<T?>?` | required | Called when the user selects an item. Set to `null` to disable the dropdown. |
| `hint` | `Widget?` | `null` | Displayed when `value` is `null` (no selection). Typically a `Text` prompt. |
| `disabledHint` | `Widget?` | `null` | Shown instead of `hint` when `onChanged` is `null` (disabled state). |
| `isExpanded` | `bool` | `false` | When `true`, the button stretches to fill its parent's width. |
| `isDense` | `bool` | `false` | When `true`, reduces the button's height for compact layouts. |
| `elevation` | `int` | `8` | The z-coordinate elevation of the open menu overlay. |
| `dropdownColor` | `Color?` | theme surface | Background color of the open dropdown menu. |
| `icon` | `Widget?` | default arrow | The trailing icon widget. Replaces the default chevron-down icon. |
| `iconSize` | `double` | `24.0` | Size of the trailing icon. |
| `borderRadius` | `BorderRadius?` | `null` | Rounds the corners of the open dropdown menu panel. |
| `menuMaxHeight` | `double?` | `null` | Maximum height of the dropdown menu before it becomes scrollable. |

## Usage Guidelines

- Provide a `hint` widget whenever `value` can be `null` (i.e., no initial selection). Without a hint, the button appears empty, which is confusing to users.
- Set `isExpanded: true` when the dropdown is placed inside a `Row` or `Column` to prevent it from collapsing to the minimum width and truncating the selected label.
- Keep the list of items concise and sorted in a predictable order (alphabetical or by frequency). For very long dynamic lists, consider an `Autocomplete` or `SearchBar` with filter logic instead.
- For M3-aligned apps, evaluate `DropdownMenu<T>` as a modern alternative — it renders as a `TextField`-style trigger with built-in search filtering and updated M3 tokens.
- Always include a descriptive label outside the dropdown (e.g., using a `Text` widget above it or an `InputDecorator` wrapper) so users understand what they are selecting before opening the menu.
- Ensure each `DropdownMenuItem` has enough padding to meet the 48 dp minimum tap target height. The default `itemHeight` of `kMinInteractiveDimension` (48 dp) satisfies this.

## Code Example

```dart
// Country selector dropdown
String? _selectedCountry;

DropdownButton<String>(
  value: _selectedCountry,
  hint: const Text('Select a country'),
  isExpanded: true,
  items: ['Colombia', 'Mexico', 'Argentina', 'Spain']
      .map((country) => DropdownMenuItem<String>(
            value: country,
            child: Text(country),
          ))
      .toList(),
  onChanged: (String? newValue) {
    setState(() => _selectedCountry = newValue);
  },
)
```

## Related Widgets

- **DropdownMenu** — the Material Design 3 replacement for `DropdownButton`, with text-field trigger styling and built-in search filtering; prefer for new projects.
- **SegmentedButton** — use for two to five mutually exclusive options that benefit from being all visible at once.
- **Radio** — use when the full set of options should always be visible and there are fewer than approximately seven choices.
- **PopupMenuButton** — displays a popup menu of actions (not values) anchored to a widget, commonly used in app bars.
