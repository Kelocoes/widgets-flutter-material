# RefreshIndicator

Un widget de Material Design que implementa el gesto de deslizar para actualizar (pull-to-refresh) mostrando un indicador de progreso circular cuando un hijo con desplazamiento se arrastra más allá de su límite superior.

## ¿Qué es?

`RefreshIndicator` envuelve un widget con desplazamiento (como `ListView`, `GridView` o `CustomScrollView`) y escucha cuando el usuario arrastra el contenido hacia abajo más allá de su borde superior. Al soltarlo, aparece un `CircularProgressIndicator` anclado sobre el contenido mientras se ejecuta el callback `onRefresh`. Una vez que el `Future` devuelto se completa, el indicador desaparece y el contenido vuelve a su posición original.

Este patrón de "deslizar para actualizar" es una convención móvil ampliamente reconocida para obtener datos frescos. En Material Design 3, el spinner utiliza el color principal (primary) del tema y se anima desde arriba del contenido. Para que el gesto funcione, la vista de scroll del widget hijo debe usar `AlwaysScrollableScrollPhysics` o tener contenido que ya desborde su viewport; de lo contrario, no habrá área de desplazamiento sobre la cual arrastrar.

`RefreshIndicator` también se puede activar mediante programación a través de una `GlobalKey<RefreshIndicatorState>` llamando a `key.currentState!.show()`, lo cual es útil para agregar un botón de actualización en la barra de herramientas (`AppBar`).

## Firma del Constructor

```dart
RefreshIndicator({
  Key? key,
  required Widget child,
  double displacement = 40.0,
  double edgeOffset = 0.0,
  required Future<void> Function() onRefresh,
  Color? color,
  Color? backgroundColor,
  ScrollNotificationPredicate notificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  double strokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `child` | `Widget` | requerido | El widget con desplazamiento a envolver (por ejemplo, `ListView`, `GridView`). |
| `onRefresh` | `Future<void> Function()` | requerido | Callback asíncrono invocado cuando el usuario suelta el gesto de arrastre. |
| `color` | `Color?` | theme primary | Color del indicador de progreso circular. |
| `backgroundColor` | `Color?` | theme surface | Color de fondo del contenedor del indicador circular. |
| `displacement` | `double` | `40.0` | Distancia desde el borde del hijo donde se asienta el indicador durante la actualización. |
| `edgeOffset` | `double` | `0.0` | Desplazamiento desde el límite del scroll donde comienza la animación de arrastre. |
| `strokeWidth` | `double` | `2.5` | Grosor del trazo del indicador de progreso circular. |
| `triggerMode` | `RefreshIndicatorTriggerMode` | `onEdge` | Indica si la actualización se activa solo en el borde o en cualquier lugar del scrollable. |
| `semanticsLabel` | `String?` | `null` | Etiqueta de accesibilidad para la acción de deslizar para actualizar. |

## Pautas de Uso

- Asegúrate de que el callback `onRefresh` devuelva un `Future<void>` que se complete únicamente después de que la obtención de datos haya finalizado por completo. Si el future se resuelve demasiado pronto, el indicador desaparecerá antes de que se actualice el contenido.
- Para un `ListView` con pocos elementos que no desbordan el viewport, agrega `physics: const AlwaysScrollableScrollPhysics()` a la vista de scroll; de lo contrario, no se podrá iniciar el gesto de deslizar.
- Usa `triggerMode: RefreshIndicatorTriggerMode.anywhere` con moderación; permite que el arrastre para actualizar comience en cualquier parte del viewport, lo que puede entrar en conflicto con otras interacciones de scroll.
- Combínalo con una `GlobalKey<RefreshIndicatorState>` para agregar un `IconButton` de actualización manual en el `AppBar` para los usuarios que prefieren tocar en lugar de deslizar.
- Muestra un `SnackBar` o actualiza la interfaz de usuario para indicar si la actualización tuvo éxito o falló una vez que se complete `onRefresh`.
- Evita envolver widgets que no sean scrollables con `RefreshIndicator`; el widget solo responde a las notificaciones de scroll de su hijo.

## Ejemplo de Código

```dart
// RefreshIndicator wrapping a ListView with programmatic trigger support
class RefreshableList extends StatefulWidget {
  const RefreshableList({super.key});

  @override
  State<RefreshableList> createState() => _RefreshableListState();
}

class _RefreshableListState extends State<RefreshableList> {
  final _refreshKey = GlobalKey<RefreshIndicatorState>();
  List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  Future<void> _fetchData() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _items = ['New item 1', 'New item 2', 'New item 3']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _refreshKey.currentState!.show(),
          ),
        ],
      ),
      body: RefreshIndicator(
        key: _refreshKey,
        onRefresh: _fetchData,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: _items.length,
          itemBuilder: (context, index) => ListTile(title: Text(_items[index])),
        ),
      ),
    );
  }
}
```

## Widgets Relacionados

- **CircularProgressIndicator** — el widget indicador que se muestra durante la animación de actualización; `RefreshIndicator` utiliza una subclase especializada internamente.
- **ListView** — el hijo con desplazamiento más común envuelto por `RefreshIndicator`.
- **FutureBuilder** — un patrón alternativo para la carga asíncrona de datos; combínalo con `RefreshIndicator` para una actualización al deslizar con contenido gestionado por `FutureBuilder`.
- **CustomScrollView** — úsalo cuando necesites un `RefreshIndicator` junto con un `SliverAppBar` u otros widgets sliver.
