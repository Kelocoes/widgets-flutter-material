# TextField

A Material Design text input field that lets users enter and edit text using a hardware or on-screen keyboard.

## What is it?

The `TextField` widget is Flutter's primary mechanism for accepting free-form text input from the user. It renders a styled input area that can display a label, hint, helper text, error text, prefix/suffix icons, and a configurable border — all managed through its `InputDecoration` parameter. Internally, `TextField` wraps an `EditableText` widget and connects to a `TextEditingController` to read and write the input value programmatically.

In Material Design 3, text fields come in two visual styles: **filled** (with a colored container and an underline) and **outlined** (with a full rectangular border). Both styles are configured through `InputDecoration` by setting `filled: true` with a `fillColor`, or by passing `OutlineInputBorder()` as the `border` property. The label text animates into a floating position when the field gains focus or contains text.

For use inside a form with built-in validation, prefer `TextFormField`, which integrates with the `Form` widget and its `GlobalKey<FormState>` for validation and save/reset cycles. `TextField` is the lower-level widget that `TextFormField` builds upon.

## Constructor Signature

```dart
TextField({
  Key? key,
  TextEditingController? controller,
  FocusNode? focusNode,
  UndoHistoryController? undoController,
  InputDecoration? decoration = const InputDecoration(),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  TextStyle? style,
  TextAlign textAlign = TextAlign.start,
  bool autofocus = false,
  bool obscureText = false,
  bool autocorrect = true,
  int? maxLines = 1,
  int? minLines,
  int? maxLength,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  bool? enabled,
  bool readOnly = false,
  List<TextInputFormatter>? inputFormatters,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `controller` | `TextEditingController?` | `null` | Controls the text being edited. Use it to read or programmatically set the field value. |
| `decoration` | `InputDecoration?` | `InputDecoration()` | Configures the visual appearance: label, hint, border, icons, error text, etc. |
| `keyboardType` | `TextInputType?` | `TextInputType.text` | Specifies which keyboard layout to show (e.g., `emailAddress`, `number`, `phone`). |
| `obscureText` | `bool` | `false` | Hides the input characters, used for password fields. |
| `maxLines` | `int?` | `1` | The maximum number of lines to display. Set to `null` for unlimited (multiline). |
| `minLines` | `int?` | `null` | The minimum number of lines to show even when the content is shorter. |
| `maxLength` | `int?` | `null` | Limits the character count and optionally shows a counter below the field. |
| `enabled` | `bool?` | `true` | When `false`, the field is displayed but not interactive. |
| `readOnly` | `bool` | `false` | When `true`, the text cannot be changed by the user but remains selectable. |
| `onChanged` | `ValueChanged<String>?` | `null` | Called every time the user modifies the text. |
| `onSubmitted` | `ValueChanged<String>?` | `null` | Called when the user presses the keyboard action button (e.g., "Done" or "Search"). |
| `inputFormatters` | `List<TextInputFormatter>?` | `null` | Processes input before it is committed — use to restrict characters or apply masks. |
| `autofocus` | `bool` | `false` | Automatically focuses the field when the screen loads. |

## Usage Guidelines

- Always provide a `labelText` or `hintText` inside `InputDecoration` so the field's purpose is immediately clear. The label floats above the input on focus; the hint disappears when typing begins.
- Use `TextFormField` inside a `Form` widget rather than a bare `TextField` when you need validation. This integrates with `FormState.validate()` for clean, centralized validation logic.
- Set `keyboardType` to match the expected input — `TextInputType.emailAddress` adds an `@` key on mobile; `TextInputType.number` shows a numeric keypad. This is purely a hint to the OS; always validate on the Dart side.
- Use `obscureText: true` for password fields and provide a toggle button (using `suffixIcon`) so users can reveal their input to check for typos.
- Limit `maxLines` thoughtfully. Single-line fields with `maxLines: 1` truncate overflow; multiline fields with `maxLines: null` grow with content. Match the field size to the expected amount of text.
- Pair `maxLength` with `maxLengthEnforcement` to control whether extra characters are silently blocked or merely flagged. Always show the character counter when a limit applies so users can self-monitor.

## Code Example

```dart
// Outlined text field with label and validation-ready controller
final TextEditingController _emailController = TextEditingController();

TextField(
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
  decoration: const InputDecoration(
    labelText: 'Email address',
    hintText: 'you@example.com',
    prefixIcon: Icon(Icons.email_outlined),
    border: OutlineInputBorder(),
  ),
  onSubmitted: (String value) {
    // Handle submission
  },
)

// Password field with visibility toggle
bool _obscure = true;

TextField(
  obscureText: _obscure,
  decoration: InputDecoration(
    labelText: 'Password',
    border: const OutlineInputBorder(),
    suffixIcon: IconButton(
      icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
      onPressed: () => setState(() => _obscure = !_obscure),
    ),
  ),
)
```

## Related Widgets

- **TextFormField** — a `TextField` that integrates with `Form` and `FormState` for validation, save, and reset operations; preferred in form screens.
- **Form** — wraps multiple `TextFormField` widgets and provides a single point to validate, reset, or save all fields simultaneously.
- **SearchBar** — a specialized search-focused input field styled according to Material Design 3 search patterns; not for general text entry.
- **Autocomplete** — wraps a `TextField` and adds a dropdown of suggestions driven by a data source, for type-ahead search inputs.
