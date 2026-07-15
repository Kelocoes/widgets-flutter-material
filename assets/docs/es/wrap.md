# Wrap

Un widget de diseño que muestra a sus hijos en múltiples líneas (runs), ajustándolos automáticamente a una nueva línea cuando se agota el espacio.

## ¿Qué es?

`Wrap` es un widget de diseño similar a flex que coloca a los hijos a lo largo de un eje principal (horizontal por defecto) e inicia una nueva línea (run) —una nueva fila o columna— cuando el espacio restante en la línea actual no puede contener al siguiente hijo. Esto hace de `Wrap` la elección ideal para listas adaptativas de etiquetas (tags), grupos de chips de filtrado, filas de botones de acción y cualquier diseño donde el número de elementos sea variable o el ancho disponible sea impredecible.

Unlike `Row`, que se desborda cuando los hijos son demasiado anchos, `Wrap` maneja con elegancia el desbordamiento reorganizando a los hijos en líneas adicionales. Cada línea se alinea de forma independiente, y las líneas mismas se distribuyen según `runAlignment`. El widget `Wrap` respeta la dirección del texto (LTR/RTL) al organizar a los hijos horizontalmente.

Material Design 3 utiliza diseños envueltos (wrapping layouts) en componentes como grupos de Filter Chips e Input Chips, donde un conjunto de chips seleccionado por el usuario debe fluir de forma natural a través de diferentes anchos de pantalla. El widget `Wrap` es la primitiva natural de Flutter para implementar estos patrones de M3.

## Firma del Constructor

```dart
Wrap({
  Key? key,
  Axis direction = Axis.horizontal,
  WrapAlignment alignment = WrapAlignment.start,
  double spacing = 0.0,
  WrapAlignment runAlignment = WrapAlignment.start,
  double runSpacing = 0.0,
  WrapCrossAlignment crossAxisAlignment = WrapCrossAlignment.start,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  Clip clipBehavior = Clip.none,
  List<Widget> children = const <Widget>[],
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `direction` | `Axis` | `Axis.horizontal` | El eje principal a lo largo del cual se colocan los hijos antes de ajustarse (wrap). |
| `alignment` | `WrapAlignment` | `WrapAlignment.start` | Cómo se alinean los hijos dentro de una sola línea a lo largo del eje principal. |
| `spacing` | `double` | `0.0` | Espacio entre los hijos dentro de la misma línea, a lo largo del eje principal. |
| `runAlignment` | `WrapAlignment` | `WrapAlignment.start` | Cómo se alinean las líneas mismas a lo largo del eje transversal. |
| `runSpacing` | `double` | `0.0` | Espacio entre líneas consecutivas, a lo largo del eje transversal. |
| `crossAxisAlignment` | `WrapCrossAlignment` | `WrapCrossAlignment.start` | Cómo se alinean los hijos dentro de una línea en la dirección del eje transversal. |
| `textDirection` | `TextDirection?` | heredado | Determina si los hijos fluyen de izquierda a derecha o de derecha a izquierda. |
| `clipBehavior` | `Clip` | `Clip.none` | Si se recortan los hijos que desbordan los límites del wrap. |
| `children` | `List<Widget>` | `const []` | Los widgets a organizar en líneas de ajuste (wrapping runs). |

## Directrices de Uso

- Usa `Wrap` en lugar de `Row` cuando se desconozca el número de hijos en el momento de la construcción o el ancho de la pantalla no pueda albergar a todos los hijos en una sola línea.
- Establece `spacing` y `runSpacing` de manera consistente (por ejemplo, 8 dp) para crear una apariencia visualmente uniforme similar a una cuadrícula, como recomiendan las directrices de grupos de chips de M3.
- Para grupos de chips de filtrado o de entrada, cada chip debe tener un objetivo táctil mínimo de entre 32 dp de altura (M3 compacto) y 48 dp (M3 completo), además de suficiente espaciado horizontal.
- Evita colocar `Wrap` dentro de un ancho sin restricciones (por ejemplo, un `Row` sin `Expanded`); necesita restricciones delimitadas para calcular cuándo iniciar nuevas líneas.
- Usa `direction: Axis.vertical` cuando quieras que los hijos fluyan hacia abajo primero y comiencen nuevas columnas cuando la altura se complete; útil para diseños de etiquetas en múltiples columnas en pantallas anchas.

## Ejemplo de Código

```dart
// A group of selectable filter chips that wraps across lines
Wrap(
  spacing: 8,
  runSpacing: 8,
  children: [
    'Flutter',
    'Dart',
    'Material 3',
    'Widgets',
    'Layout',
    'Animation',
  ].map((label) => FilterChip(
    label: Text(label),
    selected: false,
    onSelected: (_) {},
  )).toList(),
)
```

## Widgets Relacionados

- **`Row`** — úsalo cuando sepas que todos los hijos caben en una sola línea y necesites un control de alineación detallado.
- **`GridView`** — úsalo cuando los hijos tengan tamaños uniformes y desees una cuadrícula estructurada con un número fijo de columnas.
- **`Flow`** — una alternativa de nivel inferior a `Wrap` con un `FlowDelegate` personalizado para diseños fluidos más complejos.
- **`FilterChip`** / **`InputChip`** — hijos comunes de un `Wrap` en interfaces de Material Design 3.
