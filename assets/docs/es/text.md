# Text

Un widget de visualización fundamental que renderiza una cadena de texto con un estilo consistente, siguiendo las pautas de tipografía de Material Design 3.

## ¿Qué es?

El widget `Text` es la forma principal de mostrar texto legible en una aplicación Flutter. Renderiza una cadena utilizando un único `TextStyle`, que se puede definir explícitamente o heredar de un ancestro `DefaultTextStyle`. El widget maneja automáticamente el salto de línea, el desbordamiento y la alineación en función de las restricciones de diseño proporcionadas por su padre.

En Material Design 3, la tipografía juega un papel central en la comunicación de la jerarquía y el significado. El widget `Text` de Flutter funciona de la mano con `ThemeData.textTheme`, que proporciona estilos de texto predefinidos como `displayLarge`, `headlineMedium`, `bodyLarge` y `labelSmall`. El uso de estilos basados en temas garantiza la consistencia visual en toda la aplicación y respeta la configuración de accesibilidad del usuario (por ejemplo, el escalado de fuentes del sistema).

Cuando necesites texto que abarque múltiples estilos dentro de un solo párrafo, utiliza en su lugar `Text.rich` o el widget `RichText`. Para texto que los usuarios puedan copiar, prefiere `SelectableText`.

## Constructor Signature

```dart
Text(
  String data, {
  Key? key,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign? textAlign,
  TextDirection? textDirection,
  Locale? locale,
  bool? softWrap,
  TextOverflow? overflow,
  double? textScaleFactor,
  int? maxLines,
  String? semanticsLabel,
  TextWidthBasis? textWidthBasis,
  TextHeightBehavior? textHeightBehavior,
  Color? selectionColor,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `data` | `String` | required | La cadena de texto a mostrar. |
| `style` | `TextStyle?` | `null` | Tamaño de fuente, color, grosor, decoración, etc. Hereda de `DefaultTextStyle` si es nulo. |
| `textAlign` | `TextAlign?` | `null` | Alineación horizontal: `left`, `right`, `center`, `justify`, `start`, `end`. |
| `overflow` | `TextOverflow?` | `null` | Cómo se maneja el texto desbordado: `clip`, `ellipsis`, `fade`, `visible`. |
| `maxLines` | `int?` | `null` | Cantidad máxima de líneas antes de que se aplique el manejo de desbordamiento. |
| `softWrap` | `bool?` | `true` | Indica si el texto se ajusta en saltos de línea suaves. Establécelo en `false` para texto de una sola línea. |
| `textScaleFactor` | `double?` | valor del sistema | Multiplicador para el tamaño de la fuente, escalándolo en relación con el tamaño de fuente actual del sistema. |
| `semanticsLabel` | `String?` | `null` | Texto alternativo anunciado por los lectores de pantalla en lugar de `data`. |
| `strutStyle` | `StrutStyle?` | `null` | Establece la altura mínima de línea para evitar que el texto aparezca demasiado apretado. |
| `textDirection` | `TextDirection?` | `null` | Dirección de lectura: `ltr` (izquierda a derecha) o `rtl` (derecha a izquierda). Por lo general se infiere de `Locale`. |

## Usage Guidelines

- Prefiere usar los estilos de `Theme.of(context).textTheme` (por ejemplo, `bodyMedium`, `titleLarge`) en lugar de tamaños de fuente fijos para asegurar la consistencia y respetar la configuración de accesibilidad del usuario.
- Establece `overflow: TextOverflow.ellipsis` con `maxLines: 1` para etiquetas de una sola línea en elementos de lista o tarjetas donde el espacio sea limitado.
- Proporciona siempre un `semanticsLabel` cuando el texto mostrado sea una abreviatura, la representación de un icono o no se explique por sí mismo para los usuarios de lectores de pantalla.
- Evita anidar profundamente los widgets `Text` para texto con múltiples estilos — utiliza `Text.rich` con hijos `TextSpan` para mantener el árbol de widgets plano y legible.
- No escribas colores fijos en `TextStyle`; en su lugar, utiliza colores de `Theme.of(context).colorScheme` para garantizar un contraste adecuado tanto en el tema claro como en el oscuro.
- Al mostrar contenido generado por el usuario que pueda ser extenso, especifica siempre `maxLines` y `overflow` para evitar errores de desbordamiento de diseño.

## Code Example

```dart
// Display a headline using the app's Material 3 theme style
Text(
  'Welcome to Flutter',
  style: Theme.of(context).textTheme.headlineMedium,
  textAlign: TextAlign.center,
  overflow: TextOverflow.ellipsis,
  maxLines: 2,
)
```

## Related Widgets

- **RichText** — renderiza texto con múltiples estilos en línea utilizando un árbol de objetos `TextSpan`; utilízalo cuando un solo párrafo necesite un formato mixto.
- **SelectableText** — como `Text` pero permite a los usuarios seleccionar y copiar el contenido; ideal para mostrar datos del usuario, direcciones o códigos.
- **DefaultTextStyle** — widget ancestro que proporciona un `TextStyle` predeterminado heredado por todos los widgets `Text` en su subárbol.
- **TextField** — una entrada de texto editable; utilízalo cuando el usuario necesite escribir texto en lugar de simplemente leerlo.
