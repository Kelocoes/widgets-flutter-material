# SnackBar

A Material Design brief notification bar that appears at the bottom of the screen to provide lightweight feedback about an operation.

## What is it?

`SnackBar` is a transient message widget displayed at the bottom of a `Scaffold`. It communicates the result of an action — such as saving a file, sending a message, or deleting an item — without interrupting the user's flow. A snack bar disappears automatically after a short duration and can optionally include a single action button (e.g., "Undo") and a close icon.

Snack bars are not shown directly in the widget tree; they are dispatched through `ScaffoldMessenger.of(context).showSnackBar(snackBar)`. The `ScaffoldMessenger` manages a queue, so multiple snack bars are shown one after another rather than stacking. This decouples the notification from any specific screen's widget tree, making it safe to show snack bars even after navigation.

In Material Design 3, snack bars come in two behaviors: `SnackBarBehavior.fixed` (anchored to the bottom of the screen, below the `BottomNavigationBar`) and `SnackBarBehavior.floating` (elevated above the bottom edge with rounded corners). The floating style is the M3 recommended default for modern apps.

## Constructor Signature

```dart
SnackBar({
  Key? key,
  required Widget content,
  Color? backgroundColor,
  double? elevation,
  EdgeInsetsGeometry? margin,
  EdgeInsetsGeometry? padding,
  double? width,
  ShapeBorder? shape,
  HitTestBehavior? hitTestBehavior,
  SnackBarBehavior? behavior,
  SnackBarAction? action,
  double? actionOverflowThreshold,
  bool? showCloseIcon,
  Color? closeIconColor,
  Duration duration = const Duration(milliseconds: 4000),
  Animation<double>? animation,
  void Function()? onVisible,
  DismissDirection dismissDirection = DismissDirection.down,
  Clip clipBehavior = Clip.hardEdge,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `content` | `Widget` | required | The primary content widget, usually a `Text`. |
| `action` | `SnackBarAction?` | `null` | An optional action button (e.g., "Undo") shown beside the content. |
| `duration` | `Duration` | `4000ms` | How long the snack bar remains visible before auto-dismissing. |
| `behavior` | `SnackBarBehavior?` | theme default | `fixed` (anchored) or `floating` (elevated, rounded). |
| `backgroundColor` | `Color?` | theme inverseSurface | Background color of the snack bar container. |
| `elevation` | `double?` | `6.0` | Shadow depth of the floating snack bar card. |
| `showCloseIcon` | `bool?` | `false` | Whether to render an X button on the trailing edge. |
| `closeIconColor` | `Color?` | theme onInverseSurface | Color of the close icon. |
| `width` | `double?` | `null` | Fixed width for the floating snack bar. |
| `shape` | `ShapeBorder?` | rounded rectangle | Shape of the snack bar container. |
| `dismissDirection` | `DismissDirection` | `down` | Direction in which the user can swipe to dismiss the bar. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Outer margin for `floating` behavior; not used for `fixed`. |

## Usage Guidelines

- Always show snack bars through `ScaffoldMessenger.of(context).showSnackBar(...)`, not by placing `SnackBar` directly in the widget tree. Call `hideCurrentSnackBar()` first if you need to replace a currently visible one immediately.
- Use the `action` property for a single reversible operation (e.g., "Undo delete"). Do not add two actions; if you need more than one response from the user, show an `AlertDialog` instead.
- Set `behavior: SnackBarBehavior.floating` and provide a `margin` so the snack bar does not overlap `NavigationBar` or `BottomAppBar` content.
- Keep the `content` text brief (one sentence). Long descriptions belong in a dialog or a dedicated status screen.
- Avoid showing snack bars for errors that require user action — use `AlertDialog` for those cases.
- Respect the `duration`: 4 seconds is appropriate for most messages; increase to 10 seconds for complex messages with an action button.

## Code Example

```dart
// Floating snack bar with an undo action triggered by a button
ElevatedButton(
  onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item deleted'),
        behavior: SnackBarBehavior.floating,
        showCloseIcon: true,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Restore the deleted item
          },
        ),
      ),
    );
  },
  child: const Text('Delete item'),
)
```

## Related Widgets

- **AlertDialog** — use when user acknowledgment or a decision is required, not just passive feedback.
- **ScaffoldMessenger** — the coordinator widget that manages the snack bar queue across the app.
- **SnackBarAction** — the single action button that can be embedded inside a snack bar.
- **MaterialBanner** — an alternative for persistent, prominent messages that stay visible until dismissed.
