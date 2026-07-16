# BoxDecoration

Una descripción inmutable y componible de cómo pintar una caja rectangular, que admite colores, gradientes, bordes, esquinas redondeadas, sombras e imágenes de fondo.

## ¿Qué es?

`BoxDecoration` no es un widget en sí mismo — es un objeto `Decoration` que se pasa a la propiedad `decoration` de un `Container` (o `AnimatedContainer`). Describe la apariencia visual de la caja del contenedor con gran detalle: un relleno sólido o un `Gradient`, un `BorderRadius` con esquinas redondeadas, un trazo de `Border`, uno o más valores de `BoxShadow`, una imagen de fondo de `DecorationImage` y un `BoxShape` (rectángulo o círculo).

Dado que `BoxDecoration` es inmutable y contiene únicamente datos, es fácil de componer, comparar y animar. El método `BoxDecoration.lerp` de Flutter interpola suavemente entre dos decoraciones, que es la forma en que `AnimatedContainer` anima los cambios de decoración.

`BoxDecoration` es una de las herramientas principales para personalizar la apariencia de widgets en Flutter. Reemplaza la necesidad de muchas declaraciones comunes de fondo al estilo CSS y se utiliza intensamente en diseños de tarjetas personalizadas, superposiciones de botones, encabezados de perfil, marcos de imágenes y cualquier widget en el que desees un estilo visual sin introducir un componente de Material completo.

## Constructor Signature

```dart
BoxDecoration({
  Color? color,
  DecorationImage? image,
  BoxBorder? border,
  BorderRadiusGeometry? borderRadius,
  List<BoxShadow>? boxShadow,
  Gradient? gradient,
  BlendMode? backgroundBlendMode,
  BoxShape shape = BoxShape.rectangle,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `color` | `Color?` | `null` | Color de fondo sólido. No se puede utilizar junto con `gradient`. |
| `gradient` | `Gradient?` | `null` | Relleno degradado: `LinearGradient`, `RadialGradient` o `SweepGradient`. |
| `image` | `DecorationImage?` | `null` | Imagen de fondo pintada dentro de la caja; admite `fit`, `alignment` y `colorFilter`. |
| `border` | `BoxBorder?` | `null` | Un `Border` pintado a lo largo de los bordes de la caja. |
| `borderRadius` | `BorderRadiusGeometry?` | `null` | Esquinas redondeadas para la caja. Solo es válido cuando `shape` is `BoxShape.rectangle`. |
| `boxShadow` | `List<BoxShadow>?` | `null` | Lista de sombras pintadas detrás de la caja. Cada sombra tiene color, radio de desenfoque (blur radius) y desplazamiento (offset). |
| `shape` | `BoxShape` | `BoxShape.rectangle` | `rectangle` (admite `borderRadius`) o `circle` (recorta a un círculo perfecto, ignora `borderRadius`). |
| `backgroundBlendMode` | `BlendMode?` | `null` | Modo de mezcla aplicado al componer `color` o `gradient` con la `image`. |

## Usage Guidelines

- No configures tanto `color` como `gradient` — son mutuamente excluyentes. Utiliza `gradient` cuando necesites un relleno degradado y `color` para un relleno sólido.
- Configurar `shape: BoxShape.circle` hace que la caja sea circular e ignora `borderRadius` — utilízalo para marcos de perfil circulares sin necesidad de usar `ClipOval`.
- Al usar `DecorationImage`, establece `fit: BoxFit.cover` para asegurar que la imagen llene el contenedor sin distorsión; combínalo con `borderRadius` para crear marcos de imágenes redondeados.
- Proporciona valores significativos de `boxShadow` para transmitir elevación en componentes personalizados: un radio de dispersión (spread radius) de `0`, un radio de desenfoque (blur radius) de `8` y una sombra negra semitransparente ofrecen una sombra natural similar a la de Material.
- `BoxDecoration` se pasa a la propiedad `decoration` de un `Container` — no a `color`. Si configuras tanto `Container(color: ...)` como `Container(decoration: BoxDecoration(color: ...))`, Flutter lanzará un error de aserción.
- Para animar un `BoxDecoration` (por ejemplo, cambiando el radio del borde o el color), utiliza `AnimatedContainer` con un nuevo valor de `BoxDecoration` — el framework interpolará entre ellos usando `BoxDecoration.lerp`.

## Code Example

```dart
// A styled card-like container with gradient, rounded corners, and shadow
Container(
  width: 300,
  height: 150,
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xFF6750A4), Color(0xFF9C7CB8)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: const [
      BoxShadow(
        color: Color(0x446750A4),
        blurRadius: 12,
        offset: Offset(0, 6),
      ),
    ],
    border: Border.all(color: Colors.white24, width: 1),
  ),
  child: const Center(
    child: Text('Hello', style: TextStyle(color: Colors.white, fontSize: 24)),
  ),
)
```

## Related Widgets

- **Container** — el widget que consume `BoxDecoration` a través de su propiedad `decoration`; el anfitrión principal para estilos de caja personalizados.
- **AnimatedContainer** — anima automáticamente los cambios a un `BoxDecoration` utilizando `BoxDecoration.lerp` para transiciones suaves.
- **DecoratedBox** — una alternativa más ligera a `Container` que aplica una `Decoration` sin proporcionar espaciado (padding), dimensionamiento o alineación.
- **ClipRRect** — úsalo junto con `BoxDecoration` cuando necesites que los hijos de un contenedor decorado también se recorten a las esquinas redondeadas.
