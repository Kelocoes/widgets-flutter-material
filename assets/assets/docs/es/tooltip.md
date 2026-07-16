# Tooltip

Un tooltip (consejo emergente) de Material Design que muestra una etiqueta de texto informativo cuando un widget se mantiene presionado (en dispositivos móviles) o cuando el cursor se sitúa sobre él (en computadoras de escritorio/web).

## ¿Qué es?

`Tooltip` is a wrapper widget que agrega una etiqueta de sugerencia accesible a cualquier widget hijo. Cuando el usuario mantiene presionado (en pantallas táctiles) o pasa el cursor (en computadoras de escritorio y web), aparece una pequeña etiqueta flotante cerca del hijo que muestra el texto en `message`. El tooltip se descarta automáticamente después de un breve retraso o cuando el usuario interactúa en otro lugar.

Más allá de proporcionar ayuda en el contexto, `Tooltip` juega un papel de accesibilidad muy importante: es el mecanismo mediante el cual los lectores de pantalla anuncian el propósito de los botones que solo tienen iconos y controles sin etiquetas. El `IconButton` integrado de Flutter y widgets similares ya se envuelven a sí mismos en un `Tooltip` utilizando el parámetro `tooltip`, pero puedes aplicar `Tooltip` a cualquier widget personalizado.

En Material Design 3, los tooltips utilizan el rol de color `inverseSurface` para un alto contraste contra el fondo de la aplicación, y admiten tanto etiquetas de texto cortas como contenido más enriquecido en `richMessage` a través de un `InlineSpan`. La propiedad `triggerMode` añadida en Flutter 2.5 te permite controlar si el tooltip se activa al tocar (`tap`), mantener presionado (`longPress`) o solo mediante programación (`manual`).

## Firma del Constructor

```dart
Tooltip({
  Key? key,
  String? message,
  InlineSpan? richMessage,
  double? height,
  EdgeInsetsGeometry? padding,
  EdgeInsetsGeometry? margin,
  double? verticalOffset,
  bool? preferBelow,
  bool? excludeFromSemantics,
  Decoration? decoration,
  TextStyle? textStyle,
  TextAlign? textAlign,
  Duration? waitDuration,
  Duration? showDuration,
  Duration? exitDuration,
  bool enableTapToDismiss = true,
  TooltipTriggerMode? triggerMode,
  bool? enableFeedback,
  void Function(bool)? onTriggered,
  Widget? child,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `message` | `String?` | `null` | Etiqueta de texto plano que se muestra en el tooltip (mutuamente excluyente con `richMessage`). |
| `richMessage` | `InlineSpan?` | `null` | Etiqueta de texto enriquecido; úsala cuando necesites estilos o enlaces dentro del tooltip. |
| `preferBelow` | `bool?` | `true` | Indica si el tooltip aparece debajo del widget hijo de forma predeterminada. |
| `verticalOffset` | `double?` | `24.0` | Distancia entre el borde del hijo y la caja del tooltip. |
| `waitDuration` | `Duration?` | `0ms` en móvil, `1500ms` en escritorio | Retraso antes de que aparezca el tooltip tras el gesto de activación. |
| `showDuration` | `Duration?` | `1500ms` | Cuánto tiempo permanece visible el tooltip después de aparecer. |
| `triggerMode` | `TooltipTriggerMode?` | `longPress` | Gesto que activa el tooltip: `tap`, `longPress` o `manual`. |
| `decoration` | `Decoration?` | rectángulo redondeado, inverseSurface | Forma y color de fondo de la caja del tooltip. |
| `textStyle` | `TextStyle?` | theme bodySmall, onInverseSurface | Estilo de texto aplicado a `message`. |
| `excludeFromSemantics` | `bool?` | `false` | Si es `true`, el texto del tooltip se excluye del árbol de accesibilidad. |
| `enableTapToDismiss` | `bool` | `true` | Indica si al tocar la pantalla mientras el tooltip está visible se descarta. |

## Pautas de Uso

- Envuelve los botones que solo contienen iconos con un `Tooltip` para proporcionar una descripción accesible; sin esto, los usuarios de lectores de pantalla solo escucharán "botón" sin ningún contexto.
- Establece `excludeFromSemantics: true` solo cuando el mensaje del tooltip duplique información que ya está disponible en el árbol de semántica (por ejemplo, cuando el hijo ya tiene una etiqueta significativa).
- En computadoras de escritorio y web, establece un `waitDuration` de 500 a 1500 ms para evitar que los tooltips parpadeen debido al movimiento rápido del cursor sobre múltiples elementos interactivos.
- Mantén el texto del `message` corto, de una a cinco palabras. Las explicaciones más largas pertenecen a un diálogo de ayuda o a un enlace de documentación.
- Usa `TooltipTriggerMode.tap` para interfaces móviles donde mantener presionado entraría en conflicto con otros gestos (por ejemplo, listas que admiten la selección mediante pulsación larga).
- No dependas únicamente de los tooltips para transmitir información que sea crítica para completar una tarea; los tooltips son sugerencias complementarias, no el texto principal de la interfaz de usuario.

## Ejemplo de Código

```dart
// Tooltip envolviendo un botón personalizado que solo contiene un icono
Tooltip(
  message: 'Add to favorites',
  preferBelow: false,
  child: IconButton(
    icon: const Icon(Icons.favorite_outline),
    onPressed: () {
      // Toggle favorite
    },
  ),
)
```

## Widgets Relacionados

- **IconButton** — tiene un parámetro `tooltip` incorporado que crea automáticamente un envoltorio `Tooltip`.
- **Semantics** — para anotaciones de accesibilidad más detalladas cuando `Tooltip` por sí solo no es suficiente.
- **HoverRegion** — widget de bajo nivel para detectar eventos de paso del cursor (hover), utilizado internamente por `Tooltip` en computadoras de escritorio.
- **MouseRegion** — habilita la detección de paso del cursor para interacciones de escritorio personalizadas similares al comportamiento del tooltip.
