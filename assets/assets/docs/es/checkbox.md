# Checkbox

Un control de selección de Material Design que permite a los usuarios alternar (activar/desactivar) de forma independiente una o más opciones dentro de un conjunto.

## ¿Qué es?

El widget `Checkbox` es un control interactivo pequeño y cuadrado que representa un estado booleano: marcado (checked), desmarcado (unchecked) o, cuando está habilitado `tristate`, indeterminado. A diferencia de `Radio`, cada casilla de verificación (checkbox) en un grupo opera de forma independiente, permitiendo a los usuarios seleccionar cualquier combinación de opciones. Esto hace que los checkboxes sean ideales para alternar características (feature toggles), formularios de consentimiento, listas de permisos y paneles de filtros de selección múltiple.

En Material Design 3, el checkbox recibió una renovación visual con esquinas redondeadas actualizadas en el contenedor de verificación, roles de color más ricos extraídos del esquema de colores del tema y animaciones de capa de estado más limpias. El widget `Checkbox` en Flutter respeta el `ThemeData.checkboxTheme` para el estilo global y admite anulaciones por instancia a través de propiedades directas.

El `Checkbox` es un widget sin estado (stateless) desde una perspectiva de renderizado; el widget padre siempre es responsable de retener el `value` y llamar a `setState` en respuesta a `onChanged`. Una alternativa conveniente que agrupa un checkbox con una etiqueta descriptiva y un diseño de fila de lista es `CheckboxListTile`.

## Firma del Constructor

```dart
Checkbox({
  Key? key,
  required bool? value,
  bool tristate = false,
  required ValueChanged<bool?>? onChanged,
  MouseCursor? mouseCursor,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? checkColor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
  OutlinedBorder? shape,
  BorderSide? side,
  bool isError = false,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `value` | `bool?` | requerido | El estado marcado actual. `null` representa el estado indeterminado cuando `tristate` es true. |
| `onChanged` | `ValueChanged<bool?>?` | requerido | Se llama cuando el usuario toca el checkbox. Establécelo en `null` para deshabilitarlo. |
| `tristate` | `bool` | `false` | Cuando es `true`, el valor puede alternar entre `false`, `true` y `null` (indeterminado). |
| `activeColor` | `Color?` | primario del tema | Color de fondo del checkbox cuando está marcado. |
| `checkColor` | `Color?` | onPrimary del tema | Color del icono de la marca de verificación cuando la casilla está marcada. |
| `fillColor` | `WidgetStateProperty<Color?>?` | `null` | Control de color detallado a través de todos los estados materiales (hovered, pressed, etc.). |
| `overlayColor` | `WidgetStateProperty<Color?>?` | `null` | Color de la superposición del efecto ripple/splash al interactuar. |
| `splashRadius` | `double?` | `null` | Radio del ripple splash circular alrededor del checkbox. |
| `isError` | `bool` | `false` | Cuando es `true`, renderiza el checkbox en un estado visual de error/advertencia. |
| `shape` | `OutlinedBorder?` | cuadrado redondeado | La forma del contenedor del checkbox. |
| `side` | `BorderSide?` | `null` | El estilo del borde dibujado alrededor del checkbox desmarcado. |
| `materialTapTargetSize` | `MaterialTapTargetSize?` | por defecto del tema | Controla el tamaño mínimo del objetivo táctil (tap target) interactivo. |

## Directrices de Uso

- Usa checkboxes cuando los usuarios necesiten seleccionar múltiples elementos independientes de una lista. Para una selección de opción única y mutuamente excluyente, usa `Radio` en su lugar.
- Empareja siempre un checkbox con una etiqueta de texto visible. Un checkbox independiente sin descripción es inaccesible: tanto los lectores de pantalla como los usuarios videntes necesitan contexto.
- Mantén la etiqueta corta y orientada a la acción (por ejemplo, "Recibir notificaciones" en lugar de "Notificaciones habilitadas o no").
- Usa la propiedad `tristate` para representar un estado de "seleccionar todo / parcial / ninguno" en listas jerárquicas (el checkbox padre refleja los estados mixtos de los hijos).
- Asegúrate de que el objetivo táctil cumpla con el mínimo de 48x48 dp. La propiedad `materialTapTargetSize` se puede establecer en `MaterialTapTargetSize.padded` para forzar esto incluso cuando el tamaño visual sea pequeño.
- Agrupa los checkboxes relacionados verticalmente con una alineación consistente. Evita mezclar grupos de checkboxes horizontales y verticales en el mismo formulario.

## Ejemplo de Código

```dart
// Checkbox con estado y etiqueta
bool _isChecked = false;

CheckboxListTile(
  title: const Text('Accept terms and conditions'),
  value: _isChecked,
  onChanged: (bool? newValue) {
    setState(() {
      _isChecked = newValue ?? false;
    });
  },
)

// Checkbox independiente
Checkbox(
  value: _isChecked,
  onChanged: (bool? newValue) {
    setState(() {
      _isChecked = newValue ?? false;
    });
  },
)
```

## Widgets Relacionados

- **`CheckboxListTile`** — combina un `Checkbox` con un `ListTile` para un diseño preconstruido que incluye un título, subtítulo y el tamaño adecuado del objetivo táctil.
- **`Radio`** — úsalo cuando solo se pueda seleccionar una opción de un grupo a la vez (opciones mutuamente excluyentes).
- **`Switch`** — un control de palanca (toggle) más adecuado para configuraciones binarias de encendido/apagado que tienen efecto inmediato.
- **`FilterChip`** — una alternativa para el filtrado de selección múltiple en UIs compactas basadas en chips.
