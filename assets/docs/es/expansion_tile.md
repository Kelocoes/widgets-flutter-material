# ExpansionTile

Una celda de lista (list tile) de Material Design que se expande y colapsa para mostrar u ocultar un conjunto de widgets hijos, implementando un patrón de acordeón.

## ¿Qué es?

`ExpansionTile` combina la cabecera familiar de `ListTile` con un mecanismo animado de expansión y colapso. Cuando el usuario toca la celda, esta alterna entre un estado colapsado (mostrando solo la cabecera) y un estado expandido (revelando la lista de `children` debajo). La animación de expansión/colapso es suave y está impulsada por el `AnimationController` integrado en el widget.

Este widget es una implementación directa en Flutter del patrón de acordeón descrito en Material Design, útil para secciones de preguntas frecuentes (FAQ), paneles de configuración, menús de navegación anidados y cualquier interfaz de usuario donde la revelación progresiva ayude a gestionar la densidad de la información. A diferencia de un `ListTile` simple con un estado de expansión manual, `ExpansionTile` gestiona su propio estado abierto/cerrado internamente (o se puede controlar externamente a través de un `ExpansionTileController`).

Material Design 3 no tiene una especificación de componente dedicada a "ExpansionTile", pero se alinea con el concepto de elementos de lista expandibles descritos en las pautas de navegación y listas. El widget respeta el `ExpansionTileTheme` de la aplicación para un estilo consistente en todas las celdas.

## Constructor Signature

```dart
ExpansionTile({
  Key? key,
  Widget? leading,
  required Widget title,
  Widget? subtitle,
  ValueChanged<bool>? onExpansionChanged,
  List<Widget> children = const [],
  Widget? trailing,
  bool showTrailingIcon = true,
  bool initiallyExpanded = false,
  bool maintainState = false,
  EdgeInsetsGeometry? tilePadding,
  CrossAxisAlignment? expandedCrossAxisAlignment,
  EdgeInsetsGeometry? childrenPadding,
  Color? backgroundColor,
  Color? collapsedBackgroundColor,
  Color? textColor,
  Color? collapsedTextColor,
  Color? iconColor,
  Color? collapsedIconColor,
  ShapeBorder? shape,
  ShapeBorder? collapsedShape,
  Clip? clipBehavior,
  ListTileControlAffinity? controlAffinity,
  ExpansionTileController? controller,
  bool dense = false,
  VisualDensity? visualDensity,
  bool? enableFeedback,
  bool enabled = true,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget` | required | Contenido principal de la cabecera, típicamente un `Text`. |
| `children` | `List<Widget>` | `[]` | Widgets revelados cuando la celda está expandida. |
| `leading` | `Widget?` | `null` | Widget mostrado antes del título (icono, imagen, avatar). |
| `subtitle` | `Widget?` | `null` | Texto secundario debajo del título en la cabecera. |
| `initiallyExpanded` | `bool` | `false` | Indica si la celda comienza en estado expandido. |
| `onExpansionChanged` | `ValueChanged<bool>?` | `null` | Callback que recibe `true` cuando se expande, y `false` cuando se colapsa. |
| `backgroundColor` | `Color?` | `null` | Color de fondo de la celda y del área de los hijos cuando está expandida. |
| `collapsedBackgroundColor` | `Color?` | `null` | Color de fondo de la celda cuando está colapsada. |
| `textColor` | `Color?` | `null` | Color del texto del título cuando está expandida. |
| `collapsedTextColor` | `Color?` | `null` | Color del texto del título cuando está colapsada. |
| `iconColor` | `Color?` | `null` | Color del icono de flecha final cuando está expandida. |
| `childrenPadding` | `EdgeInsetsGeometry?` | `null` | Espaciado interno aplicado alrededor del área de los `children`. |
| `controlAffinity` | `ListTileControlAffinity?` | `platform` | Posición de la flecha de expansión: `leading`, `trailing` o `platform`. |
| `maintainState` | `bool` | `false` | Si es `true`, los hijos permanecen en el árbol cuando se colapsa (preserva el estado). |
| `controller` | `ExpansionTileController?` | `null` | Controlador externo para expandir o colapsar programáticamente la celda. |

## Usage Guidelines

- Utiliza `maintainState: true` si los `children` contienen widgets con estado (por ejemplo, campos de formulario, posiciones de desplazamiento) que no deban restablecerse cuando la celda se colapse.
- Utiliza `ExpansionTileController` para expandir o colapsar programáticamente una celda desde fuera del widget, como desde un botón que expande todas las secciones a la vez.
- Establece `childrenPadding: EdgeInsets.symmetric(horizontal: 16)` para hijos que contengan texto, con el fin de alinearlos con el título de la celda y coincidir con la sangría de M3.
- Evita anidar `ExpansionTile` a más de dos niveles de profundidad — las celdas de expansión profundamente anidadas pueden confundir a los usuarios y sugerir que la arquitectura de la información necesita replantearse.
- Utiliza `onExpansionChanged` para realizar un seguimiento de eventos analíticos o para garantizar que solo una celda de un grupo esté expandida a la vez (implementando un comportamiento de acordeón exclusivo).
- No coloques árboles de widgets grandes o complejos en `children` sin `maintainState: true` — los ciclos repetidos de construcción y eliminación (build/dispose) pueden causar interrupciones visuales (jank) perceptibles.

## Code Example

```dart
// FAQ-style expansion tile
ExpansionTile(
  leading: const Icon(Icons.question_answer),
  title: const Text('What is Flutter?'),
  subtitle: const Text('Tap to learn more'),
  childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  children: const [
    Text(
      'Flutter is Google\'s UI toolkit for building natively compiled '
      'applications for mobile, web, and desktop from a single codebase.',
    ),
  ],
)
```

## Related Widgets

- **ListTile** — el componente base que extiende `ExpansionTile`; utiliza `ListTile` cuando la fila no sea expandible.
- **ExpansionPanelList** — un widget de Material que gestiona un grupo de paneles de expansión exclusivos; solo se puede expandir un panel a la vez.
- **AnimatedCrossFade** — una alternativa de nivel inferior para animaciones personalizadas de expansión/colapso entre dos widgets.
- **Stepper** — otro widget de revelación progresiva de M3; utilízalo cuando las secciones colapsables representen pasos secuenciales.
