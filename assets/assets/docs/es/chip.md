# Chip

Un elemento compacto de Material Design 3 que representa un atributo, filtro, acción o entrada de usuario en un contenedor pequeño con forma de píldora.

## ¿Qué es?

El widget `Chip` es un componente versátil y compacto que se utiliza para mostrar piezas discretas de información u ofrecer acciones dentro de un espacio limitado. Material Design 3 define cuatro variantes de chips, cada una con un propósito distinto: los **Assist chips** sugieren acciones contextuales; los **Filter chips** representan opciones de filtro activables/desactivables; los **Input chips** muestran etiquetas ingresadas por el usuario que se pueden eliminar; y los **Suggestion chips** ofrecen alternativas dinámicas.

En Flutter, el widget `Chip` base corresponde más de cerca a un Input chip: una etiqueta no interactiva que puede llevar un avatar y un icono de eliminación. Para escenarios interactivos, utiliza `FilterChip` (activable/desactivable), `ActionChip` (activa una acción) o `ChoiceChip` (selección única de un grupo). Todos los tipos de chips comparten las mismas propiedades subyacentes pero difieren en su interactividad y estilo predeterminado de M3.

Los chips son ideales para espacios compactos como barras de búsqueda, listas de etiquetas y paneles de filtros. No deben reemplazar a los botones para acciones principales — los botones son más prominentes y fáciles de descubrir.

## Constructor Signature

```dart
Chip({
  Key? key,
  Widget? avatar,
  required Widget label,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  Widget? deleteIcon,
  VoidCallback? onDeleted,
  Color? deleteIconColor,
  String? deleteButtonTooltipMessage,
  BorderSide? side,
  OutlinedBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialStateProperty<Color?>? color,
  Color? backgroundColor,
  EdgeInsetsGeometry? padding,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? materialTapTargetSize,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  IconThemeData? iconTheme,
  Color? selectedColor,
  String? tooltip,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `label` | `Widget` | required | Contenido principal del chip, típicamente un widget `Text`. |
| `avatar` | `Widget?` | `null` | Widget inicial opcional (por ejemplo, `CircleAvatar`, `Icon`) que se muestra antes de la etiqueta. |
| `onDeleted` | `VoidCallback?` | `null` | Callback cuando se presiona el icono de eliminación. Si se establece, aparece automáticamente un icono de eliminación. |
| `deleteIcon` | `Widget?` | `Icon(Icons.cancel)` | Widget personalizado para la acción de eliminación; solo es visible cuando se establece `onDeleted`. |
| `deleteIconColor` | `Color?` | `null` | Color del icono de eliminación. |
| `backgroundColor` | `Color?` | `null` | Color de fondo del chip. |
| `shape` | `OutlinedBorder?` | `StadiumBorder` | Forma del borde; por defecto es una forma de píldora completamente redondeada según M3. |
| `elevation` | `double?` | `0.0` | Elevación de la sombra del chip. |
| `padding` | `EdgeInsetsGeometry?` | valor del tema | Espaciado interno entre el borde del chip y su contenido. |
| `labelStyle` | `TextStyle?` | `null` | Estilo de texto aplicado al widget `label`. |
| `side` | `BorderSide?` | `null` | El trazo del borde dibujado alrededor del chip. |

## Usage Guidelines

- Utiliza `FilterChip` en lugar de `Chip` cuando el chip deba activarse o desactivarse — `Chip` en sí mismo no gestiona un estado seleccionado/no seleccionado.
- Mantén las etiquetas de los chips cortas — de una a tres palabras. Si la etiqueta es larga, considera un componente diferente, como un grupo de `ChoiceChip` o un menú desplegable.
- Cuando los chips representen etiquetas agregadas por el usuario (input chips), proporciona siempre `onDeleted` para que los usuarios puedan eliminarlas, y muestra un icono de eliminación.
- Coloca los chips en un widget `Wrap` en lugar de un `Row` para que se ajusten de forma natural a la siguiente línea cuando se exceda el ancho disponible.
- Asegúrate de que los objetivos táctiles de los chips sean de al menos 48 x 48 dp; utiliza `materialTapTargetSize: MaterialTapTargetSize.padded` si el chip parece demasiado pequeño.
- No utilices chips como la llamada a la acción principal — utiliza `ElevatedButton` o `FilledButton` para acciones importantes.

## Code Example

```dart
// An input chip representing a selected tag, removable by the user
Chip(
  avatar: CircleAvatar(
    backgroundColor: Colors.blue.shade100,
    child: const Text('F'),
  ),
  label: const Text('Flutter'),
  onDeleted: () {
    // Remove the chip from the list
  },
)
```

## Related Widgets

- **FilterChip** — una variante de chip activable/desactivable para estados de filtro; muestra una marca de verificación cuando se selecciona, siguiendo las pautas de M3 para chips de filtro.
- **ActionChip** — un chip interactivo que activa una acción al tocarlo; equivalente a un botón compacto.
- **ChoiceChip** — se utiliza en un conjunto donde solo se puede seleccionar un chip a la vez; equivalente a un grupo de botones de opción (radio buttons) en forma de chip.
- **InputChip** — la variante de chip de entrada de M3 que representa contenido introducido por el usuario; admite avatar, etiqueta e icono de eliminación simultáneamente.
