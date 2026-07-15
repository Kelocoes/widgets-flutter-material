# Badge

Un indicador de estado de Material Design 3 superpuesto sobre un widget hijo para comunicar notificaciones, recuentos o cambios de estado.

## ¿Qué es?

El widget `Badge` superpone un pequeño indicador de color en la parte superior de otro widget, típicamente un icono. Se utiliza para comunicar información en tiempo real, como recuentos de mensajes no leídos, números de notificación o indicadores de elementos no vistos. Material Design 3 define dos formas de badge: un **punto pequeño** (sin etiqueta) para indicar la mera presencia de nueva actividad, y un **badge grande** (con una etiqueta) para mostrar un recuento o un texto de estado corto de hasta cuatro caracteres.

Flutter introdujo el widget `Badge` como un componente de Material 3 de primera clase. Anteriormente, los desarrolladores tenían que construir superposiciones de badges manualmente utilizando `Stack` y `Positioned`. El nuevo widget `Badge` maneja la alineación y el desplazamiento (offset) automáticamente, y respeta el `BadgeTheme` del `ThemeData` de la aplicación para un estilo consistente.

El `Badge` es puramente un widget de visualización — no maneja interacciones táctiles. Envuelve todo el widget con badge en un `IconButton` o `GestureDetector` para hacerlo interactivo.

## Constructor Signature

```dart
Badge({
  Key? key,
  Widget? label,
  Widget? child,
  Color? backgroundColor,
  Color? textColor,
  TextStyle? textStyle,
  EdgeInsetsGeometry? padding,
  AlignmentGeometry? alignment,
  Offset? offset,
  bool isLabelVisible = true,
  double? largeSize,
  double? smallSize,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | El widget base sobre el cual se dibuja el badge (generalmente un `Icon`). |
| `label` | `Widget?` | `null` | Contenido del badge, típicamente un `Text`. Si es `null`, se renderiza como un punto pequeño. |
| `isLabelVisible` | `bool` | `true` | Oculta el badge cuando es `false` sin eliminarlo del árbol; útil para visualización condicional. |
| `backgroundColor` | `Color?` | `colorScheme.error` | Color de relleno de la píldora o punto del badge. |
| `textColor` | `Color?` | `colorScheme.onError` | Color del texto dentro de la etiqueta del badge. |
| `textStyle` | `TextStyle?` | `null` | Estilo de texto personalizado para la etiqueta del badge. |
| `alignment` | `AlignmentGeometry?` | `AlignmentDirectional(1.2, -1.2)` | Alineación del badge en relación con su `child`. |
| `offset` | `Offset?` | `null` | Desplazamiento adicional en píxeles aplicado después de `alignment` para ajustar la posición. |
| `largeSize` | `double?` | `16.0` | Altura del badge cuando hay un `label` presente. |
| `smallSize` | `double?` | `6.0` | Diámetro del badge de punto cuando `label` es `null`. |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.symmetric(horizontal: 4)` | Espaciado interno entre el borde del badge y el texto de la etiqueta. |

## Usage Guidelines

- Utiliza la forma de punto (sin `label`) para indicar que existe nuevo contenido sin especificar un recuento; utiliza la forma de etiqueta para mostrar un número exacto de elementos no leídos.
- Limita el texto de la etiqueta del badge a cuatro caracteres (por ejemplo, `"99+"` en lugar de `"100"`) para evitar que el badge se vuelva demasiado ancho — esto coincide con la especificación de M3.
- Utiliza `isLabelVisible` para animar la aparición y desaparición del badge alternando su valor dentro de una llamada a `setState`, en lugar de agregar o quitar el widget.
- El `backgroundColor` predeterminado es `colorScheme.error` (rojo), lo que proporciona un alto contraste y llama la atención. Solo anula esto para casos de uso que no sean de notificación donde la semántica de error sea inapropiada.
- Asegúrate de que el área con badge tenga un objetivo táctil suficiente; si el hijo es un badge de solo icono, envuelve el `Badge` en un `IconButton` para un área táctil adecuada de 48 dp.
- No coloques badges sobre etiquetas de texto — deben superponerse sobre iconos, imágenes o elementos de navegación donde la visibilidad rápida sea importante.

## Code Example

```dart
// Badge showing unread message count on a mail icon
Badge(
  label: const Text('5'),
  backgroundColor: Theme.of(context).colorScheme.error,
  textColor: Theme.of(context).colorScheme.onError,
  child: const Icon(Icons.mail, size: 28),
)
```

## Related Widgets

- **IconButton** — el contenedor estándar para un icono con badge; proporciona el objetivo táctil correcto de 48 dp y el efecto de ondas de tinta (ink ripple).
- **NavigationBar** — navegación inferior de M3; sus `destinations` aceptan iconos envueltos en `Badge` para mostrar recuentos de elementos no leídos por destino.
- **Stack** / **Positioned** — la alternativa manual a `Badge` para el posicionamiento personalizado de superposiciones; úsalos cuando necesites un control total del diseño.
