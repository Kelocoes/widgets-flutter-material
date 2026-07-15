# SnackBar

Una barra de notificación breve de Material Design que aparece en la parte inferior de la pantalla para proporcionar comentarios ligeros sobre una operación.

## ¿Qué es?

`SnackBar` es un widget de mensaje transitorio que se muestra en la parte inferior de un `Scaffold`. Comunica el resultado de una acción —como guardar un archivo, enviar un mensaje o eliminar un elemento— sin interrumpir el flujo del usuario. Una barra de notificaciones (snack bar) desaparece automáticamente después de una duración corta y puede incluir opcionalmente un único botón de acción (por ejemplo, "Deshacer") y un icono de cierre.

Las barras de notificaciones no se muestran directamente en el árbol de widgets; se envían a través de `ScaffoldMessenger.of(context).showSnackBar(snackBar)`. `ScaffoldMessenger` administra una cola, por lo que las barras de notificaciones múltiples se muestran una tras otra en lugar de apilarse. Esto desacopla la notificación del árbol de widgets de cualquier pantalla específica, lo que hace seguro mostrar barras de notificaciones incluso después de la navegación.

En Material Design 3, las barras de notificaciones tienen dos comportamientos: `SnackBarBehavior.fixed` (anclado a la parte inferior de la pantalla, debajo del `BottomNavigationBar`) y `SnackBarBehavior.floating` (elevado sobre el borde inferior con esquinas redondeadas). El estilo flotante es el predeterminado recomendado por M3 para aplicaciones modernas.

## Firma del Constructor

```dart
SnackBar({
  Key? key,
  required Widget content,
  Color? backgroundColor,
  double? elevation,
  EdgeInsetsGeometry? margin,
  EdgeInsetsGeometry? padding,
  double? width,
  ShapeBorder? shape,
  HitTestBehavior? hitTestBehavior,
  SnackBarBehavior? behavior,
  SnackBarAction? action,
  double? actionOverflowThreshold,
  bool? showCloseIcon,
  Color? closeIconColor,
  Duration duration = const Duration(milliseconds: 4000),
  Animation<double>? animation,
  void Function()? onVisible,
  DismissDirection dismissDirection = DismissDirection.down,
  Clip clipBehavior = Clip.hardEdge,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `content` | `Widget` | requerido | El widget de contenido principal, generalmente un `Text`. |
| `action` | `SnackBarAction?` | `null` | Un botón de acción opcional (por ejemplo, "Deshacer") que se muestra junto al contenido. |
| `duration` | `Duration` | `4000ms` | Cuánto tiempo permanece visible la barra de notificaciones antes de cerrarse automáticamente. |
| `behavior` | `SnackBarBehavior?` | default del tema | `fixed` (anclado) o `floating` (elevado, redondeado). |
| `backgroundColor` | `Color?` | theme inverseSurface | Color de fondo del contenedor de la barra de notificaciones. |
| `elevation` | `double?` | `6.0` | Profundidad de la sombra de la tarjeta flotante de la barra de notificaciones. |
| `showCloseIcon` | `bool?` | `false` | Indica si se debe renderizar un botón X en el borde final. |
| `closeIconColor` | `Color?` | theme onInverseSurface | Color del icono de cierre. |
| `width` | `double?` | `null` | Ancho fijo para la barra de notificaciones flotante. |
| `shape` | `ShapeBorder?` | rectángulo redondeado | Forma del contenedor de la barra de notificaciones. |
| `dismissDirection` | `DismissDirection` | `down` | Dirección en la que el usuario puede deslizar para descartar la barra. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Margen exterior para el comportamiento `floating`; no se utiliza para `fixed`. |

## Pautas de Uso

- Muestra siempre las barras de notificaciones a través de `ScaffoldMessenger.of(context).showSnackBar(...)`, no colocando `SnackBar` directamente en el árbol de widgets. Llama primero a `hideCurrentSnackBar()` si necesitas reemplazar inmediatamente una que esté visible.
- Usa la propiedad `action` para una única operación reversible (por ejemplo, "Deshacer eliminación"). No agregues dos acciones; si necesitas más de una respuesta por parte del usuario, muestra un `AlertDialog` en su lugar.
- Establece `behavior: SnackBarBehavior.floating` y proporciona un `margin` para que la barra de notificaciones no se superponga con el contenido de `NavigationBar` o `BottomAppBar`.
- Mantén el texto de `content` breve (una frase). Las descripciones largas pertenecen a un diálogo o a una pantalla de estado dedicada.
- Evita mostrar barras de notificaciones para errores que requieran una acción del usuario; usa `AlertDialog` para esos casos.
- Respeta la duración (`duration`): 4 segundos es apropiado para la mayoría de los mensajes; auméntala a 10 segundos para mensajes complejos con un botón de acción.

## Ejemplo de Código

```dart
// Floating snack bar con una acción de deshacer activada por un botón
ElevatedButton(
  onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item deleted'),
        behavior: SnackBarBehavior.floating,
        showCloseIcon: true,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Restore the deleted item
          },
        ),
      ),
    );
  },
  child: const Text('Delete item'),
)
```

## Widgets Relacionados

- **AlertDialog** — úsalo cuando se requiera la confirmación o decisión del usuario, no solo comentarios pasivos.
- **ScaffoldMessenger** — el widget coordinador que administra la cola de barras de notificaciones en toda la aplicación.
- **SnackBarAction** — el botón de acción única que se puede incrustar dentro de una barra de notificaciones.
- **MaterialBanner** — una alternativa para mensajes persistentes y prominentes que permanecen visibles hasta que se descartan.
