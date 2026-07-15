# Container

Un widget de conveniencia que combina pintura, posicionamiento, dimensionamiento y decoración en un único bloque de construcción componible.

## ¿Qué es?

`Container` es uno de los widgets de diseño más versátiles en Flutter. Envuelve a un único hijo y te permite aplicar un conjunto de transformaciones visuales y posicionales —color de fondo, bordes, radio de borde (border radius), sombras, padding, margen y restricciones de tamaño— todo en un solo lugar. Internamente, `Container` compone varios widgets de nivel inferior como `ConstrainedBox`, `DecoratedBox`, `Padding`, `Align` y `Transform`, eligiendo únicamente los que realmente se necesitan según las propiedades que establezcas.

Usa `Container` cuando necesites dar estilo o restringir un único widget. Si solo necesitas espaciado (padding), prefiere el widget `Padding`, que es más ligero. Si solo necesitas un tamaño fijo, prefiere `SizedBox`. Material Design 3 no prescribe un componente específico para `Container`, pero es la herramienta principal para implementar formas de superficie, contornos de tarjetas y fondos decorativos descritos en los sistemas de color y forma de M3.

Debido a que `Container` no tiene parámetros obligatorios, también puede usarse como un marcador de posición rectangular vacío que ocupa espacio en el árbol de diseño, similar a un elemento `<div>` en HTML.

## Firma del Constructor

```dart
Container({
  Key? key,
  AlignmentGeometry? alignment,
  EdgeInsetsGeometry? padding,
  Color? color,
  Decoration? decoration,
  Decoration? foregroundDecoration,
  double? width,
  double? height,
  BoxConstraints? constraints,
  EdgeInsetsGeometry? margin,
  Matrix4? transform,
  AlignmentGeometry? transformAlignment,
  Widget? child,
  Clip clipBehavior = Clip.none,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `alignment` | `AlignmentGeometry?` | `null` | Alinea al hijo dentro del contenedor. No tiene efecto si no hay un hijo. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Espacio vacío dentro de los bordes del contenedor, entre el borde y el hijo. |
| `color` | `Color?` | `null` | Color de relleno de fondo. No se puede establecer junto con `decoration`; coloca el color dentro de `BoxDecoration` en su lugar. |
| `decoration` | `Decoration?` | `null` | Dibuja (pinta) detrás del hijo. Usa `BoxDecoration` para bordes, radio, gradientes y sombras. |
| `foregroundDecoration` | `Decoration?` | `null` | Dibuja (pinta) delante del hijo. |
| `width` | `double?` | `null` | Fuerza al contenedor a tener este ancho. Usa `ConstrainedBox` internamente. |
| `height` | `double?` | `null` | Fuerza al contenedor a tener esta altura. Usa `ConstrainedBox` internamente. |
| `constraints` | `BoxConstraints?` | `null` | Restricciones de ancho y altura mínimas/máximas arbitrarias aplicadas al hijo. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Espacio vacío fuera de la decoración del contenedor, separándolo de sus vecinos. |
| `transform` | `Matrix4?` | `null` | Una matriz de transformación aplicada antes de dibujar el contenedor. |
| `clipBehavior` | `Clip` | `Clip.none` | Controla cómo se recorta el contenido que se desborda de los límites de la decoración. |
| `child` | `Widget?` | `null` | El único widget colocado dentro del contenedor. |

## Directrices de Uso

- No establezcas `color` y `decoration` simultáneamente; esto lanzará un error de aserción en tiempo de ejecución. En su lugar, especifica el color dentro de `BoxDecoration(color: ...)`.
- Para espaciados simples, prefiere `Padding` sobre `Container`; es más ligero y comunica la intención de manera más clara a los miembros del equipo que lean tu código.
- Al aplicar `borderRadius`, establece siempre `clipBehavior` en `Clip.antiAlias` para que el hijo se recorte visualmente a la forma redondeada.
- Sigue las directrices de formas de Material Design 3: usa radios pequeños (4–8 dp) para elementos compactos como chips y campos de texto, radios medianos (12 dp) para tarjetas y radios grandes (16–28 dp) para diálogos y hojas inferiores (bottom sheets).
- Asegura un contraste de color suficiente entre el fondo del contenedor y cualquier texto o icono en su interior, siguiendo WCAG 2.1 AA (relación mínima de 4.5:1 para texto normal).
- En pantallas pequeñas, evita usar valores de `width` predefinidos (hard-coded); usa `constraints` con un `maxWidth` o apóyate en widgets flex padres para mantener tu diseño adaptativo.

## Ejemplo de Código

```dart
// A card-like container with rounded corners, shadow, and padding
Container(
  width: 300,
  padding: const EdgeInsets.all(16),
  margin: const EdgeInsets.symmetric(vertical: 8),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  ),
  child: const Text('Hello, Container!'),
)
```

## Widgets Relacionados

- **`Padding`** — úsalo cuando solo necesites márgenes internos (insets) alrededor de un hijo; evita la sobrecarga de un `Container` completo.
- **`SizedBox`** — úsalo cuando solo necesites fijar el tamaño de un hijo o crear un espaciador en blanco.
- **`DecoratedBox`** — úsalo cuando necesites decoración (fondo, borde, sombra) sin restricciones de tamaño ni padding.
- **`Card`** — un widget de superficie de Material Design 3 que proporciona elevación, tinte de color y esquinas redondeadas de forma predeterminada.
