# Row

Un widget que organiza a sus hijos en una línea horizontal, constituyendo la columna vertebral de la composición horizontal en los diseños de Flutter.

## ¿Qué es?

`Row` es un contenedor de diseño flexible (flex) que organiza a sus hijos uno al lado del otro a lo largo del eje horizontal. Es uno de los dos componentes de diseño fundamentales en Flutter (junto con `Column`) y se mapea directamente al concepto de CSS Flexbox de un contenedor flexible con dirección de fila. Internamente, `Row` extiende a `Flex` con `direction` establecido en `Axis.horizontal`.

Los hijos de un `Row` se dimensionan primero (se mide su ancho intrínseco) y luego se posicionan a lo largo del eje principal según `mainAxisAlignment`. Si algún hijo necesita ocupar el espacio libre restante, envuélvelo en un widget `Expanded` o `Flexible`. Si el ancho total de todos los hijos excede el espacio disponible y no hay ningún `Expanded` o `Flexible` presente, Flutter mostrará una franja de advertencia de desbordamiento ("overflow") amarilla y negra en tiempo de ejecución.

Material Design 3 utiliza diseños horizontales de manera extensiva; por ejemplo, dentro de las acciones de `AppBar`, los elementos de `BottomNavigationBar`, `ButtonBar` y los espacios principales/finales (leading/trailing) de `ListTile`. Comprender `Row` en profundidad es esencial para construir esos componentes desde cero o personalizarlos.

## Firma del Constructor

```dart
Row({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  List<Widget> children = const <Widget>[],
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `mainAxisAlignment` | `MainAxisAlignment` | `MainAxisAlignment.start` | Cómo se colocan los hijos a lo largo del eje horizontal. |
| `mainAxisSize` | `MainAxisSize` | `MainAxisSize.max` | Si la fila toma todo el ancho disponible (`max`) o solo se ajusta a sus hijos (`min`). |
| `crossAxisAlignment` | `CrossAxisAlignment` | `CrossAxisAlignment.center` | Cómo se alinean verticalmente los hijos dentro de la fila. |
| `textDirection` | `TextDirection?` | heredado | Determina el orden de los hijos (LTR o RTL). Afecta a los valores de alineación `start` y `end`. |
| `verticalDirection` | `VerticalDirection` | `VerticalDirection.down` | Controla el significado de `start` y `end` para el eje transversal. |
| `textBaseline` | `TextBaseline?` | `null` | Requerido cuando `crossAxisAlignment` es `CrossAxisAlignment.baseline`. |
| `children` | `List<Widget>` | `const []` | Los widgets a mostrar dentro de esta fila. |

## Directrices de Uso

- Envuelve a los hijos en `Expanded` para distribuir el espacio horizontal restante proporcionalmente; usa el factor `flex` para controlar las proporciones.
- Evita colocar un contenedor desplazable sin restricciones (como un `ListView`) directamente dentro de un `Row`; esto causará un error de diseño de ancho ilimitado. Usa `Expanded` o proporciona un ancho fijo en su lugar.
- Usa `mainAxisSize: MainAxisSize.min` cuando quieras que la fila ajuste su tamaño al de sus hijos en lugar de ocupar todo el ancho disponible (por ejemplo, dentro de un `Center` o `Card`).
- Al mezclar textos de diferentes tamaños, establece `crossAxisAlignment: CrossAxisAlignment.baseline` y proporciona `textBaseline: TextBaseline.alphabetic` para alinear el texto en la línea de lectura.
- Asegura que los objetivos táctiles para cualquier hijo interactivo (tappable) sean de al menos 48 x 48 dp, como recomiendan las directrices de accesibilidad de Material Design 3.
- Para diseños donde los hijos no quepan todos en una sola línea, usa `Wrap` en lugar de `Row`; ajusta automáticamente los hijos desbordados en una nueva línea.

## Ejemplo de Código

```dart
// A row with a leading icon, expanding text, and a trailing button
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    const Icon(Icons.info_outline),
    const SizedBox(width: 8),
    Expanded(
      child: Text(
        'Distributed across the available space',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ),
    TextButton(
      onPressed: () {},
      child: const Text('Action'),
    ),
  ],
)
```

## Widgets Relacionados

- **`Column`** — la contraparte vertical de `Row`; organiza a los hijos a lo largo del eje vertical.
- **`Expanded`** — envuelve a un hijo de `Row` para que llene el espacio horizontal restante.
- **`Wrap`** — similar a `Row` pero ajusta los hijos desbordados en una nueva línea en lugar de recortarlos o desbordarse.
- **`Flex`** — la superclase tanto de `Row` como de `Column`; úsala cuando necesites una dirección de eje configurable en tiempo de ejecución.
