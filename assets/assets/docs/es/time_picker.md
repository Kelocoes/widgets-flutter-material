# TimePicker

Un diálogo de Material Design para seleccionar una hora del día, compatible con los modos de entrada mediante esfera de reloj (dial) y campo de texto con teclado.

## ¿Qué es?

La selección de hora en Flutter se activa a través de la función `showTimePicker()`, la cual muestra un `TimePickerDialog` modal. El diálogo presenta una esfera de reloj (modo dial) o un par de campos de texto para horas y minutos (modo input/entrada), y devuelve la selección del usuario como un `TimeOfDay?` cuando se confirma.

El diálogo se abre por defecto en modo dial, donde el usuario primero selecciona las horas tocando o arrastrando en la esfera del reloj, y luego pasa automáticamente a la selección de minutos. En el modo de entrada (`TimePickerEntryMode.input`), dos campos de texto cortos aceptan las horas y los minutos directamente, lo cual es más rápido para los usuarios que prefieren la entrada mediante teclado. Los usuarios pueden alternar entre modos usando el icono de alternancia en la barra de acciones del diálogo.

En Material Design 3, el diálogo de selección de hora recibió una esfera de reloj completamente rediseñada con mejores objetivos táctiles, una visualización de horas/minutos más limpia en la parte superior y un control de alternancia de periodo opcional (AM/PM) para relojes de 12 horas. Los roles de color siguen al `ColorScheme` activo, con el valor seleccionado resaltado en `primary`. Todo el diálogo respeta el tema de la aplicación y se puede personalizar a través de un parámetro `builder` que envuelve un `Theme`.

## Firma del Constructor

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

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `context` | `BuildContext` | requerido | El contexto de construcción utilizado para mostrar el diálogo sobre la ruta actual. |
| `initialTime` | `TimeOfDay` | requerido | La hora seleccionada cuando se abre el diálogo. |
| `initialEntryMode` | `TimePickerEntryMode` | `dial` | Indica si se abre en modo esfera de reloj (dial) o en modo entrada de texto (input). |
| `orientation` | `Orientation?` | `null` | Fuerza el diseño en vertical (portrait) u horizontal (landscape). Por defecto se adapta a la orientación del dispositivo. |
| `helpText` | `String?` | `'Select time'` | La etiqueta que se muestra en la parte superior del diálogo. |
| `cancelText` | `String?` | `'Cancel'` | Etiqueta para el botón de descartar/cancelar. |
| `confirmText` | `String?` | `'OK'` | Etiqueta para el botón de confirmar. |
| `hourLabelText` | `String?` | `'Hour'` | Etiqueta accesible para la entrada de hora (solo en modo input). |
| `minuteLabelText` | `String?` | `'Minute'` | Etiqueta accesible para la entrada de minutos (solo en modo input). |
| `errorInvalidText` | `String?` | `'Enter a valid time'` | Mensaje de error mostrado cuando el usuario ingresa una hora inválida en el modo input. |
| `barrierDismissible` | `bool` | `true` | Indica si al tocar fuera del diálogo se descarta este sin realizar una selección. |
| `builder` | `TransitionBuilder?` | `null` | Envuelve el diálogo para la sobrescritura de `Theme` o cambios en media query. |

## Directrices de Uso

- Maneje siempre el valor de retorno `null` de `showTimePicker()` — un resultado `null` significa que el usuario canceló sin realizar una selección. Evite sobrescribir una hora previamente establecida con `null`.
- Combine `showTimePicker()` con `showDatePicker()` cuando se requieran tanto la fecha como la hora (por ejemplo, al programar una reunión). Preséntelos secuencialmente: primero la fecha y luego la hora.
- Use `initialEntryMode: TimePickerEntryMode.input` para grupos de usuarios que prefieren la entrada escrita (por ejemplo, herramientas empresariales utilizadas con teclados físicos), y `TimePickerEntryMode.dial` para aplicaciones móviles de uso predominantemente táctil.
- Muestre el `TimeOfDay` confirmado en un widget `Text` claramente formateado cerca del botón disparador, utilizando `TimeOfDay.format(context)` para respetar la preferencia de 12/24 horas del dispositivo.
- Localice el diálogo confiando en las localizaciones de la aplicación (`MaterialLocalizations`) — el diálogo ya utiliza etiquetas de AM/PM, nombres de meses y formato de números localizados cuando se configura `supportedLocales` en `MaterialApp`.
- Envuelve `showTimePicker()` en un `builder` usando `MediaQuery.withNoTextScaling(...)` si el diálogo se recorta en dispositivos con factores de escala de texto de accesibilidad grandes.

## Ejemplo de Código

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

## Widgets Relacionados

- **DatePicker** (`showDatePicker`) — selecciona una fecha de calendario; comúnmente se combina con `TimePicker` para el ingreso completo de fecha y hora.
- **TextField** con `TextInputType.datetime` — utilícelo para el ingreso directo por escrito de cadenas de hora cuando un diálogo resulte demasiado disruptivo en el contexto.
- **CupertinoTimerPicker** — un selector de hora con rueda giratoria al estilo iOS; use `showCupertinoModalPopup` para una experiencia nativa de iOS en proyectos basados en `CupertinoApp`.
