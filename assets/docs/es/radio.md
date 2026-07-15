# Radio

Un botón de radio de Material Design para seleccionar una única opción de un conjunto mutuamente excluyente.

## ¿Qué es?

El widget `Radio<T>` es un control de selección circular donde tocar una opción en un grupo deselecciona automáticamente todas las demás: solo un valor puede estar activo a la vez. Esto hace que los botones de radio sean la opción correcta para cualquier escenario en el que el usuario deba decidirse por exactamente una opción: por ejemplo, seleccionar un método de pago, elegir una velocidad de envío o elegir un género/tratamiento en un formulario.

A diferencia de `Checkbox` (dónde cada uno funciona de forma independiente), todos los widgets `Radio` en un grupo comparten el mismo `groupValue`. Cuando el usuario toca un botón de radio, se llama a `onChanged` con el `value` de ese botón, y el widget padre updates `groupValue` en `setState` para reflejar la nueva selección. Cada botón de radio del grupo se vuelve a renderizar en función de si su `value == groupValue`.

En Material Design 3, el botón de radio utiliza el rol de color `primary` cuando está seleccionado y el rol `onSurface` cuando no lo está. Al igual que otros controles de selección, el efecto de onda interactivo (ripple) alrededor del botón cumple por defecto con el objetivo táctil mínimo de 48 dp. Para un diseño que incluya una etiqueta descriptiva, prefiera `RadioListTile<T>`, que agrupa el botón de radio con un elemento de lista (`ListTile`) seleccionable a todo el ancho.

## Firma del Constructor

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

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `value` | `T` | requerido | El valor que representa este botón de radio. |
| `groupValue` | `T?` | requerido | El valor actualmente seleccionado para el grupo. El radio está seleccionado cuando `value == groupValue`. |
| `onChanged` | `ValueChanged<T?>?` | requerido | Se llama con `value` cuando se toca este botón de radio. Establézcalo en `null` para deshabilitarlo. |
| `toggleable` | `bool` | `false` | Cuando es `true`, al tocar un radio ya seleccionado se deselecciona (establece `groupValue` en `null`). |
| `activeColor` | `Color?` | `primary` del tema | Color de llenado cuando el botón de radio está seleccionado. |
| `fillColor` | `WidgetStateProperty<Color?>?` | `null` | Control de color por estado para el llenado del botón de radio; sobrescribe `activeColor`. |
| `overlayColor` | `WidgetStateProperty<Color?>?` | `null` | Color de la onda interactiva (ripple splash) al interactuar. |
| `splashRadius` | `double?` | `null` | Radio de la onda interactiva (ripple splash). |
| `materialTapTargetSize` | `MaterialTapTargetSize?` | valor por defecto del tema | Controla el tamaño mínimo del objetivo táctil que rodea al botón de radio. |
| `visualDensity` | `VisualDensity?` | valor por defecto del tema | Ajusta el espaciado y el tamaño en relación con la densidad por defecto. |

## Directrices de Uso

- Use botones de radio solo cuando la lista completa de opciones deba ser visible simultáneamente. Si la lista es larga (más de cinco a siete elementos), use un `DropdownButton` o `DropdownMenu` para ahorrar espacio.
- Agrupe siempre los botones de radio verticalmente en un `Column` para facilitar la lectura rápida y la selección. Las agrupaciones horizontales funcionan solo para etiquetas muy cortas (por ejemplo, "Sí / No").
- Nunca presente un grupo de radio sin ninguna opción preseleccionada (a menos que no sea apropiado ningún valor por defecto). Un grupo vacío parece roto; seleccione la opción más común por defecto.
- Use `RadioListTile<T>` en pantallas de configuración y formularios: el objetivo táctil más amplio (toda la celda es seleccionable) hace que sea mucho más fácil para los usuarios seleccionar una opción, especialmente en pantallas pequeñas.
- Establezca `toggleable: true` solo cuando la deselección sea una interacción válida e intencionada (por ejemplo, "Ninguno de los anteriores"). Evítelo en formularios donde sea obligatoria una selección.
- Proporcione un espaciado vertical suficiente (al menos 8 dp) entre las opciones de radio para evitar toques accidentales incorrectos, especialmente en diseños de formularios densos.

## Ejemplo de Código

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

## Widgets Relacionados

- **RadioListTile** — un widget de conveniencia que combina `Radio` con un `ListTile` a todo lo ancho; proporciona objetivos táctiles más grandes y un diseño con etiqueta integrada.
- **Checkbox** — utilícelo cuando se puedan seleccionar múltiples opciones simultáneamente (opciones no exclusivas).
- **SegmentedButton** — una alternativa más compacta y nativa de M3 para dos a cinco opciones mutuamente excluyentes que se muestran en línea (inline).
- **DropdownButton** / **DropdownMenu** — utilícelo para listas largas de opciones donde mostrar todas las opciones a la vez ocuparía demasiado espacio vertical.
