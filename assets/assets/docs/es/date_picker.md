# DatePicker

Un diálogo de Material Design para seleccionar una única fecha de calendario, que admite modos de entrada mediante calendario gráfico y mediante teclado.

## ¿Qué es?

Flutter no expone directamente un widget `DatePicker`; en su lugar, la selección de fecha se activa de forma imperativa a través de la función `showDatePicker()`, la cual muestra un diálogo modal construido a partir del widget `DatePickerDialog`. El diálogo permite a los usuarios elegir una fecha desde una cuadrícula visual de mes de calendario, o cambiar a un modo de entrada de texto para ingresar mediante el teclado. Una vez que el usuario confirma su selección, la función devuelve el `DateTime?` elegido como un `Future`.

El diálogo impone un rango seleccionable (`firstDate` a `lastDate`) y deshabilita automáticamente las fechas fuera de ese rango. El `initialDate` determina qué mes se muestra primero y qué fecha se resalta cuando se abre el diálogo. Por defecto, el diálogo se abre en modo calendario, pero `initialEntryMode: DatePickerEntryMode.input` mostrará un campo de texto en su lugar.

En Material Design 3, el diálogo de selección de fecha recibió una renovación visual con contenedores redondeados, controles de navegación actualizados y roles de color extraídos del `ColorScheme` activo. La fecha seleccionada se resalta con el color `primary` y la fecha de hoy recibe un tratamiento de contorno distintivo. M3 también introdujo una variante de selector de rango de fechas accesible a través de `showDateRangePicker()`.

## Firma del Constructor

```dart
// Llamado como una función, no instanciado directamente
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

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `context` | `BuildContext` | requerido | El contexto de construcción (build context) utilizado para mostrar el diálogo. |
| `initialDate` | `DateTime?` | `null` (hoy) | La fecha resaltada cuando el selector se abre por primera vez. |
| `firstDate` | `DateTime` | requerido | La fecha selectable más temprana. Las fechas anteriores a esta se deshabilitan. |
| `lastDate` | `DateTime` | requerido | La fecha seleccionable más tardía. Las fechas posteriores a esta se deshabilitan. |
| `initialEntryMode` | `DatePickerEntryMode` | `calendar` | Abre el selector en modo calendario o modo de entrada de texto. |
| `initialDatePickerMode` | `DatePickerMode` | `day` | Si el calendario se abre mostrando la cuadrícula de días o el selector de años. |
| `selectableDayPredicate` | `SelectableDayPredicate?` | `null` | Una función que devuelve `false` para las fechas que deben deshabilitarse (por ejemplo, fines de semana). |
| `helpText` | `String?` | `'Select date'` | La etiqueta mostrada en la parte superior del diálogo. |
| `cancelText` | `String?` | `'Cancel'` | Etiqueta para el botón de cancelar. |
| `confirmText` | `String?` | `'OK'` | Etiqueta para el botón de confirmar. |
| `locale` | `Locale?` | locale de la app | Invalida el locale para el formato de fecha dentro del diálogo. |
| `builder` | `TransitionBuilder?` | `null` | Envuelve el widget de diálogo; comúnmente utilizado para aplicar una invalidación de `Theme`. |

## Directrices de Uso

- Valida siempre el `Future<DateTime?>` devuelto; el usuario puede descartar el diálogo sin seleccionar una fecha, en cuyo caso el resultado es `null`.
- Restringe `firstDate` y `lastDate` a un rango sensato. Para un campo de fecha de nacimiento, `firstDate` podría ser hace 100 años y `lastDate` podría ser hoy. Evita permitir fechas muy alejadas de la necesidad plausible del usuario.
- Usa `selectableDayPredicate` para deshabilitar fechas específicas (como fines de semana o turnos ya reservados) en lugar de realizar una post-validación después de que el usuario seleccione una fecha.
- Muestra la fecha seleccionada en un widget `Text` legible cerca del botón activador para que los usuarios siempre vean su selección actual sin tener que abrir el diálogo de nuevo.
- Proporciona `initialEntryMode: DatePickerEntryMode.input` para los usuarios que prefieran escribir una fecha (por ejemplo, usuarios con necesidades de accesibilidad que dependen de teclados externos).
- Envuelve la llamada a `showDatePicker` en un `builder` con `Theme(data: theme.copyWith(...))` para adaptar los colores del diálogo a la identidad de tu aplicación.

## Ejemplo de Código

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

## Widgets Relacionados

- **`TimePicker`** (`showTimePicker`) — selecciona una hora del día, a menudo utilizado junto con `DatePicker` para funciones de programación.
- **`DateRangePicker`** (`showDateRangePicker`) — extensión de M3 para seleccionar un rango de fechas de inicio y fin en lugar de una única fecha.
- **`TextField`** — úsalo con `TextInputType.datetime` y análisis (parsing) manual cuando un diálogo completo sea demasiado intrusivo para el contexto.
- **`CalendarDatePicker`** — el widget de calendario en línea utilizado dentro de `DatePickerDialog`; embúdelo directamente en tu diseño cuando desees un selector de fecha persistente (que no sea un diálogo).
