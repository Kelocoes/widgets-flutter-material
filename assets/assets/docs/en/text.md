# Text

A fundamental display widget that renders a string of text with a consistent style, following Material Design 3 typography guidelines.

## What is it?

The `Text` widget is the primary way to display readable text in a Flutter application. It renders a string using a single `TextStyle`, which can be defined explicitly or inherited from an ancestor `DefaultTextStyle`. The widget automatically handles line wrapping, overflow, and alignment based on the layout constraints provided by its parent.

In Material Design 3, typography plays a central role in communicating hierarchy and meaning. Flutter's `Text` widget works hand-in-hand with `ThemeData.textTheme`, which provides pre-defined text styles such as `displayLarge`, `headlineMedium`, `bodyLarge`, and `labelSmall`. Using theme-based styles ensures visual consistency across the app and respects the user's accessibility settings (e.g., system font scaling).

When you need text that spans multiple styles within a single paragraph, use `Text.rich` or the `RichText` widget instead. For text that users can copy, prefer `SelectableText`.

## Constructor Signature

```dart
Text(
  String data, {
  Key? key,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign? textAlign,
  TextDirection? textDirection,
  Locale? locale,
  bool? softWrap,
  TextOverflow? overflow,
  double? textScaleFactor,
  int? maxLines,
  String? semanticsLabel,
  TextWidthBasis? textWidthBasis,
  TextHeightBehavior? textHeightBehavior,
  Color? selectionColor,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `data` | `String` | required | The text string to display. |
| `style` | `TextStyle?` | `null` | Font size, color, weight, decoration, etc. Inherits from `DefaultTextStyle` if null. |
| `textAlign` | `TextAlign?` | `null` | Horizontal alignment: `left`, `right`, `center`, `justify`, `start`, `end`. |
| `overflow` | `TextOverflow?` | `null` | How overflowing text is handled: `clip`, `ellipsis`, `fade`, `visible`. |
| `maxLines` | `int?` | `null` | Maximum number of lines before overflow handling kicks in. |
| `softWrap` | `bool?` | `true` | Whether text wraps at soft line breaks. Set to `false` for single-line text. |
| `textScaleFactor` | `double?` | system value | Multiplier for the font size, scaling relative to the current system font size. |
| `semanticsLabel` | `String?` | `null` | Alternative text announced by screen readers instead of `data`. |
| `strutStyle` | `StrutStyle?` | `null` | Sets minimum line height to prevent text from appearing too cramped. |
| `textDirection` | `TextDirection?` | `null` | Reading direction: `ltr` or `rtl`. Usually inferred from `Locale`. |

## Usage Guidelines

- Prefer using `Theme.of(context).textTheme` styles (e.g., `bodyMedium`, `titleLarge`) over hardcoded font sizes to ensure consistency and respect user accessibility settings.
- Set `overflow: TextOverflow.ellipsis` with `maxLines: 1` for single-line labels in list items or cards where space is constrained.
- Always provide a `semanticsLabel` when the displayed text is an abbreviation, icon representation, or otherwise not self-explanatory to screen reader users.
- Avoid deeply nesting `Text` widgets for multi-style text — use `Text.rich` with `TextSpan` children to keep the widget tree flat and readable.
- Do not hardcode colors in `TextStyle`; instead use colors from `Theme.of(context).colorScheme` to ensure proper contrast in both light and dark themes.
- When displaying user-generated content that may be long, always specify `maxLines` and `overflow` to prevent layout overflow errors.

## Code Example

```dart
// Display a headline using the app's Material 3 theme style
Text(
  'Welcome to Flutter',
  style: Theme.of(context).textTheme.headlineMedium,
  textAlign: TextAlign.center,
  overflow: TextOverflow.ellipsis,
  maxLines: 2,
)
```

## Related Widgets

- **RichText** — renders text with multiple inline styles using a tree of `TextSpan` objects; use when a single paragraph needs mixed formatting.
- **SelectableText** — like `Text` but allows users to select and copy the content; ideal for displaying user data, addresses, or codes.
- **DefaultTextStyle** — ancestor widget that provides a default `TextStyle` inherited by all `Text` widgets in its subtree.
- **TextField** — an editable text input; use when the user needs to enter text rather than just read it.
