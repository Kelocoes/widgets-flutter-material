# TimePicker

A Material Design dialog for selecting a time of day, supporting both clock-dial and keyboard text-input entry modes.

## What is it?

Time selection in Flutter is triggered via the `showTimePicker()` function, which displays a modal `TimePickerDialog`. The dialog presents a clock face (dial mode) or a pair of text fields for hours and minutes (input mode), and returns the user's selection as a `TimeOfDay?` when confirmed.

The dialog defaults to dial mode, where the user first selects hours by tapping or dragging on the clock face, then automatically moves to minute selection. In input mode (`TimePickerEntryMode.input`), two short text fields accept hours and minutes directly, which is faster for users who prefer keyboard entry. Users can switch between modes using the toggle icon in the dialog's action bar.

In Material Design 3, the time picker dialog received a completely redesigned clock face with improved touch targets, a cleaner hour/minute display at the top, and an optional period toggle (AM/PM) for 12-hour clocks. The color roles follow the active `ColorScheme`, with the selected value highlighted in `primary`. The entire dialog respects the app theme and can be customized via a `builder` parameter wrapping a `Theme`.

## Constructor Signature

```dart
// Called as a function, not instantiated directly
Future<TimeOfDay?> showTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  TransitionBuilder? builder,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  TimePickerEntryMode initialEntryMode = TimePickerEntryMode.dial,
  String? cancelText,
  String? confirmText,
  String? helpText,
  String? hourLabelText,
  String? minuteLabelText,
  String? errorInvalidText,
  RouteSettings? routeSettings,
  EntryModeChangeCallback? onEntryModeChanged,
  Offset? anchorPoint,
  Orientation? orientation,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `context` | `BuildContext` | required | The build context used to display the dialog over the current route. |
| `initialTime` | `TimeOfDay` | required | The time selected when the dialog opens. |
| `initialEntryMode` | `TimePickerEntryMode` | `dial` | Whether to open in clock-dial or text-input mode. |
| `orientation` | `Orientation?` | `null` | Forces portrait or landscape layout. Defaults to the device orientation. |
| `helpText` | `String?` | `'Select time'` | The label displayed at the top of the dialog. |
| `cancelText` | `String?` | `'Cancel'` | Label for the dismiss/cancel button. |
| `confirmText` | `String?` | `'OK'` | Label for the confirm button. |
| `hourLabelText` | `String?` | `'Hour'` | Accessible label for the hour input (input mode only). |
| `minuteLabelText` | `String?` | `'Minute'` | Accessible label for the minute input (input mode only). |
| `errorInvalidText` | `String?` | `'Enter a valid time'` | Error message shown when the user enters an invalid time in input mode. |
| `barrierDismissible` | `bool` | `true` | Whether tapping outside the dialog dismisses it without a selection. |
| `builder` | `TransitionBuilder?` | `null` | Wraps the dialog for `Theme` overrides or media query changes. |

## Usage Guidelines

- Always handle the `null` return value from `showTimePicker()` — a `null` result means the user cancelled without making a selection. Avoid overwriting a previously set time with `null`.
- Pair `showTimePicker()` with `showDatePicker()` when both date and time are required (e.g., scheduling a meeting). Present them sequentially: date first, then time.
- Use `initialEntryMode: TimePickerEntryMode.input` for user groups that prefer typed input (e.g., enterprise tools used with physical keyboards), and `TimePickerEntryMode.dial` for touch-first mobile apps.
- Display the confirmed `TimeOfDay` in a clearly formatted `Text` widget near the trigger button, using `TimeOfDay.format(context)` to respect the device's 12/24-hour preference.
- Localize the dialog by relying on the app's `MaterialLocalizations` — the dialog already uses localized AM/PM labels, month names, and number formatting when `supportedLocales` is configured in `MaterialApp`.
- Wrap `showTimePicker()` in a `builder` using `MediaQuery.withNoTextScaling(...)` if the dialog clips on devices with large accessibility text scale factors.

## Code Example

```dart
// Open time picker and display the selected time
TimeOfDay? _selectedTime;

ElevatedButton(
  onPressed: () async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      helpText: 'Select meeting time',
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  },
  child: Text(
    _selectedTime == null
        ? 'Pick a time'
        : _selectedTime!.format(context),
  ),
)
```

## Related Widgets

- **DatePicker** (`showDatePicker`) — selects a calendar date; commonly paired with `TimePicker` for full datetime entry.
- **TextField** with `TextInputType.datetime` — use for direct typed input of time strings when a dialog is too disruptive in context.
- **CupertinoTimerPicker** — an iOS-style spinning wheel time picker; use `showCupertinoModalPopup` for a native iOS feel in `CupertinoApp`-based projects.