# BottomSheet

Una superficie de Material Design que se desliza hacia arriba desde la parte inferior de la pantalla para presentar contenido complementario o acciones contextuales.

## ¿Qué es?

`BottomSheet` es un panel que aparece en la parte inferior de la pantalla, situándose por encima del contenido principal. Material Design 3 define dos variantes: **hojas de ruta inferiores estándar** (persistentes, visibles junto al contenido principal y controladas por el usuario) y **hojas de ruta inferiores modales** (se superponen al contenido y requieren que el usuario las descarte antes de regresar a la interfaz de usuario principal). En Flutter, las hojas de ruta inferiores modales se muestran utilizando `showModalBottomSheet()`, mientras que las hojas persistentes se pueden gestionar directamente a través del método `showBottomSheet()` de `Scaffold`.

El widget `BottomSheet` en sí mismo es el contenedor subyacente. En la práctica, rara vez lo instanciarás directamente; en su lugar, utilizarás `showModalBottomSheet` o `showBottomSheet`, proporcionando un callback `builder` que devuelve el widget de contenido. Material Design 3 también ofrece `showModalBottomSheet` con `isScrollControlled: true` y `useSafeArea: true` para las hojas que necesitan expandirse a la altura de pantalla completa.

Las hojas de ruta inferiores son ideales para menús contextuales, hojas de uso compartido (share sheets), paneles de filtrado y vistas de detalles complementarios que están estrechamente vinculadas al contexto de la pantalla actual. Se prefieren a los diálogos para pantallas móviles cuando el contenido es más enriquecido que un simple mensaje y acción.

## Firma del Constructor

```dart
BottomSheet({
  Key? key,
  AnimationController? animationController,
  bool enableDrag = true,
  DraggableScrollableNotifier? scrollControlDisabledMaxHeightRatio,
  BottomSheetDragStartHandler? onDragStart,
  BottomSheetDragEndHandler? onDragEnd,
  Color? backgroundColor,
  Color? shadowColor,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  bool? showDragHandle,
  required void Function() onClosing,
  required Widget Function(BuildContext) builder,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `builder` | `Widget Function(BuildContext)` | requerido | Construye el widget de contenido que se muestra dentro de la hoja. |
| `onClosing` | `void Function()` | requerido | Callback que se activa cuando la hoja comienza a cerrarse. |
| `enableDrag` | `bool` | `true` | Permite a los usuarios arrastrar la hoja hacia abajo para descartarla. |
| `showDragHandle` | `bool?` | `false` | Muestra un pequeño indicador de manija de arrastre (drag handle) en la parte superior de la hoja. |
| `backgroundColor` | `Color?` | theme surfaceContainerLow | Color de fondo del contenedor de la hoja. |
| `elevation` | `double?` | `1.0` | Profundidad de la sombra de la superficie de la hoja. |
| `shape` | `ShapeBorder?` | rounded top corners | Forma de la hoja, comúnmente con esquinas superiores redondeadas. |
| `clipBehavior` | `Clip?` | `Clip.none` | Define cómo se recorta el contenido secundario en el límite de la forma. |
| `constraints` | `BoxConstraints?` | `null` | Restricciones de tamaño aplicadas a la hoja. |

## Pautas de Uso

- Usa `showModalBottomSheet` para contenido que requiera la atención del usuario antes de continuar; usa `showBottomSheet` (persistente) para paneles que coexisten con el contenido principal.
- Establece `showDragHandle: true` cuando `enableDrag: true` para dar a los usuarios una pista visual de que la hoja se puede arrastrar para cerrarla; este es el patrón recomendado por M3.
- Para hojas con contenido con desplazamiento (scrollable), establece `isScrollControlled: true` en `showModalBottomSheet` y envuelve el contenido en un `DraggableScrollableSheet` para que la altura de la hoja se ajuste con el contenido.
- Llama a `useSafeArea: true` en `showModalBottomSheet` para espaciar automáticamente el contenido lejos de las intrusiones del sistema, como el indicador de inicio en iOS.
- Evita colocar más de 5 a 6 acciones en una hoja inferior sin agruparlas; las hojas muy largas deben dividirse en secciones o navegar a una pantalla completa.
- La hoja no se cierra automáticamente al seleccionar un elemento; llama a `Navigator.pop(context)` o `Navigator.pop(context, result)` dentro de los callbacks de acción para cerrarla y opcionalmente devolver un valor.

## Ejemplo de Código

```dart
// Modal bottom sheet activado por un botón
ElevatedButton(
  onPressed: () {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Share'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Delete'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  },
  child: const Text('Show options'),
)
```

## Widgets Relacionados

- **AlertDialog** — úsalo para confirmaciones o decisiones breves; prefiere `BottomSheet` en dispositivos móviles para diseños más enriquecidos.
- **DraggableScrollableSheet** — permite hojas de altura variable que cambian de tamaño a medida que el usuario las arrastra, ideal para contenido con desplazamiento.
- **SimpleDialog** — un diálogo con una lista de opciones simples; útil cuando una hoja inferior se siente demasiado pesada.
- **NavigationDrawer** — para paneles laterales centrados en la navegación; `BottomSheet` es para acciones contextuales relacionadas con el contenido de la pantalla.
