# FloatingActionButton

Un botón de Material Design que flota sobre el contenido de la pantalla para representar la acción única más destacada de una página.

## ¿Qué es?

El `FloatingActionButton` (FAB) es un botón circular o extendido que se sitúa sobre el contenido principal de la interfaz de usuario, típicamente anclado en la esquina inferior derecha de un `Scaffold`. Está reservado para la acción que es más importante y de uso más frecuente en la pantalla actual, como componer un nuevo mensaje, agregar un elemento o iniciar una grabación. Debido a su prominencia visual (flota con una sombra de elevación), nunca debe usarse para acciones genéricas o de baja prioridad.

En Material Design 3, el FAB viene en cuatro variantes: **Small** (`FloatingActionButton.small`), **Standard** (`FloatingActionButton`), **Large** (`FloatingActionButton.large`), y **Extended** (`FloatingActionButton.extended`). Cada uno ocupa una cantidad diferente de espacio visual. El FAB extendido (Extended FAB), que incluye una etiqueta de texto junto al icono, se prefiere sobre la forma circular estándar cuando hay espacio horizontal disponible, ya que la etiqueta proporciona contexto adicional sin depender de un tooltip.

Los FAB de M3 utilizan los roles `ColorScheme.primaryContainer` y `ColorScheme.onPrimaryContainer` por defecto, lo que les da una apariencia distintiva que se diferencia claramente de los botones normales. La forma predeterminada es un rectángulo redondeado (con un radio de esquina grande) en lugar de un círculo perfecto, reflejando el lenguaje de diseño de M3.

## Firma del Constructor

```dart
// Standard FAB
FloatingActionButton({
  Key? key,
  Widget? child,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag = const _DefaultHeroTag(),
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  bool mini = false,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  bool? enableFeedback,
  bool isExtended = false,
})

// Extended FAB
FloatingActionButton.extended({
  Key? key,
  required VoidCallback? onPressed,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  required Widget label,
  Widget? icon,
  double? elevation,
  ShapeBorder? shape,
  bool isExtended = true,
  // ... other shared parameters
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `onPressed` | `VoidCallback?` | requerido | Función de devolución de llamada cuando se toca el FAB. Establézcalo en `null` para deshabilitar (no recomendado; en su lugar, ocúltelo). |
| `child` | `Widget?` | `null` | El widget de icono que se muestra dentro del FAB (generalmente un `Icon`). |
| `tooltip` | `String?` | `null` | Texto que se muestra al mantener presionado, esencial para la accesibilidad en FABs que solo tienen icono. |
| `backgroundColor` | `Color?` | `ColorScheme.primaryContainer` | El color de llenado del FAB. |
| `foregroundColor` | `Color?` | `ColorScheme.onPrimaryContainer` | Color para el icono y el texto de la etiqueta. |
| `elevation` | `double?` | `6.0` | Profundidad de la sombra cuando el FAB no está enfocado ni se pasa el cursor sobre él. |
| `highlightElevation` | `double?` | `12.0` | Profundidad de la sombra cuando se presiona el FAB. |
| `shape` | `ShapeBorder?` | `RoundedRectangleBorder(...)` | La forma del borde del FAB. En M3, el valor por defecto es un rectángulo redondeado de radio grande. |
| `mini` | `bool` | `false` | Cuando es `true`, representa un FAB más pequeño de 40x40 dp (obsoleto; prefiera `FloatingActionButton.small`). |
| `heroTag` | `Object?` | etiqueta por defecto | Utilizado para animaciones hero. Establezca etiquetas únicas si tiene múltiples FABs en la misma ruta. |
| `isExtended` | `bool` | `false` | Cuando es `true`, el FAB muestra una etiqueta de texto junto al icono (forma de estadio). |

## Directrices de Uso

- Use solo un FAB por pantalla. Si una pantalla realmente requiere dos acciones principales, reconsidere el diseño: una acción puede pertenecer a una acción de `AppBar` o a un botón secundario.
- Establezca siempre `tooltip` en los FABs que solo tienen icono. Los lectores de pantalla anunciarán el texto del tooltip en lugar del icono, lo cual constituye la única descripción textual de la acción.
- Prefiera el FAB extendido (Extended FAB) cuando la etiqueta de la acción ayude a los usuarios a entender el propósito del botón en su primer uso. Cambie al FAB circular estándar al desplazarse (usando `AnimatedSwitcher` o cambios en `isExtended`) para ahorrar espacio.
- No deshabilite el FAB pasando `onPressed: null`. Si la acción no está disponible, oculte el FAB por completo o dirija al usuario a un estado donde pase a estar disponible.
- Establezca un `heroTag` único para cada FAB si navega entre pantallas que muestran un FAB en ambas; de lo contrario, Flutter intentará una transición hero de elemento compartido entre ambas y podría lanzar un error.
- Ancle el FAB utilizando `Scaffold.floatingActionButtonLocation` para un posicionamiento preciso (por ejemplo, `FloatingActionButtonLocation.centerFloat` para un diseño centrado).

## Ejemplo de Código

```dart
// Standard FAB in a Scaffold
Scaffold(
  appBar: AppBar(title: const Text('Inbox')),
  floatingActionButton: FloatingActionButton(
    tooltip: 'Compose new message',
    onPressed: () {
      // Open compose screen
    },
    child: const Icon(Icons.edit_outlined),
  ),
  body: const MessageList(),
)

// Extended FAB that collapses on scroll
FloatingActionButton.extended(
  onPressed: () {},
  icon: const Icon(Icons.add),
  label: const Text('New Task'),
)
```

## Widgets Relacionados

- **ElevatedButton** — para acciones principales integradas (inline) dentro del contenido de la página, sin flotar sobre él.
- **IconButton** — para acciones de solo icono en barras de herramientas o barras de aplicaciones sin el estilo flotante prominente.
- **BottomAppBar** — a menudo se utiliza junto con un FAB acoplado o encajado en la barra de navegación inferior.
- **SpeedDial** (de terceros) — un patrón que revela múltiples subacciones desde un único FAB; no es un widget integrado en Flutter.
