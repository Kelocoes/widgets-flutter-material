# IconButton

Un botón de Material Design que muestra un solo icono y activa una acción al ser tocado, utilizado para interacciones compactas de solo icono.

## ¿Qué es?

El widget `IconButton` representa un icono presionable con un efecto de salpicadura de tinta (ink splash) sobre un fondo transparente. Se utiliza principalmente en las acciones de `AppBar`, barras de herramientas, tarjetas y listas donde el espacio es limitado y el propio icono comunica la acción con suficiente claridad sin una etiqueta de texto. La accesibilidad se mantiene a través de la propiedad `tooltip`, que los lectores de pantalla anuncian cuando el botón recibe el foco.

En Material Design 3, `IconButton` se expandió para admitir cuatro variantes distintas a través de constructores con nombre: **Standard** (por defecto — fondo transparente), **Filled** (`IconButton.filled` — fondo sólido `primary`), **Filled Tonal** (`IconButton.filledTonal` — fondo `secondaryContainer`), y **Outlined** (`IconButton.outlined` — transparente con un borde visible). Estas variantes permiten que los botones de icono tengan diferentes niveles de énfasis visual, de manera similar a cómo `ElevatedButton`, `FilledButton`, `OutlinedButton` y `TextButton` sirven a diferentes niveles de énfasis para botones con etiquetas.

La propiedad `selected` permite un comportamiento de alternancia (toggle) con estado: cuando es `true`, el botón se representa usando el `selectedIcon` (si se proporciona) y adopta un estado lleno/activo visualmente distintivo definido por el estilo de la variante. Esto hace que `IconButton` sea adecuado para alternar opciones como me gusta/marcador/favorito.

## Firma del Constructor

```dart
IconButton({
  Key? key,
  double? iconSize,
  VisualDensity? visualDensity,
  EdgeInsetsGeometry? padding,
  AlignmentGeometry? alignment,
  double? splashRadius,
  Color? color,
  Color? focusColor,
  Color? hoverColor,
  Color? highlightColor,
  Color? splashColor,
  Color? disabledColor,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  FocusNode? focusNode,
  bool autofocus = false,
  String? tooltip,
  bool? enableFeedback,
  BoxConstraints? constraints,
  ButtonStyle? style,
  bool? isSelected,
  Widget? selectedIcon,
  required Widget icon,
})

// Variants: IconButton.filled(...), IconButton.filledTonal(...), IconButton.outlined(...)
// All share the same parameters as the default constructor.
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `icon` | `Widget` | requerido | El widget de icono a mostrar, típicamente `Icon(Icons.someIcon)`. |
| `onPressed` | `VoidCallback?` | requerido | Se llama cuando se toca el botón. Establézcalo en `null` para deshabilitar. |
| `tooltip` | `String?` | `null` | Texto descriptivo que se muestra al mantener presionado y que es leído por los lectores de pantalla. Esencial para la accesibilidad. |
| `iconSize` | `double?` | `24.0` | El tamaño del icono en píxeles lógicos. |
| `color` | `Color?` | `onSurfaceVariant` del tema | El color aplicado al icono cuando está habilitado. |
| `disabledColor` | `Color?` | `onSurface` del tema (38%) | El color del icono cuando el botón está deshabilitado (`onPressed` es `null`). |
| `style` | `ButtonStyle?` | `null` | Sobrescritura completa de `ButtonStyle` para un control preciso de colores, forma y relleno. |
| `isSelected` | `bool?` | `null` | Cuando se proporciona, habilita el comportamiento de alternancia: `true` representa el estado visual seleccionado. |
| `selectedIcon` | `Widget?` | `null` | Icono a mostrar cuando `isSelected` is `true`. Por defecto es `icon` si no está establecido. |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.all(8.0)` | Relleno al rededor del icono dentro del objetivo táctil. |
| `constraints` | `BoxConstraints?` | mín 48x48 dp | Restricciones de tamaño para el botón. El valor por defecto garantiza un objetivo táctil mínimo de 48 dp. |

## Directrices de Uso

- Establece siempre `tooltip` en cada `IconButton`. Sin él, la acción resulta invisible para los lectores de pantalla y para los usuarios que no estén familiarizados con el significado del icono.
- Elija la variante de M3 correcta para el énfasis requerido: use Standard para acciones en barras de herramientas/navegación, Filled para las acciones más destacadas en una tarjeta o diálogo, Filled Tonal para un énfasis secundario, y Outlined para estados de alternancia con borde.
- Use `isSelected` y `selectedIcon` para implementar alternancias con estado (por ejemplo, un botón de favorito que cambie entre un icono de corazón contorneado y otro lleno) en lugar de reconstruir el widget manualmente con diferentes iconos.
- Mantenga el objetivo táctil mínimo de 48 dp. Si reduce el `iconSize` para un diseño compacto, deje las propiedades `constraints` y `padding` en sus valores por defecto para que el objetivo táctil siga siendo accesible.
- Al colocar múltiples botones de icono en una fila (por ejemplo, en un `AppBar`), manténgalos espaciados de manera consistente. El relleno por defecto de 8 dp ya proporciona un espaciado natural entre botones adyacentes.
- Evite usar `IconButton` para acciones que requieran una etiqueta de texto para entenderse. Si el icono por sí solo es ambiguo en el contexto de su aplicación, use un `ElevatedButton.icon` o `TextButton.icon` que incluya una etiqueta.

## Ejemplo de Código

```dart
// Standard icon button in an AppBar
AppBar(
  title: const Text('My App'),
  actions: [
    IconButton(
      icon: const Icon(Icons.share),
      tooltip: 'Share',
      onPressed: () {
        // Handle share
      },
    ),
  ],
)

// Filled toggle icon button (like/unlike)
bool _isLiked = false;

IconButton.filled(
  isSelected: _isLiked,
  icon: const Icon(Icons.favorite_border),
  selectedIcon: const Icon(Icons.favorite),
  tooltip: _isLiked ? 'Unlike' : 'Like',
  onPressed: () {
    setState(() => _isLiked = !_isLiked);
  },
)
```

## Widgets Relacionados

- **ElevatedButton.icon / TextButton.icon** — utilícelo cuando la acción necesite una etiqueta de texto junto al icono para mayor claridad.
- **FloatingActionButton** — utilícelo para la acción única más destacada de toda una pantalla, no para acciones secundarias o de barra de herramientas.
- **PopupMenuButton** — utilícelo cuando al tocar un icono deba mostrarse una lista desplegable con múltiples acciones en lugar de activar una única acción.
- **InkWell / InkResponse** — utilícelo para áreas presionables personalizadas con efectos de tinta cuando ni `IconButton` ni un botón con etiqueta se adapten al diseño.
