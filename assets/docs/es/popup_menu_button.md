# PopupMenuButton

Un botón de menú de desbordamiento de Material Design que muestra una lista de opciones al tocarlo, comúnmente utilizado en la lista de acciones de un `AppBar`.

## ¿Qué es?

`PopupMenuButton<T>` renderiza un `IconButton` (cuyo icono predeterminado es el de puntos suspensivos verticales de tres puntos) que, al ser tocado, abre un menú emergente flotante que contiene una lista de entradas `PopupMenuItem<T>`. Cuando el usuario selecciona un elemento, se llama al callback `onSelected` con el valor del elemento; si el usuario cierra el menú sin seleccionar, se llama a `onCanceled`.

El widget es genérico: `T` es el tipo de valor que lleva cada elemento del menú (por ejemplo, `String`, `enum`, `int`). Cada `PopupMenuItem<T>` contiene un widget hijo (generalmente `Text`) y un `value` que se devuelve a través de `onSelected`. También puedes usar `PopupMenuDivider` para agregar líneas separadoras y `CheckedPopupMenuItem` para elementos alternables.

En Material Design 3, los menús emergentes se utilizan para acciones contextuales, secundarias o de desbordamiento que no justifican un botón dedicado en la interfaz de usuario. No están destinados a la navegación principal; utiliza `NavigationBar` o `NavigationDrawer` para ese propósito.

## Firma del Constructor

```dart
PopupMenuButton<T>({
  Key? key,
  required List<PopupMenuEntry<T>> Function(BuildContext) itemBuilder,
  T? initialValue,
  void Function(T)? onSelected,
  void Function()? onCanceled,
  void Function(bool)? onOpened,
  String? tooltip,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  EdgeInsetsGeometry padding = const EdgeInsets.all(8.0),
  Widget? child,
  double? splashRadius,
  Widget? icon,
  double? iconSize,
  PopupMenuPosition? position,
  Offset offset = Offset.zero,
  bool enabled = true,
  ShapeBorder? shape,
  Color? color,
  bool? enableFeedback,
  BoxConstraints? constraints,
  Clip clipBehavior = Clip.none,
  MenuStyle? style,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `itemBuilder` | `List<PopupMenuEntry<T>> Function(BuildContext)` | requerido | Función que devuelve la lista de entradas del menú a mostrar. |
| `onSelected` | `void Function(T)?` | `null` | Se llama con el valor del elemento seleccionado cuando el usuario elige una opción. |
| `onCanceled` | `void Function()?` | `null` | Se llama cuando el menú se cierra sin realizar una selección. |
| `icon` | `Widget?` | icono de tres puntos | El widget de icono que se muestra como activador del botón. |
| `tooltip` | `String?` | `'Show menu'` | Tooltip de accesibilidad que se muestra al mantener presionado. |
| `position` | `PopupMenuPosition?` | `over` | Indica si el menú aparece sobre o debajo del botón. |
| `offset` | `Offset` | `Offset.zero` | Traslación adicional aplicada a la posición del menú. |
| `enabled` | `bool` | `true` | Indica si el botón es interactivo. |
| `elevation` | `double?` | `8.0` | Profundidad de la sombra de la tarjeta del menú flotante. |
| `color` | `Color?` | theme surface | Color de fondo de la tarjeta del menú. |
| `shape` | `ShapeBorder?` | rectángulo redondeado | Forma de la tarjeta del menú; M3 utiliza un `RoundedRectangleBorder`. |
| `constraints` | `BoxConstraints?` | `null` | Restricciones de tamaño aplicadas a la tarjeta del menú. |

## Pautas de Uso

- Coloca `PopupMenuButton` en la lista `actions` de un `AppBar` cuando tengas tres o más acciones secundarias que sobrecargarían la barra de herramientas.
- Usa un `enum` como el parámetro de tipo `T` para mantener tu sentencia `switch` en `onSelected` limpia y exhaustiva.
- Usa `PopupMenuDivider` para separar visualmente grupos de acciones relacionadas dentro del menú.
- Proporciona una cadena de texto descriptiva en `tooltip` para que los lectores de pantalla puedan anunciar el propósito del botón; el predeterminado `'Show menu'` es genérico y debería anularse con el contexto (por ejemplo, `'Más opciones'`).
- Evita colocar acciones principales o de uso frecuente dentro de un menú emergente; estas deberían estar visibles como elementos `IconButton` directamente en la barra de herramientas o en otro lugar de la interfaz de usuario.
- Mantén la cantidad de elementos del menú en un número razonable (3 a 8 elementos). Los menús emergentes muy largos son difíciles de examinar visualmente; considera agrupar los elementos en un `SimpleDialog` o un `BottomSheet` en su lugar.

## Ejemplo de Código

```dart
// PopupMenuButton con un parámetro de tipo enum en un AppBar
enum MenuAction { share, download, report }

AppBar(
  title: const Text('Article'),
  actions: [
    PopupMenuButton<MenuAction>(
      tooltip: 'More options',
      onSelected: (action) {
        switch (action) {
          case MenuAction.share:
            // handle share
            break;
          case MenuAction.download:
            // handle download
            break;
          case MenuAction.report:
            // handle report
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: MenuAction.share, child: Text('Share')),
        const PopupMenuItem(value: MenuAction.download, child: Text('Download')),
        const PopupMenuDivider(),
        const PopupMenuItem(value: MenuAction.report, child: Text('Report')),
      ],
    ),
  ],
)
```

## Widgets Relacionados

- **DropdownButton** — un desplegable de tipo selección; úsalo cuando el usuario esté eligiendo un valor para aplicar, no para activar una acción.
- **MenuAnchor** — la API de menú de M3 más nueva que admite submenús en cascada y más control sobre el diseño.
- **SimpleDialog** — una alternativa para ofrecer un pequeño conjunto de opciones en un diálogo en lugar de un menú flotante.
- **BottomSheet** — se utiliza para hojas de acción contextuales en dispositivos móviles cuando la lista de opciones es larga o necesita un diseño más enriquecido.
