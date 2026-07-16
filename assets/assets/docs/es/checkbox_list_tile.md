# CheckboxListTile

Una fila de lista (list tile) de Material Design que combina un `Checkbox` con un diseño de `ListTile` interactivo, proporcionando un título y subtítulo integrados y un objetivo táctil grande para los controles de selección.

## ¿Qué es?

El widget `CheckboxListTile` es un componente de conveniencia que fusiona un `Checkbox` con un `ListTile` de ancho completo. En lugar de posicionar manualmente un `Checkbox` junto a una etiqueta `Text` y envolverlos en un `GestureDetector`, obtienes un único widget que maneja el diseño, el comportamiento táctil y la accesibilidad de forma predeterminada. Al tocar cualquier parte de la celda (tile) —no solo el control del checkbox— se alterna el estado marcado, lo que mejora significativamente la usabilidad en pantallas táctiles.

Es la forma idiomática de Flutter para construir filas de formularios basados en checkboxes, pantallas de configuración y listas de selección múltiple. El `title` es la etiqueta primaria; `subtitle` es un texto secundario opcional que se muestra debajo del título; y `secondary` coloca un widget adicional (como un icono) en el lado opuesto del checkbox. La posición del checkbox con respecto al texto está controlada por `controlAffinity`.

En Material Design 3, `CheckboxListTile` hereda la apariencia actualizada de `Checkbox` —contenedor de verificación redondeado, roles de color más ricos— y la celda (tile) respeta `ThemeData.listTileTheme` para el estilo global.

## Firma del Constructor

```dart
CheckboxListTile({
  Key? key,
  required bool? value,
  required ValueChanged<bool?>? onChanged,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? checkColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
  ShapeBorder? checkboxShape,
  BorderSide? side,
  bool isError = false,
  bool? enabled,
  Widget? title,
  Widget? subtitle,
  bool isThreeLine = false,
  bool? dense,
  Widget? secondary,
  bool selected = false,
  ListTileControlAffinity controlAffinity = ListTileControlAffinity.platform,
  EdgeInsetsGeometry? contentPadding,
  bool tristate = false,
  ShapeBorder? shape,
  Color? tileColor,
  Color? selectedTileColor,
  bool? enableFeedback,
  double? checkboxSemanticLabel,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `value` | `bool?` | requerido | El estado marcado del checkbox. `null` es el estado indeterminado cuando `tristate` es `true`. |
| `onChanged` | `ValueChanged<bool?>?` | requerido | Se llama cuando el usuario toca la celda o el checkbox. Establécelo en `null` para deshabilitarlo. |
| `title` | `Widget?` | `null` | La etiqueta de texto principal para la celda, usualmente un widget `Text`. |
| `subtitle` | `Widget?` | `null` | Texto descriptivo adicional mostrado debajo del título. |
| `secondary` | `Widget?` | `null` | Un widget colocado en el lado opuesto de la celda con respecto al checkbox (por ejemplo, un `Icon`). |
| `controlAffinity` | `ListTileControlAffinity` | por defecto de la plataforma | Posición del checkbox: `leading` (izquierda), `trailing` (derecha) o `platform` (convención de la plataforma). |
| `tristate` | `bool` | `false` | Habilita un ciclo de tres estados: `false` -> `true` -> `null` (indeterminado). |
| `activeColor` | `Color?` | primario del tema | Color del checkbox cuando está marcado. |
| `checkColor` | `Color?` | onPrimary del tema | Color del icono de la marca de verificación. |
| `tileColor` | `Color?` | `null` | Color de fondo de toda la celda cuando no está seleccionada. |
| `selectedTileColor` | `Color?` | `null` | Color de fondo de la celda cuando `selected` es `true`. |
| `selected` | `bool` | `false` | Cuando es `true`, renderiza el título y el icono de la celda en el color activo (destacado). |
| `dense` | `bool?` | `null` | Cuando es `true`, reduce la altura vertical de la celda para diseños de lista compactos. |
| `isError` | `bool` | `false` | Renderiza el checkbox en un estado visual de error. |

## Directrices de Uso

- Usa `CheckboxListTile` en lugar de una disposición manual de `Row(children: [Checkbox(...), Text(...)])` en cualquier contexto de lista; la celda proporciona automáticamente el padding correcto, objetivos táctiles más grandes y un mejor soporte para lectores de pantalla.
- Establece `controlAffinity: ListTileControlAffinity.leading` al construir listas de selección múltiple donde el checkbox se coloca convencionalmente antes de la etiqueta (consistente con muchos patrones móviles).
- Usa la propiedad `tristate` solo para controles jerárquicos de "seleccionar todo" donde un checkbox padre refleja un estado mixto de sus hijos. Para listas simples de activar/desactivar, deja `tristate: false`.
- Mantén el `title` conciso. Si se necesita más contexto, usa `subtitle` para una línea secundaria en lugar de envolver un texto largo en el `title`.
- Cuando `onChanged` is `null`, la celda y el checkbox quedan deshabilitados visualmente. Establece también `enabled: false` para evitar que la celda responda a los estados hover/focus de forma inesperada.
- En las pantallas de configuración, separa los grupos lógicos de elementos de `CheckboxListTile` con divisores o padding en lugar de presentarlos juntos sin una agrupación visual.

## Ejemplo de Código

```dart
// Multi-select permissions list
final Map<String, bool> _permissions = {
  'Camera': false,
  'Microphone': true,
  'Location': false,
};

Column(
  children: _permissions.entries.map((entry) {
    return CheckboxListTile(
      title: Text(entry.key),
      value: entry.value,
      onChanged: (bool? newValue) {
        setState(() {
          _permissions[entry.key] = newValue ?? false;
        });
      },
      controlAffinity: ListTileControlAffinity.leading,
    );
  }).toList(),
)
```

## Widgets Relacionados

- **`Checkbox`** — úsalo cuando necesites solo el control de checkbox sin el diseño de fila de lista integrado ni el área táctil amplia.
- **`SwitchListTile`** — el mismo patrón compuesto pero con un `Switch` en lugar de un `Checkbox`; prefiérelo para configuraciones binarias que se aplican inmediatamente.
- **`RadioListTile`** — combina un botón de `Radio` con un `ListTile` para listas de selección única y mutuamente excluyentes.
- **`ListTile`** — el widget base subyacente de `CheckboxListTile`; úsalo directamente cuando necesites un widget final (trailing) personalizado que no sea un checkbox.
