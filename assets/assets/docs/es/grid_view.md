# GridView

Una cuadrícula bidimensional de widgets desplazable que organiza los elementos en filas y columnas siguiendo los principios de diseño de Material Design.

## ¿Qué es?

`GridView` es un widget desplazable que organiza a sus hijos en un patrón de cuadrícula. Está construido sobre la infraestructura de `CustomScrollView` y slivers, lo que lo hace eficiente en memoria: solo se mantienen vivos los elementos visibles en pantalla (más un límite de caché configurable). La estructura de la cuadrícula está controlada por un `SliverGridDelegate` que determina cuántas columnas o filas existen y cuánto espacio ocupa cada celda.

`GridView` viene con cuatro constructores nombrados para casos de uso comunes: el constructor por defecto toma una lista fija de hijos; `GridView.builder` genera elementos bajo demanda (ideal para cuadrículas grandes o infinitas); `GridView.count` crea una cuadrícula con un número fijo de columnas en una sola línea; y `GridView.extent` crea una cuadrícula donde cada celda tiene una dimensión máxima en el eje transversal. El delegado de diseño —`SliverGridDelegateWithFixedCrossAxisCount` o `SliverGridDelegateWithMaxCrossAxisExtent`— es la clave para controlar las dimensiones de la cuadrícula.

Material Design 3 utiliza cuadrículas en componentes como galerías de imágenes, catálogos de productos y selectores de iconos. M3 recomienda al menos 8 dp de espacio entre las celdas de la cuadrícula y relaciones de aspecto consistentes para lograr una alineación visual limpia.

## Firma del Constructor

```dart
// Constructor nombrado más comúnmente utilizado
GridView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required SliverGridDelegate gridDelegate,
  required NullableIndexedWidgetBuilder itemBuilder,
  int? itemCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  double? cacheExtent,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `gridDelegate` | `SliverGridDelegate` | requerido | Controla el diseño: número de columnas, espaciado y relación de aspecto de la celda. |
| `scrollDirection` | `Axis` | `Axis.vertical` | La dirección de desplazamiento principal de la cuadrícula. |
| `reverse` | `bool` | `false` | Si se debe desplazar en la dirección opuesta al eje de lectura. |
| `controller` | `ScrollController?` | `null` | Controla y escucha la posición de desplazamiento. |
| `physics` | `ScrollPhysics?` | por defecto de la plataforma | Cómo responde la cuadrícula a los gestos de desplazamiento del usuario. |
| `shrinkWrap` | `bool` | `false` | Si es true, la cuadrícula se dimensiona a sí misma según su contenido. Úsalo con cuidado: desactiva la carga diferida (lazy loading). |
| `padding` | `EdgeInsetsGeometry?` | `null` | Espaciado (padding) alrededor de todo el contenido de la cuadrícula. |
| `itemBuilder` | `NullableIndexedWidgetBuilder` | requerido (builder) | Construye cada elemento de la cuadrícula por índice. |
| `itemCount` | `int?` | `null` | Número total de elementos. Omitir para cuadrículas infinitas. |
| `cacheExtent` | `double?` | `null` | Píxeles más allá del viewport que se pre-construyen para reducir los tirones (jank) al desplazarse. |

**Opciones comunes de `SliverGridDelegate`:**

| Delegado | Parámetros Clave | Descripción |
|---|---|---|
| `SliverGridDelegateWithFixedCrossAxisCount` | `crossAxisCount`, `mainAxisSpacing`, `crossAxisSpacing`, `childAspectRatio` | Número fijo de columnas/filas. |
| `SliverGridDelegateWithMaxCrossAxisExtent` | `maxCrossAxisExtent`, `mainAxisSpacing`, `crossAxisSpacing`, `childAspectRatio` | Cada celda es como máximo de este ancho; el recuento de columnas se adapta al ancho de la pantalla. |

## Directrices de Uso

- Prefiere `GridView.builder` sobre el constructor por defecto para cualquier lista con más de unas pocas docenas de elementos; construye las celdas de forma diferida (lazy) y evita crear todos los widgets por adelantado.
- Usa `SliverGridDelegateWithMaxCrossAxisExtent` en lugar de un recuento de columnas fijo para cuadrículas responsivas que se adapten naturalmente a diferentes anchos de pantalla (por ejemplo, teléfono frente a tableta).
- Nunca establezcas `shrinkWrap: true` dentro de un `ListView` o `Column` externo a menos que la cuadrícula sea muy pequeña; esto obliga a la cuadrícula a medir todos los elementos a la vez, eliminando los beneficios de la carga diferida.
- Sigue las directrices de espaciado de M3: usa al menos 8 dp para `mainAxisSpacing` y `crossAxisSpacing`, y 16 dp para el padding exterior de la cuadrícula.
- Proporciona una `childAspectRatio` consistente que se adapte a tu contenido; las tarjetas de productos suelen usar 3:4 (vertical), mientras que las miniaturas de imágenes usan 1:1 (cuadrado).
- Agrega etiquetas semánticas a los elementos interactivos de la cuadrícula usando `Semantics` o propiedades de widgets como `Tooltip` para que los lectores de pantalla puedan describir cada celda.

## Ejemplo de Código

```dart
// A responsive photo grid that adapts to screen width
GridView.builder(
  padding: const EdgeInsets.all(16),
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 180,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
    childAspectRatio: 1,
  ),
  itemCount: photos.length,
  itemBuilder: (context, index) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(photos[index], fit: BoxFit.cover),
    );
  },
)
```

## Widgets Relacionados

- **`ListView`** — el equivalente unidimensional de `GridView`; úsalo para listas de desplazamiento vertical u horizontal simples.
- **`Wrap`** — similar a una cuadrícula, pero los hijos se ajustan automáticamente sin un número fijo de columnas; preferido para nubes de etiquetas y chips de filtrado.
- **`SliverGrid`** — la versión sliver de `GridView`; úsala dentro de `CustomScrollView` para combinar la cuadrícula con barras de aplicaciones (app bars), cabeceras y otros slivers.
- **`GridTile`** — un widget de conveniencia para agregar una etiqueta de pie de página o encabezado a cada celda en un `GridView`.
