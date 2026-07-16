# PopupMenuButton

A Material Design overflow menu button that displays a list of options when tapped, commonly used in an `AppBar`'s actions list.

## What is it?

`PopupMenuButton<T>` renders an `IconButton` (defaulting to the three-dot vertical ellipsis icon) that, when tapped, opens a floating popup menu containing a list of `PopupMenuItem<T>` entries. When the user selects an item, the `onSelected` callback is called with the item's value; if the user dismisses the menu without selecting, `onCanceled` is called.

The widget is generic: `T` is the type of the value each menu item carries (e.g., `String`, `enum`, `int`). Each `PopupMenuItem<T>` holds a child widget (usually `Text`) and a `value` that is passed back through `onSelected`. You can also use `PopupMenuDivider` to add separator lines and `CheckedPopupMenuItem` for toggleable items.

In Material Design 3, popup menus are used for contextual, secondary, or overflow actions that do not justify a dedicated button in the UI. They are not intended for primary navigation; use `NavigationBar` or `NavigationDrawer` for that purpose.

## Constructor Signature

```dart
PopupMenuButton<T>({
  Key? key,
  required List<PopupMenuEntry<T>> Function(BuildContext) itemBuilder,
  T? initialValue,
  void Function(T)? onSelected,
  void Function()? onCanceled,
  void Function(bool)? onOpened,
  String? tooltip,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  EdgeInsetsGeometry padding = const EdgeInsets.all(8.0),
  Widget? child,
  double? splashRadius,
  Widget? icon,
  double? iconSize,
  PopupMenuPosition? position,
  Offset offset = Offset.zero,
  bool enabled = true,
  ShapeBorder? shape,
  Color? color,
  bool? enableFeedback,
  BoxConstraints? constraints,
  Clip clipBehavior = Clip.none,
  MenuStyle? style,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `itemBuilder` | `List<PopupMenuEntry<T>> Function(BuildContext)` | required | Function that returns the list of menu entries to display. |
| `onSelected` | `void Function(T)?` | `null` | Called with the selected item's value when the user picks an option. |
| `onCanceled` | `void Function()?` | `null` | Called when the menu is dismissed without a selection. |
| `icon` | `Widget?` | three-dot icon | The icon widget displayed as the button trigger. |
| `tooltip` | `String?` | `'Show menu'` | Accessibility tooltip shown on long press. |
| `position` | `PopupMenuPosition?` | `over` | Whether the menu appears over or under the button. |
| `offset` | `Offset` | `Offset.zero` | Additional translation applied to the menu's position. |
| `enabled` | `bool` | `true` | Whether the button is interactive. |
| `elevation` | `double?` | `8.0` | Shadow depth of the floating menu card. |
| `color` | `Color?` | theme surface | Background color of the menu card. |
| `shape` | `ShapeBorder?` | rounded rectangle | Shape of the menu card; M3 uses a `RoundedRectangleBorder`. |
| `constraints` | `BoxConstraints?` | `null` | Size constraints applied to the menu card. |

## Usage Guidelines

- Place `PopupMenuButton` in the `actions` list of an `AppBar` when you have three or more secondary actions that would overcrowd the toolbar.
- Use an `enum` as the type parameter `T` to keep your `onSelected` switch statement clean and exhaustive.
- Use `PopupMenuDivider` to visually separate groups of related actions inside the menu.
- Provide a meaningful `tooltip` string so screen readers can announce the button purpose; the default `'Show menu'` is generic and should be overridden with context (e.g., `'More options'`).
- Avoid placing primary or frequently used actions inside a popup menu — these should be visible as `IconButton` items directly in the toolbar or elsewhere in the UI.
- Keep the menu item count reasonable (3–8 items). Very long popup menus are hard to scan; consider grouping items in a `SimpleDialog` or a `BottomSheet` instead.

## Code Example

```dart
// PopupMenuButton with an enum type parameter in an AppBar
enum MenuAction { share, download, report }

AppBar(
  title: const Text('Article'),
  actions: [
    PopupMenuButton<MenuAction>(
      tooltip: 'More options',
      onSelected: (action) {
        switch (action) {
          case MenuAction.share:
            // handle share
            break;
          case MenuAction.download:
            // handle download
            break;
          case MenuAction.report:
            // handle report
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: MenuAction.share, child: Text('Share')),
        const PopupMenuItem(value: MenuAction.download, child: Text('Download')),
        const PopupMenuDivider(),
        const PopupMenuItem(value: MenuAction.report, child: Text('Report')),
      ],
    ),
  ],
)
```

## Related Widgets

- **DropdownButton** — a select-style dropdown; use when the user is choosing a value to apply, not triggering an action.
- **MenuAnchor** — the newer M3 menu API that supports cascading submenus and more layout control.
- **SimpleDialog** — an alternative for offering a small set of choices in a dialog instead of a floating menu.
- **BottomSheet** — use for contextual action sheets on mobile when the list of options is long or needs richer layout.