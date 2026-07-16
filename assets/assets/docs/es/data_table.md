# DataTable

Un widget de Material Design para mostrar datos estructurados en una tabla ordenable con filas y columnas etiquetadas.

## ¿Qué es?

`DataTable` renderiza una tabla con estilo de Material similar al HTML, con una fila de cabecera y cualquier cantidad de filas de datos. Cada columna está definida por un objeto `DataColumn` (que especifica una etiqueta y un callback de ordenamiento opcional), y cada fila está definida por un objeto `DataRow` que contiene widgets `DataCell` para el valor de cada columna. El widget maneja automáticamente la alineación, el espaciado y la tipografía prescritos por la especificación de Material Design para tablas de datos.

Las pautas de tablas de datos de Material Design 3 especifican que las tablas deben usarse para presentar conjuntos de datos comparables y estructurados — datos financieros, analíticas o paneles de administración — donde los usuarios necesitan escanear valores a lo largo de filas y columnas. M3 recomienda alturas de fila generosas para mayor legibilidad, encabezados de columna claros con indicadores de ordenamiento y selección opcional a nivel de fila mediante casillas de verificación (checkboxes).

`DataTable` maneja los indicadores de ordenamiento (un icono de flecha en el encabezado de la columna ordenada) y las casillas de verificación de selección de filas, pero no gestiona el estado de ordenamiento internamente — debes actualizar `sortColumnIndex` y `sortAscending` en un `StatefulWidget` cuando el usuario toca el encabezado de una columna. Para conjuntos de datos grandes, envuelve `DataTable` en un `SingleChildScrollView` o considera `PaginatedDataTable` para obtener paginación integrada.

## Constructor Signature

```dart
DataTable({
  Key? key,
  required List<DataColumn> columns,
  int? sortColumnIndex,
  bool sortAscending = true,
  ValueSetter<bool?>? onSelectAll,
  MaterialStateProperty<Color?>? dataRowColor,
  double? dataRowMinHeight,
  double? dataRowMaxHeight,
  TextStyle? dataTextStyle,
  MaterialStateProperty<Color?>? headingRowColor,
  double? headingRowHeight,
  TextStyle? headingTextStyle,
  double? horizontalMargin,
  double? columnSpacing,
  bool showCheckboxColumn = true,
  bool showBottomBorder = false,
  double? dividerThickness,
  required List<DataRow> rows,
  double? checkboxHorizontalMargin,
  TableBorder? border,
  Clip clipBehavior = Clip.none,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `columns` | `List<DataColumn>` | required | Definiciones de columnas; cada una tiene un widget `label` y un callback `onSort` opcional. |
| `rows` | `List<DataRow>` | required | Datos de las filas; cada una tiene una lista de widgets `DataCell` y un callback `onSelectChanged` opcional. |
| `sortColumnIndex` | `int?` | `null` | Índice de la columna actualmente ordenada; muestra una flecha de ordenamiento en el encabezado de esa columna. |
| `sortAscending` | `bool` | `true` | Dirección del indicador de ordenamiento: ascendente o descendente. |
| `headingRowColor` | `MaterialStateProperty<Color?>?` | `null` | Color de fondo de la fila de encabezados; admite estados como hover (pasar el cursor) o pressed (presionado). |
| `dataRowColor` | `MaterialStateProperty<Color?>?` | `null` | Color de fondo de las filas de datos; admite el estado seleccionado. |
| `columnSpacing` | `double?` | `56.0` | Espacio horizontal mínimo entre columnas. |
| `horizontalMargin` | `double?` | `24.0` | Margen izquierdo y derecho entre el borde de la tabla y la primera/última columna. |
| `headingRowHeight` | `double?` | `56.0` | Altura de la fila de encabezados. |
| `dataRowMinHeight` | `double?` | `48.0` | Altura mínima de las filas de datos. |
| `showCheckboxColumn` | `bool` | `true` | Indica si se debe mostrar una columna inicial con casillas de verificación para la selección de filas. |
| `dividerThickness` | `double?` | `1.0` | Grosor de los divisores horizontales entre filas. |

## Usage Guidelines

- Envuelve `DataTable` en un `SingleChildScrollView` con `scrollDirection: Axis.horizontal` para manejar tablas que excedan el ancho de la pantalla, algo común en dispositivos móviles.
- Gestiona el estado de ordenamiento externamente: cuando se llame al callback `onSort` de un `DataColumn`, actualiza tanto `sortColumnIndex` como `sortAscending` en tu estado, y luego vuelve a ordenar la lista de `rows`.
- Establece `showCheckboxColumn: false` si no se necesita la selección de filas — esto recupera el ancho de la columna izquierda y reduce el desorden visual.
- Utiliza `DataRow.byIndex` con `color: MaterialStateProperty.resolveWith(...)` para aplicar colores de fondo alternados a las filas y mejorar la legibilidad.
- Para conjuntos de datos muy grandes, utiliza `PaginatedDataTable` (que envuelve a `DataTable`) para evitar renderizar cientos de filas a la vez, lo que degradaría el rendimiento.
- Asegúrate de que las etiquetas de los encabezados de columna (dentro de `DataColumn`) utilicen títulos claros y concisos (1–2 palabras) y proporciona `onSort` para todas las columnas ordenables para que los usuarios sepan qué columnas son interactivas.

## Code Example

```dart
// Simple two-column data table with sort support
DataTable(
  sortColumnIndex: 0,
  sortAscending: true,
  columns: const [
    DataColumn(label: Text('Name')),
    DataColumn(label: Text('Score'), numeric: true),
  ],
  rows: const [
    DataRow(cells: [
      DataCell(Text('Alice')),
      DataCell(Text('95')),
    ]),
    DataRow(cells: [
      DataCell(Text('Bob')),
      DataCell(Text('87')),
    ]),
  ],
)
```

## Related Widgets

- **PaginatedDataTable** — envuelve `DataTable` con controles de navegación de páginas integrados; utilízalo para conjuntos de datos grandes.
- **Table** — un widget de diseño de nivel inferior sin estilos de Material; utilízalo cuando necesites un control preciso sobre el ancho de las columnas sin la apariencia de tabla de M3.
- **ListView** — una alternativa a las tablas para listas largas de elementos uniformes donde la alineación de las columnas no es crítica.
- **SingleChildScrollView** — envuelve `DataTable` en este widget para que las tablas anchas se puedan desplazar horizontalmente en pantallas pequeñas.
