# Column

Un widget que organiza a sus hijos en una línea vertical, constituyendo la herramienta principal para la composición vertical en los diseños de Flutter.

## ¿Qué es?

`Column` es un contenedor de diseño flexible (flex) que organiza a sus hijos uno encima del otro a lo largo del eje vertical. Es la contraparte vertical de `Row` y, junto con `Row`, constituye el núcleo del sistema de diseño de Flutter inspirado en Flexbox. Internamente, `Column` extiende a `Flex` con `direction` establecido en `Axis.vertical`.

Los hijos de un `Column` se miden primero por su altura intrínseca y luego se posicionan según `mainAxisAlignment`. Si un hijo debe ocupar el espacio vertical restante, envuélvelo en un widget `Expanded` o `Flexible`. Si la altura total de todos los hijos excede el espacio disponible y no hay ningún `Expanded` presente, Flutter muestra una franja de desbordamiento amarilla y negra; considera envolver el `Column` en un `SingleChildScrollView` para hacerlo desplazable.

Las vistas y pantallas de Material Design 3 casi siempre están estructuradas como una composición vertical de superficies, secciones y componentes. `Column` es el widget natural para implementar esa estructura de arriba hacia abajo, desde barras de aplicaciones (app bars) y secciones principales (hero) hasta pies de página (footers) y filas de acciones.

## Firma del Constructor

```dart
Column({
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
| `mainAxisAlignment` | `MainAxisAlignment` | `MainAxisAlignment.start` | Cómo se colocan los hijos a lo largo del eje vertical. |
| `mainAxisSize` | `MainAxisSize` | `MainAxisSize.max` | Si la columna toma toda la altura disponible (`max`) o solo se ajusta a sus hijos (`min`). |
| `crossAxisAlignment` | `CrossAxisAlignment` | `CrossAxisAlignment.center` | Cómo se alinean horizontalmente los hijos dentro de la columna. |
| `textDirection` | `TextDirection?` | heredado | Determina cómo se resuelven los valores de alineación `start` y `end` para la colocación horizontal. |
| `verticalDirection` | `VerticalDirection` | `VerticalDirection.down` | Controla el orden vertical de los hijos (`down` = de arriba hacia abajo, `up` = de abajo hacia arriba). |
| `textBaseline` | `TextBaseline?` | `null` | Requerido cuando `crossAxisAlignment` es `CrossAxisAlignment.baseline`. |
| `children` | `List<Widget>` | `const []` | Los widgets a mostrar dentro de esta columna. |

## Directrices de Uso

- Envuelve los hijos en `Expanded` para llenar el espacio vertical restante proporcionalmente; usa el factor `flex` para controlar las proporciones entre múltiples hijos expandidos.
- Usa `mainAxisSize: MainAxisSize.min` cuando la columna viva dentro de un contenedor desplazable o un `AlertDialog` y deba ajustar su tamaño a su contenido en lugar de estirarse para llenar la pantalla.
- Para hacer desplazable una columna larga, envuélvela en un `SingleChildScrollView` en lugar de usar un `ListView`, el cual es preferible para listas generadas dinámicamente.
- Establece `crossAxisAlignment: CrossAxisAlignment.stretch` para forzar a todos los hijos a llenar el ancho completo de la columna; útil para botones y elementos de lista.
- Evita anidar un `Column` directamente dentro de un espacio vertical sin límites (como otro `Column` o un `ListView` sin altura fija); esto causa errores de diseño. Usa `Flexible` o restringe la columna interna explícitamente.
- Material Design 3 recomienda un espaciado vertical consistente entre las secciones de contenido (típicamente 8 dp, 16 dp o 24 dp). Usa `SizedBox(height: n)` entre los hijos para mantener un espaciado rítmico.

## Ejemplo de Código

```dart
// A profile card laid out vertically
Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    const CircleAvatar(radius: 40, backgroundImage: NetworkImage('...')),
    const SizedBox(height: 12),
    Text('Jane Doe', style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 4),
    Text('Flutter Developer', style: Theme.of(context).textTheme.bodyMedium),
    const SizedBox(height: 16),
    FilledButton(onPressed: () {}, child: const Text('Follow')),
  ],
)
```

## Widgets Relacionados

- **`Row`** — la contraparte horizontal de `Column`; organiza a los hijos uno al lado del otro.
- **`Expanded`** — envuelve a un hijo de `Column` para que llene el espacio vertical restante.
- **`SingleChildScrollView`** — envuelve a un `Column` para hacerlo desplazable cuando el contenido pueda exceder la altura de la pantalla.
- **`Flex`** — la superclase tanto de `Column` como de `Row`; útil cuando la dirección del eje necesita determinarse en tiempo de ejecución.
