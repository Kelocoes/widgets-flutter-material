# Radio

A Material Design radio button for selecting a single option from a mutually exclusive set.

## What is it?

The `Radio<T>` widget is a circular selection control where tapping one option in a group automatically deselects all others — only one value can be active at a time. This makes radio buttons the correct choice for any scenario where the user must commit to exactly one option: for example, selecting a payment method, choosing a shipping speed, or picking a gender/title in a form.

Unlike `Checkbox` (which each operates independently), all `Radio` widgets in a group share the same `groupValue`. When the user taps a radio button, `onChanged` is called with that button's `value`, and the parent widget updates `groupValue` in `setState` to reflect the new selection. Every radio button in the group re-renders based on whether its `value == groupValue`.

In Material Design 3, the radio button uses the `primary` color role when selected and the `onSurface` role when unselected. Like other selection controls, the interactive ripple around the button meets the 48 dp minimum tap target by default. For a layout that includes a descriptive label, prefer `RadioListTile<T>`, which bundles the radio button with a full-width tappable list tile.

## Constructor Signature

```dart
Radio<T>({
  Key? key,
  required T value,
  required T? groupValue,
  required ValueChanged<T?>? onChanged,
  MouseCursor? mouseCursor,
  bool toggleable = false,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `value` | `T` | required | The value this radio button represents. |
| `groupValue` | `T?` | required | The currently selected value for the group. The radio is selected when `value == groupValue`. |
| `onChanged` | `ValueChanged<T?>?` | required | Called with `value` when this radio button is tapped. Set to `null` to disable. |
| `toggleable` | `bool` | `false` | When `true`, tapping an already-selected radio deselects it (sets `groupValue` to `null`). |
| `activeColor` | `Color?` | theme primary | Fill color when the radio button is selected. |
| `fillColor` | `WidgetStateProperty<Color?>?` | `null` | Per-state color control for the radio button fill — overrides `activeColor`. |
| `overlayColor` | `WidgetStateProperty<Color?>?` | `null` | Color of the ripple splash overlay on interaction. |
| `splashRadius` | `double?` | `null` | Radius of the interaction ripple splash. |
| `materialTapTargetSize` | `MaterialTapTargetSize?` | theme default | Controls the minimum size of the tap target surrounding the radio button. |
| `visualDensity` | `VisualDensity?` | theme default | Adjusts the spacing and size relative to the default density. |

## Usage Guidelines

- Use radio buttons only when the full list of options should be visible simultaneously. If the list is long (more than five to seven items), use a `DropdownButton` or `DropdownMenu` to save space.
- Always group radio buttons vertically in a `Column` for easier scanning and selection. Horizontal groupings work only for very short labels (e.g., "Yes / No").
- Never present a radio group with no option pre-selected (unless no default is appropriate). An empty group looks broken; select the most commonly appropriate option by default.
- Use `RadioListTile<T>` in settings and form screens — the wider tap target (the whole tile is tappable) makes it far easier for users to select an option, especially on small screens.
- Set `toggleable: true` only when deselection is a valid and intentional interaction (e.g., "None of the above"). Avoid it in forms where a selection is required.
- Provide sufficient vertical spacing (at least 8 dp) between radio options to prevent accidental mis-taps, especially in dense form layouts.

## Code Example

```dart
// Payment method selection with RadioListTile
enum PaymentMethod { creditCard, paypal, bankTransfer }

PaymentMethod? _selectedMethod = PaymentMethod.creditCard;

Column(
  children: [
    RadioListTile<PaymentMethod>(
      title: const Text('Credit Card'),
      value: PaymentMethod.creditCard,
      groupValue: _selectedMethod,
      onChanged: (PaymentMethod? value) {
        setState(() => _selectedMethod = value);
      },
    ),
    RadioListTile<PaymentMethod>(
      title: const Text('PayPal'),
      value: PaymentMethod.paypal,
      groupValue: _selectedMethod,
      onChanged: (PaymentMethod? value) {
        setState(() => _selectedMethod = value);
      },
    ),
    RadioListTile<PaymentMethod>(
      title: const Text('Bank Transfer'),
      value: PaymentMethod.bankTransfer,
      groupValue: _selectedMethod,
      onChanged: (PaymentMethod? value) {
        setState(() => _selectedMethod = value);
      },
    ),
  ],
)
```

## Related Widgets

- **RadioListTile** — a convenience widget combining `Radio` with a full-width `ListTile`; provides larger tap targets and a built-in label layout.
- **Checkbox** — use when multiple options can be selected simultaneously (non-exclusive choices).
- **SegmentedButton** — a more compact, M3-native alternative for two to five mutually exclusive options displayed inline.
- **DropdownButton** / **DropdownMenu** — use for long option lists where showing all options at once would take too much vertical space.
