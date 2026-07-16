# Image

Un widget que muestra una imagen rasterizada desde una variedad de fuentes, incluyendo URL de red, recursos locales (assets), búferes de memoria y el sistema de archivos del dispositivo.

## ¿Qué es?

El widget `Image` es la herramienta principal de Flutter para mostrar imágenes de mapa de bits. Admite múltiples fuentes de imágenes a través de constructores con nombre: `Image.network` carga desde una URL, `Image.asset` lee desde el paquete de la aplicación (app bundle), `Image.file` lee desde el sistema de archivos del dispositivo e `Image.memory` decodifica desde una matriz de bytes (byte array). Todos los constructores comparten el mismo conjunto de propiedades de diseño y apariencia.

Flutter utiliza una caché de imágenes (`PaintingBinding.instance.imageCache`) para decodificar y almacenar imágenes en memoria, por lo que la visualización repetida de la misma URL de imagen o recurso no genera costos repetidos de decodificación. Para imágenes de red, `Image.network` proporciona estados de carga y error integrados a través de `loadingBuilder` y `errorBuilder`, lo que te brinda control total sobre la interfaz de usuario de marcador de posición (placeholder) y de error.

Material Design 3 no prescribe un widget `Image` específico, pero define cómo deben comportarse las imágenes dentro de componentes como tarjetas, celdas de lista e imágenes hero — respetando siempre la relación de aspecto, el recorte significativo con `BoxFit.cover` y transiciones de carga suaves.

## Constructor Signature

```dart
// From a network URL
Image.network(
  String src, {
  Key? key,
  double? width,
  double? height,
  BoxFit? fit,
  Alignment alignment = Alignment.center,
  ImageRepeat repeat = ImageRepeat.noRepeat,
  Color? color,
  BlendMode? colorBlendMode,
  bool gaplessPlayback = false,
  Widget Function(BuildContext, Widget, ImageChunkEvent?)? loadingBuilder,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
  String? semanticLabel,
  bool excludeFromSemantics = false,
  FilterQuality filterQuality = FilterQuality.low,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `src` / `image` | `String` / `ImageProvider` | required | La fuente de la imagen (cadena URL para `Image.network`, `ImageProvider` para el constructor base). |
| `width` | `double?` | `null` | Ancho deseado de la caja de la imagen renderizada en píxeles lógicos. |
| `height` | `double?` | `null` | Alto deseado de la caja de la imagen renderizada en píxeles lógicos. |
| `fit` | `BoxFit?` | `null` | Cómo inscribir la imagen en su caja: `cover`, `contain`, `fill`, `fitWidth`, `fitHeight`, `scaleDown`, `none`. |
| `alignment` | `AlignmentGeometry` | `Alignment.center` | Cómo alinear la imagen dentro de sus límites cuando no llena la caja. |
| `repeat` | `ImageRepeat` | `ImageRepeat.noRepeat` | Indica si la imagen se repetirá en mosaico si es más pequeña que su caja. |
| `color` | `Color?` | `null` | Color para mezclar con la imagen utilizando `colorBlendMode`. |
| `colorBlendMode` | `BlendMode?` | `null` | Modo de mezcla aplicado cuando se establece `color` (por ejemplo, `BlendMode.darken`). |
| `loadingBuilder` | `Widget Function(...)?` | `null` | Constructor llamado mientras la imagen se carga; utilízalo para indicadores de progreso o marcadores de posición. |
| `errorBuilder` | `Widget Function(...)?` | `null` | Constructor llamado si la imagen no se puede cargar; proporciona un widget de respaldo. |
| `semanticLabel` | `String?` | `null` | Descripción en texto de la imagen para lectores de pantalla. |
| `filterQuality` | `FilterQuality` | `FilterQuality.low` | Calidad de renderizado: `none`, `low`, `medium`, `high`. Una mayor calidad es más costosa. |

## Usage Guidelines

- Especifica siempre `fit: BoxFit.cover` al mostrar imágenes en contenedores de tamaño fijo (tarjetas, avatares) para garantizar que la imagen llene el espacio sin distorsión.
- Proporciona tanto `loadingBuilder` como `errorBuilder` para imágenes de red, con el fin de manejar conexiones lentas y solicitudes fallidas con elegancia en aplicaciones de producción.
- Utiliza `semanticLabel` para describir el contenido de la imagen a usuarios que dependen de lectores de pantalla; establece `excludeFromSemantics: true` para imágenes puramente decorativas.
- Al mostrar imágenes de red grandes, considera utilizar el paquete `cached_network_image` para un almacenamiento en caché persistente en disco, reduciendo descargas redundantes.
- Para imágenes utilizadas como fondo dentro de un `Container`, prefiere `DecorationImage` dentro de un `BoxDecoration` en lugar de apilar widgets — se integra mejor con el recorte y el radio del borde.
- Evita establecer tanto `width` como `height` de forma independiente sin especificar `fit` — hacerlo puede distorsionar la relación de aspecto de la imagen.

## Code Example

```dart
// Network image with loading placeholder and error fallback
Image.network(
  'https://picsum.photos/400/300',
  width: 400,
  height: 300,
  fit: BoxFit.cover,
  semanticLabel: 'A random landscape photo',
  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return const Center(child: CircularProgressIndicator());
  },
  errorBuilder: (context, error, stackTrace) {
    return const Icon(Icons.broken_image, size: 48);
  },
)
```

## Related Widgets

- **DecorationImage** — muestra una imagen como decoración de fondo de un `Container`; admite `fit`, `alignment` y `colorFilter` dentro de `BoxDecoration`.
- **FadeInImage** — muestra un marcador de posición mientras la imagen de destino se carga y la desvanece al estar lista; una alternativa más simple a un `loadingBuilder` manual.
- **CircleAvatar** — muestra una imagen circular (a través de `backgroundImage`) para fotos de perfil de usuario; maneja el recorte automáticamente.
- **CachedNetworkImage** — widget de terceros (del paquete `cached_network_image`) que almacena en caché las imágenes en el disco para soporte sin conexión.
