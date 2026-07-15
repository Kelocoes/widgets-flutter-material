# SelectableText

A read-only text widget that enables users to select and copy its content, providing clipboard functionality for displayed information.

## What is it?

`SelectableText` looks identical to the `Text` widget, but it adds the ability for users to interact with the text — selecting a range of characters by long-pressing and dragging, double-tapping a word, or using keyboard shortcuts (on desktop and web). Once selected, the content can be copied to the clipboard via the system context menu.

This widget is the correct choice when you are displaying information that users may need to copy, such as email addresses, phone numbers, URLs, API keys, confirmation codes, or error messages. Using a plain `Text` widget for such content forces users to manually re-type information that could simply be copied.

`SelectableText` is backed by a `EditableText` internally, which means it supports a blinking cursor, customizable selection handles, and a selection toolbar. However, unlike `TextField`, it does not accept user input — the content is always set programmatically through the `data` string parameter.

## Constructor Signature

```dart
SelectableText(
  String data, {
  Key? key,
  FocusNode? focusNode,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign? textAlign,
  TextDirection? textDirection,
  double? textScaleFactor,
  bool showCursor = false,
  bool autofocus = false,
  int? minLines,
  int? maxLines,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius? cursorRadius,
  Color? cursorColor,
  BoxHeightStyle selectionHeightStyle = BoxHeightStyle.tight,
  BoxWidthStyle selectionWidthStyle = BoxWidthStyle.tight,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool enableInteractiveSelection = true,
  TextSelectionControls? selectionControls,
  GestureTapCallback? onTap,
  ScrollPhysics? scrollPhysics,
  String? semanticsLabel,
  TextHeightBehavior? textHeightBehavior,
  TextWidthBasis? textWidthBasis,
  SelectionChangedCallback? onSelectionChanged,
  EditableTextContextMenuBuilder? contextMenuBuilder,
  TextMagnifierConfiguration? magnifierConfiguration,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `data` | `String` | required | The text content to display and make selectable. |
| `style` | `TextStyle?` | `null` | Font size, color, weight, etc. Inherits from `DefaultTextStyle` if null. |
| `textAlign` | `TextAlign?` | `null` | Horizontal alignment of the text. |
| `maxLines` | `int?` | `null` | Maximum lines before truncation. |
| `showCursor` | `bool` | `false` | Whether to show a blinking caret indicating cursor position. |
| `cursorColor` | `Color?` | `null` | Color of the selection cursor caret. |
| `cursorWidth` | `double` | `2.0` | Width of the cursor in logical pixels. |
| `enableInteractiveSelection` | `bool` | `true` | If `false`, disables selection and copy; renders as non-interactive text. |
| `onTap` | `GestureTapCallback?` | `null` | Callback triggered when the user taps anywhere in the text. |
| `onSelectionChanged` | `SelectionChangedCallback?` | `null` | Callback called whenever the user changes the selected range. |
| `selectionControls` | `TextSelectionControls?` | platform default | Custom handles and toolbar for the selection UI. |

## Usage Guidelines

- Use `SelectableText` for any text content the user is likely to copy — confirmation codes, tracking numbers, error details, API responses, contact information.
- Do not use `SelectableText` for decorative or navigational text (headings, button labels, navigation items) — it adds unnecessary selection overhead and may confuse users.
- In a form-like display of key-value pairs (e.g., profile details), make the value cells selectable while keeping the labels as plain `Text` widgets.
- For rich styled selectable text, use `SelectableText.rich` which accepts a `TextSpan` tree — the same pattern as `Text.rich`.
- On mobile, selection is triggered by long press; on desktop/web, click-drag. Ensure your layout leaves enough space for selection handles not to be cut off by overflow.
- Combine with `semanticsLabel` when the text content is not self-explanatory to screen reader users.

## Code Example

```dart
// Display a verification code the user can copy
SelectableText(
  'XK-7829-ALPHA',
  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
    fontFamily: 'monospace',
    letterSpacing: 2,
  ),
  showCursor: true,
  cursorColor: Theme.of(context).colorScheme.primary,
  textAlign: TextAlign.center,
)
```

## Related Widgets

- **Text** — the non-selectable counterpart; use for decorative or structural text where selection is not needed.
- **TextField** — an editable text input field; use when the user needs to enter or modify text rather than just copy it.
- **RichText** / **Text.rich** — supports multiple inline styles; use `SelectableText.rich` for the selectable multi-styled equivalent.
- **CopyableText** (custom) — if you only need a tap-to-copy interaction without drag selection, a custom widget with `Clipboard.setData` on tap may be simpler.
