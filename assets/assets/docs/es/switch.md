# Switch

Un control de alternancia de Material Design que permite a los usuarios activar o desactivar instantáneamente una configuración individual.

## ¿Qué es?

El widget `Switch` representa un estado binario de activado/desactivado y está diseñado específicamente para configuraciones que entran en vigor de inmediato al alternarse, sin requerir confirmación. Los casos de uso comunes incluyen activar el modo oscuro, silenciar notificaciones, encender o apagar la conexión Wi-Fi, o activar cualquier función en la pantalla de configuración de una aplicación.

En Material Design 3, el interruptor (switch) se rediseñó con un selector (thumb) más grande, un icono opcional dentro del selector (para reforzar el significado de activado/desactivado) y roles de color actualizados de `ColorScheme`. Los colores de la barra (track) y del selector se derivan automáticamente del tema, pero se pueden sobrescribir por completo usando `WidgetStateProperty` para la personalización por estado. Flutter también proporciona `Switch.adaptive`, que representa un `CupertinoSwitch` nativo en iOS y macOS mientras utiliza el interruptor de Material en todas las demás plataformas.

El `Switch` es sin estado (stateless): el widget padre gestiona el `value` y llama a `setState` en `onChanged`. Para un diseño ya preparado con una etiqueta descriptiva, use `SwitchListTile`.

## Firma del Constructor

```dart
Switch({
  Key? key,
  required bool value,
  required ValueChanged<bool>? onChanged,
  Color? activeColor,
  Color? activeTrackColor,
  Color? inactiveThumbColor,
  Color? inactiveTrackColor,
  ImageProvider? activeThumbImage,
  ImageErrorListener? onActiveThumbImageError,
  ImageProvider? inactiveThumbImage,
  ImageErrorListener? onInactiveThumbImageError,
  MaterialTapTargetSize? materialTapTargetSize,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  MouseCursor? mouseCursor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  FocusNode? focusNode,
  ValueChanged<bool>? onFocusChange,
  bool autofocus = false,
  WidgetStateProperty<Color?>? thumbColor,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackOutlineColor,
  WidgetStateProperty<double?>? trackOutlineWidth,
  WidgetStateProperty<Icon?>? thumbIcon,
  bool? applyCupertinoTheme,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `value` | `bool` | requerido | Indica si el interruptor está actualmente activado (`true`) o desactivado (`false`). |
| `onChanged` | `ValueChanged<bool>?` | requerido | Se llama con el nuevo valor cuando el usuario alterna el interruptor. Establézcalo en `null` para deshabilitarlo. |
| `activeColor` | `Color?` | `primary` del tema | Color del selector cuando el interruptor está activado. |
| `activeTrackColor` | `Color?` | `primaryContainer` del tema | Color de la barra cuando el interruptor está activado. |
| `inactiveThumbColor` | `Color?` | `outline` del tema | Color del selector cuando el interruptor está desactivado. |
| `inactiveTrackColor` | `Color?` | `surfaceContainerHighest` del tema | Color de la barra cuando el interruptor está desactivado. |
| `thumbColor` | `WidgetStateProperty<Color?>?` | `null` | Control de color del selector por estado; sobrescribe `activeColor` e `inactiveThumbColor`. |
| `trackColor` | `WidgetStateProperty<Color?>?` | `null` | Control de color de la barra por estado; sobrescribe `activeTrackColor` e `inactiveTrackColor`. |
| `thumbIcon` | `WidgetStateProperty<Icon?>?` | `null` | Icono opcional que se muestra dentro del selector, por ejemplo, una marca de verificación para activado y una X para desactivado. |
| `splashRadius` | `double?` | `null` | Radio de la superposición de la salpicadura (splash) al rededor del interruptor al interactuar. |
| `autofocus` | `bool` | `false` | Indica si el interruptor recibe el foco automáticamente cuando se construye el árbol de widgets. |
| `dragStartBehavior` | `DragStartBehavior` | `DragStartBehavior.start` | Cómo se interpretan los gestos de arrastre al inicio. |

## Directrices de Uso

- Use un interruptor para configuraciones que se apliquen inmediatamente al alternarse. Si el cambio requiere un paso de guardar/confirmar, use un `Checkbox` en su lugar.
- Acompañe siempre al interruptor con una etiqueta descriptiva. Formule la etiqueta como una afirmación positiva (por ejemplo, "Activar notificaciones" en lugar de "Desactivar silencio").
- Prefiera `SwitchListTile` en las pantallas de configuración: proporciona un diseño ya integrado con título, subtítulo y el tamaño correcto del objetivo táctil.
- Use `Switch.adaptive` al crear aplicaciones multiplataforma para dar a los usuarios de iOS/macOS la apariencia del interruptor Cupertino nativo.
- Evite el uso de interruptores para escenarios de selección múltiple o con más de dos opciones; use `Checkbox`, `Radio` o `SegmentedButton` en su lugar.
- Asegure un contraste de color suficiente entre el selector y la barra tanto en el estado activado como en el desactivado para cumplir con los requisitos de contraste WCAG 2.1 AA.

## Ejemplo de Código

```dart
// Stateful switch in a settings row
bool _notificationsEnabled = true;

SwitchListTile(
  title: const Text('Enable notifications'),
  subtitle: const Text('Receive alerts for new messages'),
  value: _notificationsEnabled,
  onChanged: (bool newValue) {
    setState(() {
      _notificationsEnabled = newValue;
    });
  },
)

// Standalone Switch with thumb icons
Switch(
  value: _notificationsEnabled,
  thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
    if (states.contains(WidgetState.selected)) {
      return const Icon(Icons.check);
    }
    return const Icon(Icons.close);
  }),
  onChanged: (bool newValue) {
    setState(() {
      _notificationsEnabled = newValue;
    });
  },
)
```

## Widgets Relacionados

- **SwitchListTile** — un widget de conveniencia que combina un `Switch` con un diseño de `ListTile`, ideal para pantallas de configuración.
- **Checkbox** — utilícelo cuando el usuario necesite seleccionar uno o más elementos de un grupo en lugar de alternar una configuración individual.
- **Radio** — utilícelo para una selección de opción única mutuamente excluyente a partir de un conjunto pequeño y visible de opciones.
- **SegmentedButton** — utilícelo al alternar entre dos o más modos con nombre en lugar de una simple opción binaria de activado/desactivado.
