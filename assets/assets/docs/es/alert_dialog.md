# AlertDialog

Un diálogo de Material Design que interrumpe al usuario con información importante que requiere confirmación o una decisión.

## ¿Qué es?

`AlertDialog` es un widget de superposición modal utilizado para presentar información crítica, confirmar acciones destructivas o solicitar al usuario una decisión simple. Flota por encima de todo el demás contenido, bloqueando la interacción con el resto de la aplicación hasta que el usuario responda. Un diálogo de alerta generalmente contiene un título, un mensaje en el cuerpo, un icono opcional y una fila de botones de acción (generalmente widgets `TextButton`).

Muestra un `AlertDialog` usando `showDialog(context: context, builder: (_) => const AlertDialog(...))`. La función `showDialog` devuelve un `Future<T?>` que se resuelve con el valor devuelto por `Navigator.pop` cuando se cierra el diálogo, lo que facilita la captura de la elección del usuario.

Material Design 3 introdujo dos variantes de diálogos: **diálogos básicos** (solo texto, con botones de acción) y **diálogos a pantalla completa** (para tareas complejas). `AlertDialog` cubre el caso del diálogo básico. La especificación de M3 también agregó una ranura `icon` encima del título para los diálogos que se benefician de una indicación visual (por ejemplo, un icono de advertencia para una confirmación de eliminación). Para obtener una lista simple de opciones sin botones de acción, prefiere `SimpleDialog` en su lugar.

## Firma del Constructor

```dart
AlertDialog({
  Key? key,
  Widget? icon,
  EdgeInsetsGeometry? iconPadding,
  Color? iconColor,
  Widget? title,
  EdgeInsetsGeometry? titlePadding,
  TextStyle? titleTextStyle,
  Widget? content,
  EdgeInsetsGeometry? contentPadding,
  TextStyle? contentTextStyle,
  List<Widget>? actions,
  EdgeInsetsGeometry? actionsPadding,
  MainAxisAlignment? actionsAlignment,
  OverflowBarAlignment? actionsOverflowAlignment,
  double? actionsOverflowButtonSpacing,
  EdgeInsetsGeometry? buttonPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  String? semanticLabel,
  EdgeInsets insetPadding,
  Clip clipBehavior = Clip.none,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
  bool scrollable = false,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `title` | `Widget?` | `null` | Widget de encabezado que se muestra en la parte superior del diálogo. |
| `content` | `Widget?` | `null` | Widget del cuerpo principal, generalmente un `Text` o `Column`. |
| `actions` | `List<Widget>?` | `null` | Botones que se muestran en la parte inferior (generalmente elementos `TextButton`). |
| `icon` | `Widget?` | `null` | Icono opcional que se muestra encima del título (característica de M3). |
| `iconColor` | `Color?` | theme secondary | Color aplicado al widget de icono. |
| `scrollable` | `bool` | `false` | Envuelve el título y el contenido en una vista con desplazamiento (scroll) para contenido largo. |
| `backgroundColor` | `Color?` | theme surfaceContainerHigh | Color de fondo de la tarjeta del diálogo. |
| `elevation` | `double?` | `6.0` | Profundidad de la sombra de la tarjeta del diálogo. |
| `shape` | `ShapeBorder?` | `RoundedRectangleBorder(28)` | Forma del contenedor del diálogo. |
| `semanticLabel` | `String?` | texto del título | Etiqueta de accesibilidad para lectores de pantalla. |
| `insetPadding` | `EdgeInsets` | `EdgeInsets.symmetric(h:40, v:24)` | Espacio mínimo entre el diálogo y los bordes de la pantalla. |
| `actionsAlignment` | `MainAxisAlignment?` | `end` | Alineación de los botones de acción en su fila. |

## Pautas de Uso

- Usa `AlertDialog` solo para situaciones que realmente requieran la atención inmediata del usuario; el uso excesivo de diálogos acostumbra a los usuarios a cerrarlos sin leerlos.
- Proporciona un `title` claro y procesable, y mantén el texto de `content` conciso. Si el mensaje requiere varios párrafos, considera navegar a una pantalla dedicada en su lugar.
- Ordena los botones de acción de izquierda a derecha con la acción menos destructiva (por ejemplo, "Cancelar") a la izquierda y la acción confirmatoria (por ejemplo, "Eliminar") a la derecha. Aplica estilo a la acción confirmatoria como un `FilledButton` o un `TextButton` con un color de advertencia para acciones destructivas.
- Agrega un `icon` para los diálogos que involucren advertencias, errores o confirmaciones; la señal visual acelera la comprensión.
- Establece `scrollable: true` cuando el `content` pueda ser largo (por ejemplo, términos de servicio) para evitar que el diálogo se desborde en pantallas pequeñas.
- Maneja siempre el `Future` devuelto por `showDialog` para reaccionar a si el usuario confirmó o canceló.

## Ejemplo de Código

```dart
// Diálogo de confirmación de eliminación con icono y dos acciones
Future<bool?> showDeleteConfirmation(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded),
      title: const Text('Delete item?'),
      content: const Text('This action cannot be undone.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
}
```

## Widgets Relacionados

- **SimpleDialog** — úsalo al presentar una lista de opciones sin botones de acción libres; más simple que `AlertDialog`.
- **showDialog** — la función utilizada para mostrar cualquier widget de diálogo; devuelve el valor pasado a `Navigator.pop`.
- **BottomSheet** — una alternativa a los diálogos para pantallas móviles cuando se necesita un contexto adicional o un diseño más enriquecido.
- **SnackBar** — para comentarios efímeros y no bloqueantes que no requieren la entrada del usuario.
