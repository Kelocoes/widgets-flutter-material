# Clip

Una familia de widgets que restringe el renderizado de su widget hijo a una forma geométrica específica, que abarca `ClipRRect` (rectángulo redondeado), `ClipOval` (óvalo/círculo) y `ClipPath` (ruta personalizada).

## ¿Qué es?

Flutter proporciona varios widgets de recorte (clip) que utilizan llamadas a `Canvas.clipRect`, `Canvas.clipRRect`, `Canvas.clipPath` o `Canvas.clipOval` para restringir el área pintada de un widget hijo a una forma específica. El contenido que queda fuera del límite del recorte no se renderiza. Esto permite aplicar esquinas redondeadas a imágenes, crear avatares circulares a partir de widgets arbitrarios y diseñar formas completamente personalizadas.

**ClipRRect** recorta su hijo a un rectángulo redondeado definido por un `BorderRadius`. Es el widget de recorte más utilizado y resulta ideal para dar esquinas redondeadas a imágenes, contenedores o cualquier widget sin necesidad de una decoración completa con `BoxDecoration`. **ClipOval** recorta en una forma ovalada inscrita en la caja delimitadora del hijo; cuando el hijo es cuadrado, esto produce un círculo perfecto. **ClipPath** acepta un objeto `CustomClipper<Path>` personalizado, lo que permite cualquier forma de recorte basada en rutas, como polígonos, estrellas, ondas o cualquier otra figura.

Todos los widgets de recorte comparten la propiedad `clipBehavior`, que controla la estrategia de antialiasing y composición utilizada durante el recorte. Las interfaces de usuario sensibles al rendimiento deberían preferir `Clip.hardEdge` cuando no se requiera antialiasing.

## Constructor Signatures

```dart
// Rounded rectangle clip
ClipRRect({
  Key? key,
  BorderRadiusGeometry? borderRadius = BorderRadius.zero,
  CustomClipper<RRect>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

// Oval / circular clip
ClipOval({
  Key? key,
  CustomClipper<Rect>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

// Custom path clip
ClipPath({
  Key? key,
  CustomClipper<Path>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | El widget cuyo renderizado se va a recortar. |
| `borderRadius` | `BorderRadiusGeometry?` | `BorderRadius.zero` | (Solo en ClipRRect) Radios de las esquinas para el recorte del rectángulo redondeado. |
| `clipper` | `CustomClipper<T>?` | `null` | Recortador personalizado opcional que calcula dinámicamente la forma del recorte a partir del tamaño del widget. |
| `clipBehavior` | `Clip` | `Clip.antiAlias` | Calidad del recorte: `hardEdge` (el más rápido), `antiAlias` (bordes suaves), `antiAliasWithSaveLayer` (mejor calidad, el más lento). |

## Usage Guidelines

- Utiliza `ClipRRect` con un `borderRadius` para aplicar esquinas redondeadas a imágenes mostradas en tarjetas o celdas de lista — esto suele ser más simple que envolver un `Image` dentro de un `Container` con `BoxDecoration`.
- Utiliza `ClipOval` cuando desees un widget perfectamente circular a partir de un hijo cuadrado (por ejemplo, fotos de usuario circulares). Para hijos que no sean cuadrados, `ClipOval` produce una elipse.
- Evita usar `clipBehavior: Clip.antiAliasWithSaveLayer` en listas que se reconstruyen con frecuencia o con desplazamiento — es el modo de recorte más costoso y puede provocar caídas de fotogramas (frame drops). Prefiere `Clip.antiAlias` para una buena calidad a un menor costo.
- No utilices `ClipRRect` en widgets que ya manejan su propio recorte (por ejemplo, `CircleAvatar`, que recorta internamente). El recorte redundante desperdicia recursos de renderizado.
- Para formas de recorte animadas (por ejemplo, una animación de revelación), utiliza `ClipPath` con un `CustomClipper` que devuelva un `Path` diferente en cada fotograma, combinado con un `AnimationController`.
- Cuando el recorte se aplique por razones puramente estéticas (esquinas redondeadas en un `Container`), considera usar `BoxDecoration` con `borderRadius` en su lugar — evita la sobrecarga de composición de una capa de recorte.

## Code Example

```dart
// ClipRRect: rounded corners on a network image
ClipRRect(
  borderRadius: BorderRadius.circular(16),
  child: Image.network(
    'https://picsum.photos/300/200',
    width: 300,
    height: 200,
    fit: BoxFit.cover,
  ),
)

// ClipOval: circular clip for a custom widget
ClipOval(
  child: Container(
    width: 80,
    height: 80,
    color: Colors.blue,
    child: const Icon(Icons.person, size: 48, color: Colors.white),
  ),
)

// ClipPath: custom wave-shaped clip
ClipPath(
  clipper: _WaveClipper(),
  child: Container(height: 150, color: Colors.teal),
)
```

## Related Widgets

- **CircleAvatar** — utiliza `ClipOval` internamente; prefiérelo en lugar de un `ClipOval` manual al mostrar avatares de usuario con color e imagen de respaldo.
- **BoxDecoration** — aplicar `borderRadius` a la propiedad `BoxDecoration` de un `Container` logra esquinas redondeadas sin una capa de recorte separada, lo cual es más eficiente.
- **PhysicalModel** — recorta un widget a un rectángulo redondeado o círculo y también pinta una sombra de Material; combina el recorte y la elevación en un solo widget.
- **CustomPaint** — úsalo junto con `ClipPath` cuando la forma del recorte deba dibujarse con gráficos personalizados en lugar de simplemente limitar un hijo existente.
