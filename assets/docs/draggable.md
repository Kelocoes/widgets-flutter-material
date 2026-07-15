# Draggable

A widget that enables drag-and-drop interactions by making any child widget draggable across the screen to a `DragTarget`.

## What is it?

`Draggable<T>` is a generic widget that makes its child draggable. When the user starts a drag gesture, a `feedback` widget appears under the pointer/finger and follows it across the screen. Meanwhile, the optional `childWhenDragging` widget replaces the original child at its resting position. When the drag ends over a `DragTarget<T>`, the target can accept and process the `data` payload carried by the `Draggable`.

The widget is generic: `T` is the type of the data object transferred from the `Draggable` to the `DragTarget`. The `DragTarget<T>` decides whether to accept the drop in its `onWillAcceptWithDetails` callback and processes it in `onAcceptWithDetails`. Multiple `DragTarget` widgets can exist simultaneously, each independently deciding whether to accept a given draggable.

Draggable widgets are useful for building reorderable lists, kanban boards, puzzle games, visual editors, and any UI where users move items between containers. For simpler reorderable lists, consider `ReorderableListView` which handles the drag-and-drop pattern automatically.

## Constructor Signature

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

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | required | The widget displayed at rest and used as the drag handle. |
| `feedback` | `Widget` | required | The widget that follows the pointer during the drag gesture. |
| `data` | `T?` | `null` | The payload delivered to the `DragTarget` upon a successful drop. |
| `axis` | `Axis?` | `null` | Constrains drag to horizontal or vertical movement only; `null` allows free movement. |
| `childWhenDragging` | `Widget?` | `null` | Replaces `child` at its origin position while the drag is active. |
| `dragAnchorStrategy` | `DragAnchorStrategy?` | `childDragAnchorStrategy` | How the feedback widget is anchored relative to the pointer position. |
| `maxSimultaneousDrags` | `int?` | `null` (unlimited) | Maximum concurrent drags; set to `1` to prevent multi-touch dragging. |
| `onDragStarted` | `void Function(DraggableDetails)?` | `null` | Called when the drag gesture begins. |
| `onDragEnd` | `void Function(DraggableDetails)?` | `null` | Called when the drag ends (whether accepted or not). |
| `onDragCompleted` | `void Function()?` | `null` | Called only when the drag ends on an accepting `DragTarget`. |
| `onDraggableCanceled` | `void Function(Velocity, Offset)?` | `null` | Called when the drag ends without being accepted by any target. |

## Usage Guidelines

- Make the `feedback` widget visually similar to but slightly smaller or semi-transparent compared to the `child`, so users understand what they are moving.
- Set `childWhenDragging` to a placeholder widget (e.g., a dashed `Container` with the same size) to preserve layout space and give users a visual "slot" to drop into.
- Use `maxSimultaneousDrags: 1` to prevent unintended multi-touch dragging on touchscreens.
- Wrap both `Draggable` and `DragTarget` in the same `Stack` or layout ancestor so the feedback widget can render over all other content during the drag.
- Set `dragAnchorStrategy: pointerDragAnchorStrategy` when you want the feedback to appear centered on the pointer rather than offset from where the drag started.
- For simple reorderable lists, use `ReorderableListView` instead of manually implementing `Draggable` and `DragTarget` — it handles the reorder animation and state update automatically.

## Code Example

```dart
// Draggable color swatch dropped onto a DragTarget container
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

## Related Widgets

- **DragTarget** — the counterpart widget that receives and processes the data dropped by a `Draggable`.
- **ReorderableListView** — handles drag-to-reorder within a list automatically without manual `Draggable`/`DragTarget` setup.
- **LongPressDraggable** — a variant of `Draggable` that requires a long press to initiate the drag, reducing accidental drags.
- **GestureDetector** — the lower-level gesture-handling widget for custom drag behaviors outside the `Draggable`/`DragTarget` system.
