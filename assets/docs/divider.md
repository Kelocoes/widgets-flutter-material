# Divider

A thin horizontal line used to create visual separation between sections of content, in alignment with Material Design 3 divider guidelines.

## What is it?

`Divider` renders a single horizontal rule — a thin line — that helps organize content by separating sections, list groups, or related items. It occupies a fixed vertical space (`height`) within which the actual line is drawn at a configured `thickness`, centered vertically. The space above and below the line is empty, providing breathing room between content blocks.

Material Design 3 uses dividers sparingly: they appear in lists between items of different categories, in navigation drawers to separate navigation groups, and in cards to divide content sections. M3 recommends using white space and typography as the primary means of grouping content, reserving dividers for cases where a clear visual boundary is truly necessary.

Flutter provides two variants: `Divider` for horizontal separation and `VerticalDivider` for vertical separation (e.g., between sidebar and content areas). Both inherit default styling from `DividerTheme` in the app's `ThemeData`.

## Constructor Signature

```dart
Divider({
  Key? key,
  double? height,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `height` | `double?` | `16.0` | Total vertical space occupied by the divider widget (not just the line). |
| `thickness` | `double?` | `0.0` (hairline) | Thickness of the visible line in logical pixels. `0.0` renders as a one-pixel hairline. |
| `indent` | `double?` | `0.0` | Leading (left) empty space before the line begins. |
| `endIndent` | `double?` | `0.0` | Trailing (right) empty space after the line ends. |
| `color` | `Color?` | `DividerTheme.color` | Color of the line; falls back to `ThemeData.dividerColor` or `colorScheme.outlineVariant`. |

## Usage Guidelines

- Use `indent` and `endIndent` to align the divider line with the text content in a list — for example, set `indent: 72` to skip the icon area and start the line at the title column.
- Prefer using `DividerTheme` to set divider color and thickness globally, rather than specifying them on every individual `Divider`.
- Use `thickness: 1` for visible dividers in cards or dialogs; rely on the default hairline thickness for subtle list separations.
- Do not overuse dividers — M3 guidance favors padding and typographic hierarchy to group content. Use dividers only when content boundaries are genuinely ambiguous.
- For a vertical divider between widgets in a `Row`, use `VerticalDivider` instead, which has analogous `width`, `thickness`, `indent`, and `endIndent` properties.
- In a `ListView`, use `Divider` as a list separator by adding it between items, or use `ListView.separated` with a `separatorBuilder` that returns a `Divider`.

## Code Example

```dart
// Indented divider aligned with text in a list (skipping the leading icon area)
Column(
  children: const [
    ListTile(
      leading: Icon(Icons.inbox),
      title: Text('Inbox'),
    ),
    Divider(
      height: 1,
      thickness: 1,
      indent: 72,
      endIndent: 0,
    ),
    ListTile(
      leading: Icon(Icons.send),
      title: Text('Sent'),
    ),
  ],
)
```

## Related Widgets

- **VerticalDivider** — the vertical counterpart to `Divider`; use inside `Row` to separate horizontal sections.
- **ListView.separated** — builds a `ListView` with an automatic separator builder between items; more efficient than manually inserting `Divider` widgets.
- **PopupMenuDivider** — a divider specifically designed for inside `PopupMenuButton` menus, where standard `Divider` may not render correctly.
