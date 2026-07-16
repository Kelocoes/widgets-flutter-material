# SimpleDialog

A Material Design dialog that presents a list of simple choices to the user without requiring confirmation via action buttons.

## What is it?

`SimpleDialog` is a modal overlay used when you want to offer a user a set of mutually exclusive options — such as selecting a font size, a color theme, or an account — and the selection itself is the action. Unlike `AlertDialog`, which has explicit confirm/cancel buttons, `SimpleDialog` items close the dialog immediately when tapped by calling `Navigator.pop(context, value)` in their `onPressed` callback. The dialog typically contains an optional title and a vertical list of `SimpleDialogOption` widgets.

Show a `SimpleDialog` using the same `showDialog` function used for `AlertDialog`. The `Future<T?>` it returns resolves to the value returned by `Navigator.pop`, allowing the caller to know which option was selected (or `null` if the dialog was dismissed).

In Material Design 3, `SimpleDialog` and `AlertDialog` share the same card container styling — rounded corners, surface color, and elevation. For richer content or more than six to eight options, prefer a `BottomSheet` (on mobile) or a dedicated selection screen rather than a long dialog list.

## Constructor Signature

```dart
SimpleDialog({
  Key? key,
  Widget? title,
  EdgeInsetsGeometry titlePadding,
  TextStyle? titleTextStyle,
  List<Widget>? children,
  EdgeInsetsGeometry contentPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  String? semanticLabel,
  EdgeInsets? insetPadding,
  Clip clipBehavior = Clip.none,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget?` | `null` | Heading widget shown at the top of the dialog, usually a `Text`. |
| `children` | `List<Widget>?` | `null` | The list of selectable options, usually `SimpleDialogOption` widgets. |
| `backgroundColor` | `Color?` | theme surfaceContainerHigh | Background color of the dialog card. |
| `elevation` | `double?` | `6.0` | Shadow depth of the dialog. |
| `shadowColor` | `Color?` | theme shadowColor | Color of the drop shadow. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | M3 tint overlay used to indicate elevation. |
| `shape` | `ShapeBorder?` | `RoundedRectangleBorder(28)` | Shape of the dialog container. |
| `semanticLabel` | `String?` | title text | Accessibility label announced by screen readers when the dialog opens. |
| `titlePadding` | `EdgeInsetsGeometry` | `EdgeInsets.fromLTRB(24,24,24,0)` | Padding around the title. |
| `contentPadding` | `EdgeInsetsGeometry` | `EdgeInsets.symmetric(v:12)` | Padding around the children list. |

## Usage Guidelines

- Use `SimpleDialog` when the user's selection is the complete action (no additional confirmation needed). If the user must confirm their choice, use `AlertDialog` with action buttons instead.
- Keep the number of options to six or fewer. Longer lists are better presented in a `BottomSheet`, a `ListView` screen, or a dropdown widget.
- Each `SimpleDialogOption` should call `Navigator.pop(context, value)` in its `onPressed` so the caller receives the chosen value and the dialog closes.
- Provide a concise `title` that makes the purpose of the choice clear (e.g., "Select theme" or "Choose account").
- Avoid mixing `SimpleDialogOption` items with complex interactive widgets (text fields, switches) — use `AlertDialog` with scrollable content for those cases.
- Add a `semanticLabel` distinct from the title when the title alone would not be descriptive enough for screen reader users.

## Code Example

```dart
// SimpleDialog for selecting a color theme
Future<String?> selectTheme(BuildContext context) {
  return showDialog<String>(
    context: context,
    builder: (context) => SimpleDialog(
      title: const Text('Select theme'),
      children: [
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'light'),
          child: const Text('Light'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'dark'),
          child: const Text('Dark'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'system'),
          child: const Text('System default'),
        ),
      ],
    ),
  );
}
```

## Related Widgets

- **AlertDialog** — use when confirmation or cancel actions are needed alongside the content.
- **showDialog** — the function that displays any dialog and returns a `Future` resolving to the dismissed value.
- **SimpleDialogOption** — the individual tappable option widget designed for use inside `SimpleDialog.children`.
- **BottomSheet** — an alternative to `SimpleDialog` on mobile screens for longer lists or richer layouts.
- **PopupMenuButton** — a lighter alternative for contextual option lists that appear inline near a button.
