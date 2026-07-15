# Icon

Un widget de glifo visual que renderiza un solo símbolo de un conjunto de fuentes de iconos, alinado con los principios de iconografía de Material Design 3.

## ¿Qué es?

El widget `Icon` dibuja un único icono a partir de una fuente `IconData`, más comúnmente la clase incorporada `Icons` que proporciona más de 1,000 iconos de Material Design. Internamente, cada icono es un carácter de texto de una fuente de iconos especial, lo que significa que se escala de forma nítida en cualquier resolución — sin necesidad de archivos de imagen (assets).

En Material Design 3, los iconos se utilizan para comunicar acciones, estados y elementos de navegación de una manera compacta y universalmente comprensible. La especificación distingue entre los estilos de iconos rellenos (filled) y contorneados (outlined) para transmitir estados (por ejemplo, un marcador de páginas relleno frente a uno contorneado para indicar selección). Flutter admite esto a través de diferentes constantes `IconData` en la clase `Icons` (por ejemplo, `Icons.bookmark` frente a `Icons.bookmark_border`).

Ten en cuenta que `Icon` es un widget no interactivo. Si necesitas un icono en el que se pueda hacer clic, envuélvelo en un `IconButton` o utiliza un `GestureDetector`. El widget hereda su tamaño y color predeterminados del ancestro `IconTheme` más cercano en el árbol de widgets.

## Constructor Signature

```dart
Icon(
  IconData? icon, {
  Key? key,
  double? size,
  double? fill,
  double? weight,
  double? grade,
  double? opticalSize,
  Color? color,
  List<Shadow>? shadows,
  String? semanticLabel,
  TextDirection? textDirection,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `icon` | `IconData?` | required | El glifo del icono a mostrar (por ejemplo, `Icons.home`, `Icons.star`). |
| `size` | `double?` | `24.0` | Ancho y alto del icono en píxeles lógicos. |
| `color` | `Color?` | heredado | El color con el que pintar el icono. Recurre a `IconTheme.of(context).color`. |
| `fill` | `double?` | `null` | Para fuentes variables: `0.0` = contorneado, `1.0` = relleno. |
| `weight` | `double?` | `null` | Grosor del trazo del glifo del icono (100–700). |
| `grade` | `double?` | `null` | Ajuste fino del énfasis del icono (-25–200). Afecta al grosor visual sin cambiar el tamaño. |
| `opticalSize` | `double?` | `null` | Tamaño óptico en dp (20–48). Ajusta el nivel de detalle para que coincida con el tamaño del texto. |
| `semanticLabel` | `String?` | `null` | Descripción anunciada por las herramientas de accesibilidad en lugar de un icono visual. |
| `shadows` | `List<Shadow>?` | `null` | Sombras que se pintarán debajo del icono. |

## Usage Guidelines

- Proporciona siempre un `semanticLabel` cuando un icono transmita un significado que no esté acompañado por una etiqueta de texto visible, para que los lectores de pantalla puedan describirlo a usuarios con discapacidad visual.
- Utiliza `IconTheme` en el nivel superior del árbol de widgets para establecer un tamaño y color de icono consistentes en un grupo de iconos, en lugar de configurar `size` y `color` en cada icono individual.
- Sigue las pautas de M3: utiliza las variantes de iconos rellenos (por ejemplo, `Icons.home`) para los estados seleccionados/activos y las variantes contorneadas (por ejemplo, `Icons.home_outlined`) para los estados no seleccionados, especialmente en `NavigationBar` and `NavigationRail`.
- Evita hacer que el `Icon` en sí sea interactivo — utiliza `IconButton` para obtener una retroalimentación de ondas de tinta (ink splash) adecuada, espaciado para el área de contacto y semántica de accesibilidad para las acciones de toque.
- No escribas valores de `color` fijos en el código; haz referencia a `Theme.of(context).colorScheme` para mantener la consistencia de los iconos en los temas claro y oscuro.

## Code Example

```dart
// Icon that adapts to the theme's primary color
Icon(
  Icons.favorite,
  size: 32.0,
  color: Theme.of(context).colorScheme.primary,
  semanticLabel: 'Favorite',
)
```

## Related Widgets

- **IconButton** — envuelve `Icon` en un botón interactivo con efecto splash y área de contacto estándar; es la elección correcta para iconos interactivos.
- **ImageIcon** — muestra un icono a partir de un `ImageProvider` (por ejemplo, un archivo PNG); utilízalo cuando el símbolo no esté disponible en la fuente de iconos de Material.
- **IconTheme** — widget ancestro que proporciona configuraciones predeterminadas de `size`, `color` y variables de fuente para todos los widgets `Icon` descendientes.
