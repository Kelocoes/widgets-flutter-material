# Table

Un widget de diseño (layout) que organiza a los widgets hijos en una cuadrícula rígida de filas y columnas, proporcionando un control preciso sobre el ancho de las columnas y la alineación de las celdas.

## ¿Qué es?

El widget `Table` implementa un algoritmo de diseño de tabla similar al de CSS, organizando a los hijos en una cuadrícula fija donde cada celda pertenece a una fila y columna específicas. A diferencia de `DataTable`, que es un componente con estilo de Material, `Table` es un widget de diseño puro de la capa de widgets — no proporciona encabezados, ordenamiento ni estilos visuales de Material. Esto lo hace flexible para mostrar cualquier contenido tabular con control total sobre la apariencia.

En una `Table`, cada fila es un `TableRow`, y cada `TableRow` contiene a una lista de widgets hijos que se asignan a las columnas. Todas las filas deben tener el mismo número de hijos (igual al número de columnas). El ancho de las columnas se puede configurar de forma independiente utilizando las estrategias `FlexColumnWidth`, `FixedColumnWidth`, `FractionColumnWidth`, `IntrinsicColumnWidth` o `MaxColumnWidth`, lo que proporciona un control detallado sobre cómo se dimensiona cada columna.

`Table` es una buena opción para datos que no necesitan los elementos visuales de una tabla de Material (flechas de ordenamiento, casillas de verificación, efectos hover en filas) — por ejemplo, para mostrar un horario simple, una cuadrícula de comparación de precios o un panel de resumen de datos con widgets de celda personalizados.

## Constructor Signature

```dart
Table({
  Key? key,
  List<TableRow> children = const [],
  Map<int, TableColumnWidth>? columnWidths,
  TableColumnWidth defaultColumnWidth = const FlexColumnWidth(),
  TextDirection? textDirection,
  TableBorder? border,
  TableCellVerticalAlignment defaultVerticalAlignment =
      TableCellVerticalAlignment.top,
  TextBaseline? textBaseline,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `children` | `List<TableRow>` | `[]` | Las filas de la tabla; cada `TableRow` contiene una lista de widgets de celda. |
| `columnWidths` | `Map<int, TableColumnWidth>?` | `null` | Estrategias de ancho por columna asignadas por el índice de la columna. |
| `defaultColumnWidth` | `TableColumnWidth` | `FlexColumnWidth()` | Estrategia de ancho aplicada a las columnas no especificadas en `columnWidths`. |
| `border` | `TableBorder?` | `null` | Borde dibujado alrededor de la tabla y entre las celdas. |
| `defaultVerticalAlignment` | `TableCellVerticalAlignment` | `top` | Alineación vertical de las celdas dentro de su fila: `top`, `middle`, `bottom`, `baseline`, `fill`. |
| `textBaseline` | `TextBaseline?` | `null` | Tipo de línea de base utilizada cuando `defaultVerticalAlignment` es `baseline`. |
| `textDirection` | `TextDirection?` | `null` | Dirección de lectura para las columnas de la tabla (afecta al orden de las columnas). |

## Usage Guidelines

- Utiliza `FixedColumnWidth` para columnas con anchos conocidos (como una columna de índice o de icono) y `FlexColumnWidth` para columnas que deban compartir proporcionalmente el espacio restante.
- Agrega `TableBorder.all()` o `TableBorder.symmetric()` para dibujar líneas de cuadrícula visibles; omite `border` para una tabla sin bordes que dependa del espaciado y el color de fondo para la separación visual.
- Envuelve las celdas individuales en un widget `Padding` para el espaciado a nivel de celda — `Table` no proporciona `cellPadding` de forma nativa.
- Para las filas de encabezado, coloca un `TableRow` con texto de encabezado estilizado (negrita, fondo diferente) como primer hijo — envuelve las celdas en un `Container` con `color` para aplicar un fondo de encabezado.
- Si la tabla puede exceder el ancho de la pantalla, envuelve la `Table` en un `SingleChildScrollView` con `scrollDirection: Axis.horizontal`.
- Prefiere `DataTable` cuando necesites encabezados de columna con estilo de Material, indicadores de ordenamiento y casillas de verificación de selección de filas — utiliza `Table` solo cuando necesites un control total del diseño.

## Code Example

```dart
// Simple pricing table with fixed first column and flexible value column
Table(
  border: TableBorder.all(color: Colors.grey.shade300),
  columnWidths: const {
    0: FixedColumnWidth(140),
    1: FlexColumnWidth(),
  },
  children: [
    TableRow(
      decoration: BoxDecoration(color: Colors.grey.shade100),
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text('Plan', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text('Price', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    ),
    const TableRow(children: [
      Padding(padding: EdgeInsets.all(8), child: Text('Basic')),
      Padding(padding: EdgeInsets.all(8), child: Text('\$9 / mo')),
    ]),
    const TableRow(children: [
      Padding(padding: EdgeInsets.all(8), child: Text('Pro')),
      Padding(padding: EdgeInsets.all(8), child: Text('\$29 / mo')),
    ]),
  ],
)
```

## Related Widgets

- **DataTable** — una tabla con estilo de Material 3 con encabezados de columna, indicadores de ordenamiento y selección de filas; utilízala cuando necesites fidelidad visual de M3.
- **GridView** — una alternativa para elementos de tamaño uniforme en una cuadrícula; utilízalo cuando las celdas sean tarjetas de igual tamaño en lugar de datos tabulares mixtos.
- **Row** / **Column** — para diseños simples de dos columnas, un `Row` de widgets `Expanded` suele ser más simple que una `Table`.
