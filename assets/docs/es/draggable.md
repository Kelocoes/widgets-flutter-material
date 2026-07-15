# Draggable

Un widget que habilita las interacciones de arrastrar y soltar (drag-and-drop) al hacer que cualquier widget hijo sea arrastrable por la pantalla hacia un `DragTarget`.

## ¿Qué es?

`Draggable<T>` es un widget genérico que hace que su hijo sea arrastrable. Cuando el usuario inicia el gesto de arrastre, aparece un widget de retroalimentación (`feedback`) bajo el puntero/dedo y lo sigue por la pantalla. Mientras tanto, el widget opcional `childWhenDragging` reemplaza al hijo original en su posición de reposo. Cuando el arrastre finaliza sobre un `DragTarget<T>`, el objetivo puede aceptar y procesar la carga de datos (`data`) que lleva el `Draggable`.

El widget es genérico: `T` es el tipo de objeto de datos transferido desde el `Draggable` hacia el `DragTarget`. El `DragTarget<T>` decide si acepta el elemento soltado en su callback `onWillAcceptWithDetails` y lo procesa en `onAcceptWithDetails`. Pueden existir múltiples widgets `DragTarget` simultáneamente, cada uno decidiendo de forma independiente si acepta un elemento arrastrable determinado.

Los widgets arrastrables son útiles para construir listas reordenables, tableros Kanban, juegos de rompecabezas, editores visuales y cualquier interfaz de usuario donde los usuarios muevan elementos entre contenedores. Para listas reordenables más simples, considera `ReorderableListView`, que maneja el patrón de arrastrar y soltar de forma automática.

## Firma del Constructor

```dart
Draggable<T>({
  Key? key,
  required Widget child,
  required Widget feedback,
  T? data,
  Axis? axis,
  Widget? childWhenDragging,
  Offset feedbackOffset = Offset.zero,
  DragAnchorStrategy? dragAnchorStrategy,
  bool ignoringFeedbackSemantics = true,
  bool ignoringFeedbackPointer = true,
  int? maxSimultaneousDrags,
  void Function(DraggableDetails)? onDragStarted,
  void Function(DraggableDetails)? onDragUpdate,
  void Function(DraggableDetails)? onDragEnd,
  void Function(Velocity, Offset)? onDraggableCanceled,
  void Function()? onDragCompleted,
  bool rootOverlay = false,
  HitTestBehavior hitTestBehavior = HitTestBehavior.deferToChild,
  bool allowedButtonsFilter(int buttons)?,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `child` | `Widget` | requerido | El widget que se muestra en reposo y que se utiliza como el controlador de arrastre. |
| `feedback` | `Widget` | requerido | El widget que sigue al puntero durante el gesto de arrastre. |
| `data` | `T?` | `null` | La carga de datos que se entrega al `DragTarget` al soltar el elemento con éxito. |
| `axis` | `Axis?` | `null` | Limita el arrastre únicamente al movimiento horizontal o vertical; `null` permite el movimiento libre. |
| `childWhenDragging` | `Widget?` | `null` | Reemplaza al `child` en su posición de origen mientras el arrastre está activo. |
| `dragAnchorStrategy` | `DragAnchorStrategy?` | `childDragAnchorStrategy` | Define cómo se ancla el widget de feedback en relación con la posición del puntero. |
| `maxSimultaneousDrags` | `int?` | `null` (ilimitado) | Número máximo de arrastres simultáneos; se establece en `1` para evitar el arrastre multitáctil. |
| `onDragStarted` | `void Function(DraggableDetails)?` | `null` | Se llama cuando comienza el gesto de arrastre. |
| `onDragEnd` | `void Function(DraggableDetails)?` | `null` | Se llama cuando finaliza el arrastre (ya sea aceptado o no). |
| `onDragCompleted` | `void Function()?` | `null` | Se llama solo cuando el arrastre finaliza en un `DragTarget` que lo acepta. |
| `onDraggableCanceled` | `void Function(Velocity, Offset)?` | `null` | Se llama cuando el arrastre finaliza sin ser aceptado por ningún objetivo. |

## Pautas de Uso

- Haz que el widget `feedback` sea visualmente similar al `child` pero un poco más pequeño o semitransparente, para que los usuarios comprendan qué están moviendo.
- Establece `childWhenDragging` en un widget marcador de posición (por ejemplo, un `Container` con borde discontinuo del mismo tamaño) para conservar el espacio de diseño y dar a los usuarios un "espacio" visual donde soltar.
- Usa `maxSimultaneousDrags: 1` para evitar arrastres multitáctiles no deseados en pantallas táctiles.
- Envuelve tanto al `Draggable` como al `DragTarget` en el mismo `Stack` o ancestro de diseño para que el widget de feedback se pueda renderizar por encima de todo el demás contenido durante el arrastre.
- Establece `dragAnchorStrategy: pointerDragAnchorStrategy` cuando desees que el feedback aparezca centrado en el puntero en lugar de desplazado respecto al lugar donde comenzó el arrastre.
- Para listas reordenables simples, usa `ReorderableListView` en lugar de implementar manualmente `Draggable` y `DragTarget`; este widget maneja la animación de reordenamiento y la actualización del estado automáticamente.

## Ejemplo de Código

```dart
// Muestra de color arrastrable que se suelta sobre un contenedor DragTarget
class ColorDropGame extends StatefulWidget {
  const ColorDropGame({super.key});

  @override
  State<ColorDropGame> createState() => _ColorDropGameState();
}

class _ColorDropGameState extends State<ColorDropGame> {
  Color _targetColor = Colors.grey.shade300;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Draggable<Color>(
          data: Colors.blue,
          feedback: Container(width: 60, height: 60, color: Colors.blue.withOpacity(0.7)),
          childWhenDragging: Container(width: 60, height: 60, color: Colors.blue.shade100),
          child: Container(width: 60, height: 60, color: Colors.blue),
        ),
        DragTarget<Color>(
          onAcceptWithDetails: (details) => setState(() => _targetColor = details.data),
          builder: (context, candidateData, rejectedData) => Container(
            width: 120,
            height: 120,
            color: _targetColor,
            child: const Center(child: Text('Drop here')),
          ),
        ),
      ],
    );
  }
}
```

## Widgets Relacionados

- **DragTarget** — el widget de contraparte que recibe y procesa los datos soltados por un `Draggable`.
- **ReorderableListView** — maneja automáticamente el arrastre para reordenar dentro de una lista sin configuración manual de `Draggable`/`DragTarget`.
- **LongPressDraggable** — una variante de `Draggable` que requiere una pulsación larga para iniciar el arrastre, lo que reduce los arrastres accidentales.
- **GestureDetector** — el widget de gestión de gestos de menor nivel para comportamientos de arrastre personalizados fuera del sistema de `Draggable`/`DragTarget`.
