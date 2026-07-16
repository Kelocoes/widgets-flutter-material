# AlertDialog

A Material Design dialog that interrupts the user with important information requiring acknowledgment or a decision.

## What is it?

`AlertDialog` is a modal overlay widget used to present critical information, confirm destructive actions, or prompt users for a simple decision. It floats above all other content, blocking interaction with the rest of the app until the user responds. An alert dialog typically contains a title, a body message, an optional icon, and a row of action buttons (usually `TextButton` widgets).

Display an `AlertDialog` using `showDialog(context: context, builder: (_) => const AlertDialog(...))`. The `showDialog` function returns a `Future<T?>` that resolves to the value returned by `Navigator.pop` when the dialog is closed, making it straightforward to capture the user's choice.

Material Design 3 introduced two dialog variants: **basic dialogs** (text-only, with action buttons) and **full-screen dialogs** (for complex tasks). `AlertDialog` covers the basic dialog case. The M3 spec also added an `icon` slot above the title for dialogs that benefit from a visual cue (e.g., a warning icon for a delete confirmation). For a simple list of options without action buttons, prefer `SimpleDialog` instead.

## Constructor Signature

```dart
AlertDialog({
  Key? key,
  Widget? icon,
  EdgeInsetsGeometry? iconPadding,
  Color? iconColor,
  Widget? title,
  EdgeInsetsGeometry? titlePadding,
  TextStyle? titleTextStyle,
  Widget? content,
  EdgeInsetsGeometry? contentPadding,
  TextStyle? contentTextStyle,
  List<Widget>? actions,
  EdgeInsetsGeometry? actionsPadding,
  MainAxisAlignment? actionsAlignment,
  OverflowBarAlignment? actionsOverflowAlignment,
  double? actionsOverflowButtonSpacing,
  EdgeInsetsGeometry? buttonPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  String? semanticLabel,
  EdgeInsets insetPadding,
  Clip clipBehavior = Clip.none,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
  bool scrollable = false,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget?` | `null` | Heading widget displayed at the top of the dialog. |
| `content` | `Widget?` | `null` | Main body widget, typically a `Text` or `Column`. |
| `actions` | `List<Widget>?` | `null` | Buttons displayed at the bottom (usually `TextButton` items). |
| `icon` | `Widget?` | `null` | Optional icon shown above the title (M3 feature). |
| `iconColor` | `Color?` | theme secondary | Color applied to the icon widget. |
| `scrollable` | `bool` | `false` | Wraps title and content in a scroll view for long content. |
| `backgroundColor` | `Color?` | theme surfaceContainerHigh | Background color of the dialog card. |
| `elevation` | `double?` | `6.0` | Shadow depth of the dialog card. |
| `shape` | `ShapeBorder?` | `RoundedRectangleBorder(28)` | Shape of the dialog container. |
| `semanticLabel` | `String?` | title text | Accessibility label for screen readers. |
| `insetPadding` | `EdgeInsets` | `EdgeInsets.symmetric(h:40, v:24)` | Minimum space between dialog and screen edges. |
| `actionsAlignment` | `MainAxisAlignment?` | `end` | Alignment of action buttons in their row. |

## Usage Guidelines

- Use `AlertDialog` only for situations that genuinely require the user's immediate attention; overusing dialogs trains users to dismiss them without reading.
- Provide a clear, actionable `title` and keep the `content` text concise. If the message requires several paragraphs, consider navigating to a dedicated screen instead.
- Order action buttons from left to right with the least destructive action (e.g., "Cancel") on the left and the confirming action (e.g., "Delete") on the right. Style the confirming action as a `FilledButton` or `TextButton` with a warning color for destructive actions.
- Add `icon` for dialogs involving warnings, errors, or confirmations — the visual cue speeds up comprehension.
- Set `scrollable: true` when the `content` might be long (e.g., terms of service) to prevent dialog overflow on small screens.
- Always handle the `Future` returned by `showDialog` to react to whether the user confirmed or cancelled.

## Code Example

```dart
// Delete confirmation dialog with icon and two actions
Future<bool?> showDeleteConfirmation(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded),
      title: const Text('Delete item?'),
      content: const Text('This action cannot be undone.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
}
```

## Related Widgets

- **SimpleDialog** — use when presenting a list of options without free-form action buttons; simpler than `AlertDialog`.
- **showDialog** — the function used to display any dialog widget; returns the value passed to `Navigator.pop`.
- **BottomSheet** — an alternative to dialogs for mobile screens when extra context or a richer layout is needed.
- **SnackBar** — for non-blocking, ephemeral feedback that does not require user input.
