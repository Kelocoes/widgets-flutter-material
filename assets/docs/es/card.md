# Card

Un contenedor de superficie de Material Design 3 que agrupa contenido y acciones relacionadas con una sutil elevación y esquinas redondeadas.

## ¿Qué es?

El widget `Card` representa una "hoja de material" utilizada para agrupar elementos de información relacionados — como el resumen de un artículo, un producto, un contacto o una configuración — en una unidad visualmente distinta y autocontenida. Se renderiza con esquinas redondeadas y una sombra opcional que refleja su elevación sobre la superficie circundante.

Material Design 3 define tres variantes de tarjetas (cards): **Elevated** (elevada, con sombra paralela), **Filled** (rellena, con un color de superficie matizado y sin sombra) y **Outlined** (contorneada, con un borde visible y sin elevación). En Flutter, puedes alternar entre estas variantes ajustando las propiedades `elevation`, `color` y `shape`, o bien utilizando los constructores dedicados `Card.filled` y `Card.outlined` introducidos en versiones posteriores de Flutter.

El widget `Card` en sí mismo es simplemente un contenedor con estilo — no impone ningún diseño a su contenido. Normalmente, colocarás un `Column`, `ListTile` o `Padding` dentro de él para organizar los widgets hijos de la tarjeta. Las tarjetas no deben utilizarse como fondos de uso general; utilízalas para agrupar contenido genuinamente relacionado.

## Constructor Signature

```dart
Card({
  Key? key,
  Color? color,
  Color? shadowColor,
  Color? surfaceTintColor,
  double? elevation,
  ShapeBorder? shape,
  bool borderOnForeground = true,
  EdgeInsetsGeometry? margin,
  Clip? clipBehavior,
  Widget? child,
  bool semanticContainer = true,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | El contenido dentro de la tarjeta. Normalmente un `Column`, `ListTile` o `Padding`. |
| `elevation` | `double?` | `1.0` | Coordenada Z que controla el tamaño de la sombra proyectada. Usa `0` para tarjetas planas. |
| `color` | `Color?` | theme surface | Color de fondo de la tarjeta. |
| `shadowColor` | `Color?` | theme shadow | Color de la sombra de elevación debajo de la tarjeta. |
| `surfaceTintColor` | `Color?` | theme tint | Color de superposición tonal de M3 aplicado sobre `color` según la elevación. |
| `shape` | `ShapeBorder?` | rounded 12 dp | Forma del borde; por defecto es `RoundedRectangleBorder` con un radio de 12 dp según M3. |
| `margin` | `EdgeInsetsGeometry?` | `EdgeInsets.all(4)` | Espacio vacío que rodea a la tarjeta. |
| `clipBehavior` | `Clip?` | `Clip.none` | Indica si se deben recortar los hijos a la forma de la tarjeta. Establécelo en `Clip.antiAlias` cuando uses imágenes. |
| `borderOnForeground` | `bool` | `true` | Indica si se debe pintar el borde delante del hijo. |
| `semanticContainer` | `bool` | `true` | Indica si la semántica de la tarjeta se fusiona en un único nodo contenedor. |

## Usage Guidelines

- Utiliza tarjetas elevadas (elevated) para destacar el contenido sobre la superficie de fondo y llamar la atención; utiliza tarjetas rellenas (filled) para elementos que deban integrarse de manera más sutil en la pantalla.
- Establece siempre `clipBehavior: Clip.antiAlias` cuando el `child` de una tarjeta contenga una imagen que deba recortarse para ajustarse a las esquinas redondeadas de la tarjeta.
- Evita apilar múltiples tarjetas con alta elevación — mantén los valores de elevación bajos (1–3 dp) para tarjetas en listas con el fin de evitar el desorden visual y seguir las pautas de M3.
- Las tarjetas no deben ser interactivas por sí mismas; envuélvelas en un `InkWell` o utiliza un `GestureDetector` si toda la superficie de la tarjeta debe responder a los toques, y asegúrate de que el efecto splash respete la forma de la tarjeta.
- Mantén un contraste suficiente entre el `color` de la tarjeta y el fondo del `Scaffold` subyacente para que la superficie de la tarjeta sea perceptible, especialmente en el tema oscuro.
- No utilices `Card` para fondos de página completa o superficies grandes — está diseñada para unidades de contenido de tamaño pequeño a mediano.

## Code Example

```dart
// A simple card with title and subtitle
Card(
  elevation: 2,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Card Title', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text('Supporting content goes here.'),
      ],
    ),
  ),
)
```

## Related Widgets

- **ListTile** — un widget de fila estructurado que comúnmente se coloca dentro de un `Card` para mostrar un icono, título, subtítulo y un widget al final.
- **InkWell** — agrega un efecto visual de ondas de tinta (ink splash) de Material a cualquier widget; envuelve el hijo de un `Card` con él para que la tarjeta sea interactiva con retroalimentación visual.
- **Container** — una caja de uso más general; utiliza `BoxDecoration` con `Container` cuando necesites un control total sobre la decoración sin la semántica de Material.
- **Surface** (conceptual) — en M3, `Card` es una expresión de una superficie; `Dialog` y `BottomSheet` son otras que siguen las mismas reglas de elevación y color tonal.
