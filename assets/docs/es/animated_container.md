# AnimatedContainer

Una versión animada de `Container` que interpola automáticamente sus propiedades cada vez que cambian, permitiendo animaciones implícitas suaves sin necesidad de controladores de animación explícitos.

## ¿Qué es?

`AnimatedContainer` es un widget de **animación implícita** (implicit animation) — escucha los cambios en sus propiedades (tamaño, color, padding, alineación, decoración, etc.) y se anima automáticamente entre los valores antiguos y nuevos durante una `duration` especificada, siguiendo una `curve` determinada. No necesitas administrar un `AnimationController` ni ningún objeto `Tween`; simplemente llama a `setState` con los nuevos valores de las propiedades y la animación se reproducirá automáticamente.

Esto hace que `AnimatedContainer` sea una de las formas más fáciles de agregar movimiento a una interfaz de usuario de Flutter. Los usos comunes incluyen paneles que se expanden/colapsan, transiciones de color, transformaciones de formas y esqueletos de carga (loading skeletons). Es la contraparte animada de `Container` y acepta las mismas propiedades de diseño.

Las animaciones implícitas (la familia `Animated*`) son ideales para transiciones simples y únicas basadas en el estado. Cuando necesites un control total sobre una animación — como repetirla, secuenciar múltiples animaciones o controlarla desde eventos externos — utiliza widgets de animación explícita como `AnimatedBuilder` con un `AnimationController` dedicado.

## Constructor Signature

```dart
AnimatedContainer({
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
  required Duration duration,
  Curve curve = Curves.linear,
  VoidCallback? onEnd,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `duration` | `Duration` | required | El tiempo durante el cual se animarán los cambios de propiedades. |
| `curve` | `Curve` | `Curves.linear` | La curva de suavizado de la animación (por ejemplo, `Curves.easeInOut`, `Curves.bounceOut`). |
| `width` | `double?` | `null` | Ancho de destino; se anima del valor antiguo al nuevo cuando cambia en `setState`. |
| `height` | `double?` | `null` | Alto de destino; se anima del valor antiguo al nuevo cuando cambia en `setState`. |
| `color` | `Color?` | `null` | Color de fondo; se anima entre valores de color. No se puede establecer si `decoration` también está definido. |
| `decoration` | `Decoration?` | `null` | Decoración completa (color, gradiente, borde, radio, sombra); se anima entre valores. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Espaciado interno (padding); anima su cambio de tamaño. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Espaciado externo (margin); anima su cambio de tamaño. |
| `alignment` | `AlignmentGeometry?` | `null` | Alineación del widget hijo dentro del contenedor; anima la posición. |
| `constraints` | `BoxConstraints?` | `null` | Restricciones de ancho y alto mínimo/máximo; se anima entre valores de restricciones. |
| `onEnd` | `VoidCallback?` | `null` | Callback que se invoca cuando se completa una animación; útil para encadenar transiciones. |
| `transform` | `Matrix4?` | `null` | Matriz de transformación 3D; se anima entre valores de transformación. |

## Usage Guidelines

- Debes usar un `StatefulWidget` con `setState` para activar las animaciones de `AnimatedContainer` — simplemente cambiar los valores pasados al widget hace que la animación se reproduzca.
- Utiliza `curve: Curves.easeInOut` para la mayoría de las transiciones de interfaz de usuario; se siente natural para expandir/colapsar y cambios de tamaño. Utiliza `Curves.elasticOut` para efectos lúdicos de rebote.
- No configures tanto `color` como `decoration` simultáneamente — entrarán en conflicto. Si necesitas un gradiente o borde junto con un color, coloca todo dentro de `BoxDecoration`.
- Mantén la `duration` entre `200ms` y `400ms` para la mayoría de las interacciones — un tiempo más corto se siente receptivo, uno más largo se siente deliberado. Evita duraciones superiores a `600ms` para transiciones activadas por el usuario.
- Utiliza `onEnd` para encadenar acciones de seguimiento después de que la animación se complete, como navegar a otra pantalla o activar una segunda animación.
- Para animar la opacidad, utiliza `AnimatedOpacity` en lugar de superponer un `AnimatedContainer` con una transición de canal alfa de color, ya que el widget dedicado es más eficiente.

## Code Example

```dart
// Toggle between expanded and collapsed state on tap
bool _expanded = false;

GestureDetector(
  onTap: () => setState(() => _expanded = !_expanded),
  child: AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
    width: _expanded ? 200.0 : 100.0,
    height: _expanded ? 200.0 : 100.0,
    decoration: BoxDecoration(
      color: _expanded
          ? Theme.of(context).colorScheme.primaryContainer
          : Theme.of(context).colorScheme.surfaceVariant,
      borderRadius: BorderRadius.circular(_expanded ? 24 : 8),
    ),
    child: const Center(child: Text('Tap me')),
  ),
)
```

## Related Widgets

- **Container** — la contraparte no animada; propiedades idénticas pero los cambios se aplican instantáneamente sin animación.
- **AnimatedOpacity** — un widget de animación implícita dedicado a desvanecer widgets; más eficiente que la animación alfa del color.
- **AnimatedPadding** — anima solo la propiedad `padding`, útil cuando solo necesitas animar cambios de espaciado.
- **AnimatedBuilder** — para animaciones explícitas controladas por un controlador donde necesitas un control preciso sobre la temporización y la secuenciación.
