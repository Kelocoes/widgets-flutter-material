# Padding

Un widget que introduce márgenes (insets) en su hijo según el padding indicado, creando un espacio de respiro en tus diseños.

## ¿Qué es?

`Padding` es un widget de diseño dedicado que aplica un espacio vacío alrededor de un único widget hijo utilizando un valor `EdgeInsetsGeometry`. Aunque `Container` también tiene una propiedad `padding`, se prefiere usar el widget `Padding` independiente cuando el espaciado es la única transformación que necesitas; es más ligero, más legible y comunica claramente su propósito a otros desarrolladores.

La cantidad de espacio se especifica con la clase `EdgeInsets`, la cual admite un espaciado uniforme en todos los lados, espaciado simétrico para los ejes horizontal y vertical, o control por cada lado. Flutter resuelve los valores de padding en el momento del diseño después de tener en cuenta la dirección del texto (LTR frente a RTL), por lo que usar variantes direccionales como `EdgeInsetsDirectional` garantiza el comportamiento correcto para aplicaciones internacionales.

En Material Design 3, un padding adecuado es fundamental para establecer la jerarquía visual y el tamaño del objetivo táctil. M3 recomienda una altura de objetivo táctil mínima de 48 dp y generalmente aconseja al menos 16 dp de margen horizontal desde los bordes de la pantalla para la mayoría de las áreas de contenido.

## Firma del Constructor

```dart
Padding({
  Key? key,
  required EdgeInsetsGeometry padding,
  Widget? child,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `padding` | `EdgeInsetsGeometry` | requerido | Los márgenes (insets) a aplicar alrededor del hijo. No puede ser negativo. |
| `child` | `Widget?` | `null` | El widget a insertar. Si es null, el widget ocupa el área de padding dada como espacio vacío. |

**Constructores comunes de `EdgeInsets`:**

| Constructor | Descripción |
|---|---|
| `EdgeInsets.all(value)` | Aplica el mismo margen a los cuatro lados. |
| `EdgeInsets.symmetric(vertical, horizontal)` | Márgenes diferentes para los ejes vertical (superior/inferior) y horizontal (izquierdo/derecho). |
| `EdgeInsets.only(left, top, right, bottom)` | Control individual para cada lado; los lados no especificados tienen un valor predeterminado de 0. |
| `EdgeInsets.fromLTRB(left, top, right, bottom)` | Abreviatura posicional para los cuatro lados. |

## Directrices de Uso

- Prefiere `Padding` sobre `Container` cuando el espaciado sea lo único que necesites; esto evita construir widgets internos innecesarios.
- Usa siempre `EdgeInsetsDirectional` (or `EdgeInsets.symmetric`) para aplicaciones que deban soportar idiomas de derecha a izquierda; las variantes direccionales invierten `start` y `end` automáticamente.
- Sigue las directrices de espaciado de M3: usa 16 dp de padding horizontal para áreas de contenido estándar, 24 dp para diálogos y 8 dp entre elementos en línea como el contenido de los elementos de una lista.
- Nunca uses padding negativo; Flutter lanzará una aserción. Usa `Transform.translate` o un `Stack` con posicionamiento negativo si necesitas efectos de superposición.
- Cuando `Padding` no tiene hijo, crea un espaciador invisible. Prefiere `SizedBox` para espacios en blanco porque es más explícito sobre su intención.

## Ejemplo de Código

```dart
// Adding consistent padding around a text label
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  child: Text(
    'Material Design 3 recommends 16 dp horizontal margins.',
    style: Theme.of(context).textTheme.bodyMedium,
  ),
)
```

## Widgets Relacionados

- **`Container`** — úsalo cuando necesites padding combinado con decoración, restricciones de tamaño o alineación en un solo widget.
- **`SizedBox`** — úsalo para espacios en blanco de tamaño fijo entre widgets en lugar de un `Padding` sin hijo.
- **`EdgeInsets`** — la clase utilizada para especificar valores de padding; también se utiliza en `Container`, `ListTile`, `Card` y muchos otros widgets de Material.
- **`SliverPadding`** — el equivalente sliver de `Padding`, utilizado dentro de `CustomScrollView` para agregar márgenes (insets) alrededor de los hijos sliver.
