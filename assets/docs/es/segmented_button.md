# SegmentedButton

Un control de Material Design 3 que agrupa de dos a cinco opciones en una sola fila conectada de botones para elecciones mutuamente excluyentes o de selección múltiple.

## ¿Qué es?

El widget `SegmentedButton<T>` muestra un conjunto de segmentos seleccionables unidos en una única unidad visual. Es el sucesor en Material Design 3 del widget desaprobado `ToggleButtons`, y está diseñado específicamente para permitir a los usuarios elegir entre un número reducido de opciones relacionadas; por ejemplo, cambiar entre vistas de Día/Semana/Mes, seleccionar una talla (S/M/L/XL) o filtrar una lista por categoría.

Cada segmento se describe mediante un `ButtonSegment<T>` que lleva un valor de tipo genérico `T`, un widget de etiqueta opcional y un icono opcional. Los valores actualmente seleccionados se rastrean en un `Set<T>` que mantiene el widget padre. Por defecto, debe haber exactamente un segmento seleccionado en todo momento (modo de selección única). Establecer `multiSelectionEnabled: true` permite que más de un segmento esté activo simultáneamente, y `emptySelectionAllowed: true` permite cero segmentos seleccionados.

En Material Design 3, el segmento seleccionado se distingue visualmente por un contenedor lleno dibujado con el rol de color `secondaryContainer` y un icono de verificación opcional (que se muestra cuando `showSelectedIcon` es `true`). Todos los segmentos comparten el mismo ancho de forma predeterminada, y todo el control tiene un contorno en forma de estadio (píldora) formado por el `OutlinedBorder` de `SegmentedButtonTheme`.

## Firma del Constructor

```dart
SegmentedButton<T>({
  Key? key,
  required List<ButtonSegment<T>> segments,
  required Set<T> selected,
  void Function(Set<T>)? onSelectionChanged,
  bool multiSelectionEnabled = false,
  bool emptySelectionAllowed = false,
  bool showSelectedIcon = true,
  Widget? selectedIcon,
  ButtonStyle? style,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `segments` | `List<ButtonSegment<T>>` | requerido | La lista de segmentos a mostrar. Cada uno tiene un `value`, una etiqueta `label` opcional y un icono `icon` opcional. |
| `selected` | `Set<T>` | requerido | El conjunto de valores de los segmentos seleccionados actualmente. |
| `onSelectionChanged` | `void Function(Set<T>)?` | requerido | Se llama con el conjunto de selección actualizado cuando el usuario toca un segmento. Establézcalo en `null` para deshabilitar. |
| `multiSelectionEnabled` | `bool` | `false` | Cuando es `true`, múltiples segmentos pueden estar activos al mismo tiempo. |
| `emptySelectionAllowed` | `bool` | `false` | Cuando es `true`, el usuario puede deseleccionar todos los segmentos. |
| `showSelectedIcon` | `bool` | `true` | Si se debe mostrar un icono de marca de verificación junto a la etiqueta de los segmentos seleccionados. |
| `selectedIcon` | `Widget?` | icono de verificación | El icono que se muestra para los segmentos seleccionados cuando `showSelectedIcon` es `true`. |
| `style` | `ButtonStyle?` | `null` | Sobrescribe el estilo visual de todos los segmentos (colores, forma, estilo de texto, etc.). |

## Directrices de Uso

- Limite los segmentos a un rango de dos a cinco opciones. Más de cinco segmentos se vuelven amontonados y difíciles de tocar con precisión; use un `DropdownButton` o navegación para conjuntos de opciones más grandes.
- Cada segmento debe contener al menos uno de los atributos `label` o `icon`; un segmento sin ninguno de ellos es invisible. Se prefiere incluir ambos para máxima claridad.
- En el modo de selección única, nunca permita que todos los segmentos se deseleccionen a menos que establezca explícitamente `emptySelectionAllowed: true`. Una selección vacía deja la interfaz de usuario en un estado ambiguo.
- Use `SegmentedButton` para cambiar de tipo de vista (por ejemplo, lista frente a cuadrícula, vistas de calendario) y use `Checkbox` o `FilterChip` para listas de filtrado de selección múltiple, ya que el patrón de chips se adapta mejor a muchas opciones.
- Mantenga las etiquetas de los segmentos cortas (una o dos palabras o un solo icono) para que todo el control se mantenga compacto y legible en tamaños de texto estándar.
- Asegúrese de que el ancho combinado del control proporcione al menos 48 dp de altura por segmento para obtener objetivos táctiles cómodos en dispositivos móviles.

## Ejemplo de Código

```dart
// Single-select view switcher
enum CalendarView { day, week, month }

Set<CalendarView> _selected = {CalendarView.week};

SegmentedButton<CalendarView>(
  segments: const [
    ButtonSegment(
      value: CalendarView.day,
      label: Text('Day'),
      icon: Icon(Icons.calendar_view_day),
    ),
    ButtonSegment(
      value: CalendarView.week,
      label: Text('Week'),
      icon: Icon(Icons.calendar_view_week),
    ),
    ButtonSegment(
      value: CalendarView.month,
      label: Text('Month'),
      icon: Icon(Icons.calendar_view_month),
    ),
  ],
  selected: _selected,
  onSelectionChanged: (Set<CalendarView> newSelection) {
    setState(() => _selected = newSelection);
  },
)
```

## Widgets Relacionados

- **Radio** — utilícelo para listas de selección única mutuamente excluyentes donde todas las opciones deben ser visibles y hay más de cinco opciones.
- **DropdownButton** — utilícelo cuando la lista de opciones sea larga o las opciones cambien dinámicamente; ahorra espacio horizontal.
- **FilterChip** — utilícelo para filtrado de selección múltiple con muchas opciones; los chips pueden pasar a múltiples líneas, a diferencia de `SegmentedButton`.
- **TabBar** — utilícelo para cambiar entre vistas de contenido en un diseño basado en pestañas en lugar de alternar opciones dentro de una página.
