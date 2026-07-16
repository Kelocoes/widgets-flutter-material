# SimpleDialog

Un diálogo de Material Design que presenta una lista de opciones simples al usuario sin requerir confirmación a través de botones de acción.

## ¿Qué es?

`SimpleDialog` es una superposición modal que se utiliza cuando se desea ofrecer al usuario un conjunto de opciones mutuamente excluyentes (como seleccionar un tema de color, un tamaño de fuente o una cuenta) y donde la selección misma es la acción. A diferencia de `AlertDialog`, que tiene botones explícitos de confirmación/cancelación, los elementos de `SimpleDialog` cierran el diálogo inmediatamente al ser tocados, llamando a `Navigator.pop(context, value)` en su callback `onPressed`. El diálogo generalmente contiene un título opcional y una lista vertical de widgets `SimpleDialogOption`.

Muestra un `SimpleDialog` utilizando la misma función `showDialog` utilizada para `AlertDialog`. El `Future<T?>` que devuelve se resuelve con el valor devuelto por `Navigator.pop`, lo que permite al llamador saber qué opción fue seleccionada (o `null` si el diálogo fue descartado).

En Material Design 3, `SimpleDialog` y `AlertDialog` comparten el mismo estilo de contenedor de tarjeta: esquinas redondeadas, color de superficie y elevación. Para contenido más enriquecido o para más de seis a ocho opciones, prefiere un `BottomSheet` (en dispositivos móviles) o una pantalla de selección dedicada en lugar de una lista larga en un diálogo.

## Firma del Constructor

```dart
SimpleDialog({
  Key? key,
  Widget? title,
  EdgeInsetsGeometry titlePadding,
  TextStyle? titleTextStyle,
  List<Widget>? children,
  EdgeInsetsGeometry contentPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  String? semanticLabel,
  EdgeInsets? insetPadding,
  Clip clipBehavior = Clip.none,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `title` | `Widget?` | `null` | Widget de encabezado que se muestra en la parte superior del diálogo, generalmente un `Text`. |
| `children` | `List<Widget>?` | `null` | La lista de opciones seleccionables, generalmente widgets `SimpleDialogOption`. |
| `backgroundColor` | `Color?` | theme surfaceContainerHigh | Color de fondo de la tarjeta del diálogo. |
| `elevation` | `double?` | `6.0` | Profundidad de la sombra del diálogo. |
| `shadowColor` | `Color?` | theme shadowColor | Color de la sombra paralela. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | Capa de tinte M3 utilizada para indicar elevación. |
| `shape` | `ShapeBorder?` | `RoundedRectangleBorder(28)` | Forma del contenedor del diálogo. |
| `semanticLabel` | `String?` | texto del título | Etiqueta de accesibilidad anunciada por lectores de pantalla cuando el diálogo se abre. |
| `titlePadding` | `EdgeInsetsGeometry` | `EdgeInsets.fromLTRB(24,24,24,0)` | Relleno alrededor del título. |
| `contentPadding` | `EdgeInsetsGeometry` | `EdgeInsets.symmetric(v:12)` | Relleno alrededor de la lista de hijos. |

## Pautas de Uso

- Usa `SimpleDialog` cuando la selección del usuario sea la acción completa (sin necesidad de confirmación adicional). Si el usuario debe confirmar su elección, utiliza en su lugar `AlertDialog` con botones de acción.
- Mantén la cantidad de opciones en seis o menos. Las listas más largas se presentan mejor en un `BottomSheet`, una pantalla de `ListView` o un widget de menú desplegable (dropdown).
- Cada `SimpleDialogOption` debe llamar a `Navigator.pop(context, value)` en su `onPressed` para que el llamador reciba el valor elegido y el diálogo se cierre.
- Proporciona un `title` conciso que aclare el propósito de la elección (por ejemplo, "Seleccionar tema" o "Elegir cuenta").
- Evita mezclar elementos `SimpleDialogOption` con widgets interactivos complejos (campos de texto, interruptores); usa `AlertDialog` con contenido con desplazamiento para esos casos.
- Agrega un `semanticLabel` distinto del título cuando este último por sí solo no sea lo suficientemente descriptivo para los usuarios de lectores de pantalla.

## Ejemplo de Código

```dart
// SimpleDialog para seleccionar un tema de color
Future<String?> selectTheme(BuildContext context) {
  return showDialog<String>(
    context: context,
    builder: (context) => SimpleDialog(
      title: const Text('Select theme'),
      children: [
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'light'),
          child: const Text('Light'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'dark'),
          child: const Text('Dark'),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, 'system'),
          child: const Text('System default'),
        ),
      ],
    ),
  );
}
```

## Widgets Relacionados

- **AlertDialog** — úsalo cuando se necesiten acciones de confirmación o cancelación junto con el contenido.
- **showDialog** — la función que muestra cualquier diálogo y devuelve un `Future` que se resuelve con el valor descartado.
- **SimpleDialogOption** — el widget de opción individual seleccionable diseñado para su uso dentro de `SimpleDialog.children`.
- **BottomSheet** — una alternativa a `SimpleDialog` en pantallas móviles para listas más largas o diseños más enriquecidos.
- **PopupMenuButton** — una alternativa más ligera para listas de opciones contextuales que aparecen en línea cerca de un botón.
