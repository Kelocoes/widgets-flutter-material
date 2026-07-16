# DatePicker

A Material Design dialog for selecting a single calendar date, supporting both graphical calendar and keyboard input entry modes.

## What is it?

Flutter does not expose a `DatePicker` widget directly — instead, date selection is triggered imperatively via the `showDatePicker()` function, which displays a modal dialog built from the `DatePickerDialog` widget. The dialog lets users choose a date from a visual calendar month grid, or switch to a text-input mode for keyboard entry. Once the user confirms their selection, the function returns the chosen `DateTime?` as a `Future`.

The dialog enforces a selectable range (`firstDate` to `lastDate`) and automatically disables dates outside that range. The `initialDate` determines which month is shown first and which date is highlighted when the dialog opens. By default the dialog opens in calendar mode, but `initialEntryMode: DatePickerEntryMode.input` will show a text field instead.

In Material Design 3, the date picker dialog received a visual overhaul with rounded containers, updated navigation controls, and color roles drawn from the active `ColorScheme`. The selected date is highlighted with the `primary` color, and today's date receives a distinct outline treatment. M3 also introduced a date range picker variant accessible through `showDateRangePicker()`.

## Constructor Signature

```dart
// Called as a function, not instantiated directly
Future<DateTime?> showDatePicker({
  required BuildContext context,
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTime? currentDate,
  DatePickerEntryMode initialEntryMode = DatePickerEntryMode.calendar,
  SelectableDayPredicate? selectableDayPredicate,
  String? helpText,
  String? cancelText,
  String? confirmText,
  Locale? locale,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  TextDirection? textDirection,
  TransitionBuilder? builder,
  DatePickerMode initialDatePickerMode = DatePickerMode.day,
  String? errorFormatText,
  String? errorInvalidText,
  String? fieldHintText,
  String? fieldLabelText,
  TextInputType? keyboardType,
  Offset? anchorPoint,
  ValueChanged<DatePickerEntryMode>? onDatePickerModeChange,
  Icon? switchToInputEntryModeIcon,
  Icon? switchToCalendarEntryModeIcon,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `context` | `BuildContext` | required | The build context used to display the dialog. |
| `initialDate` | `DateTime?` | `null` (today) | The date highlighted when the picker first opens. |
| `firstDate` | `DateTime` | required | The earliest selectable date. Dates before this are disabled. |
| `lastDate` | `DateTime` | required | The latest selectable date. Dates after this are disabled. |
| `initialEntryMode` | `DatePickerEntryMode` | `calendar` | Opens the picker in calendar mode or text input mode. |
| `initialDatePickerMode` | `DatePickerMode` | `day` | Whether the calendar opens showing the day grid or the year selector. |
| `selectableDayPredicate` | `SelectableDayPredicate?` | `null` | A function that returns `false` for dates that should be disabled (e.g., weekends). |
| `helpText` | `String?` | `'Select date'` | The label shown at the top of the dialog. |
| `cancelText` | `String?` | `'Cancel'` | Label for the cancel button. |
| `confirmText` | `String?` | `'OK'` | Label for the confirm button. |
| `locale` | `Locale?` | app locale | Overrides the locale for date formatting inside the dialog. |
| `builder` | `TransitionBuilder?` | `null` | Wraps the dialog widget — commonly used to apply a `Theme` override. |

## Usage Guidelines

- Always validate the returned `Future<DateTime?>` — the user may dismiss the dialog without selecting a date, in which case the result is `null`.
- Constrain `firstDate` and `lastDate` to a sensible range. For a birthdate field, `firstDate` might be 100 years ago and `lastDate` might be today. Avoid allowing dates far outside the plausible user need.
- Use `selectableDayPredicate` to disable specific dates (such as weekends or already-booked slots) instead of post-validating after the user selects a date.
- Display the selected date in a human-readable `Text` widget near the trigger button so users always see their current selection without opening the dialog again.
- Provide `initialEntryMode: DatePickerEntryMode.input` for users who prefer typing a date (e.g., accessibility users relying on external keyboards).
- Wrap the `showDatePicker` call in a `builder` with `Theme(data: theme.copyWith(...))` to adapt the dialog colors to your app's branding.

## Code Example

```dart
// Open the date picker and display the selected date
DateTime? _selectedDate;

ElevatedButton(
  onPressed: () async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: 'Select appointment date',
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  },
  child: Text(
    _selectedDate == null
        ? 'Pick a date'
        : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
  ),
)
```

## Related Widgets

- **TimePicker** (`showTimePicker`) — selects a time of day, often used together with `DatePicker` for scheduling features.
- **DateRangePicker** (`showDateRangePicker`) — M3 extension for selecting a start and end date range rather than a single date.
- **TextField** — use with `TextInputType.datetime` and manual parsing when a full dialog is too intrusive for the context.
- **CalendarDatePicker** — the inline calendar widget used inside `DatePickerDialog`; embed it directly in your layout when you want a persistent (non-dialog) date picker.
