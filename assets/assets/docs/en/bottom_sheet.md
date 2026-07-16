# BottomSheet

A Material Design surface that slides up from the bottom of the screen to present supplementary content or contextual actions.

## What is it?

`BottomSheet` is a panel that appears at the bottom of the viewport, sitting above the main content. Material Design 3 defines two variants: **standard bottom sheets** (persistent, visible alongside the main content and controlled by the user) and **modal bottom sheets** (overlay the content and require user dismissal before returning to the main UI). In Flutter, modal bottom sheets are shown using `showModalBottomSheet()`, while persistent sheets can be managed directly via `Scaffold`'s `showBottomSheet()` method.

The `BottomSheet` widget itself is the underlying container. In practice, you will rarely instantiate it directly — you use `showModalBottomSheet` or `showBottomSheet` instead, providing a `builder` callback that returns the content widget. Material Design 3 also offers `showModalBottomSheet` with `isScrollControlled: true` and `useSafeArea: true` for sheets that need to expand to full screen height.

Bottom sheets are ideal for contextual menus, share sheets, filter panels, and supplementary detail views that are closely tied to the current screen's context. They are preferred over dialogs for mobile screens when the content is richer than a single message and action.

## Constructor Signature

```dart
BottomSheet({
  Key? key,
  AnimationController? animationController,
  bool enableDrag = true,
  DraggableScrollableNotifier? scrollControlDisabledMaxHeightRatio,
  BottomSheetDragStartHandler? onDragStart,
  BottomSheetDragEndHandler? onDragEnd,
  Color? backgroundColor,
  Color? shadowColor,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  bool? showDragHandle,
  required void Function() onClosing,
  required Widget Function(BuildContext) builder,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `builder` | `Widget Function(BuildContext)` | required | Builds the content widget displayed inside the sheet. |
| `onClosing` | `void Function()` | required | Callback fired when the sheet begins to close. |
| `enableDrag` | `bool` | `true` | Allows users to drag the sheet down to dismiss it. |
| `showDragHandle` | `bool?` | `false` | Displays a small drag handle indicator at the top of the sheet. |
| `backgroundColor` | `Color?` | theme surfaceContainerLow | Background color of the sheet container. |
| `elevation` | `double?` | `1.0` | Shadow depth of the sheet surface. |
| `shape` | `ShapeBorder?` | rounded top corners | Shape of the sheet, commonly with rounded top corners. |
| `clipBehavior` | `Clip?` | `Clip.none` | How child content is clipped to the shape boundary. |
| `constraints` | `BoxConstraints?` | `null` | Size constraints applied to the sheet. |

## Usage Guidelines

- Use `showModalBottomSheet` for content that requires user attention before continuing; use `showBottomSheet` (persistent) for panels that coexist with the main content.
- Set `showDragHandle: true` when `enableDrag: true` to give users a visible affordance that the sheet can be swiped away; this is the M3 recommended pattern.
- For sheets with scrollable content, set `isScrollControlled: true` in `showModalBottomSheet` and wrap the content in a `DraggableScrollableSheet` so the sheet height adjusts with the content.
- Call `useSafeArea: true` in `showModalBottomSheet` to automatically pad the content away from system intrusions like the home indicator on iOS.
- Avoid placing more than 5–6 actions in a bottom sheet without grouping; very long sheets should be split into sections or navigated to a full screen.
- The sheet does not automatically close on selection; call `Navigator.pop(context)` or `Navigator.pop(context, result)` inside action callbacks to close it and optionally return a value.

## Code Example

```dart
// Modal bottom sheet triggered by a button
ElevatedButton(
  onPressed: () {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Share'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Delete'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  },
  child: const Text('Show options'),
)
```

## Related Widgets

- **AlertDialog** — use for brief confirmations or decisions; prefer `BottomSheet` on mobile for richer layouts.
- **DraggableScrollableSheet** — enables variable-height sheets that resize as the user drags, for scrollable content.
- **SimpleDialog** — a dialog with a list of simple choices; useful when a bottom sheet would feel too heavy.
- **NavigationDrawer** — for navigation-focused side panels; `BottomSheet` is for contextual actions related to screen content.
