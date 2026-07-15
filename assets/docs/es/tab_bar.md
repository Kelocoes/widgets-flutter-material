# TabBar

Una barra de pestañas de Material Design que renderiza una fila horizontal de pestañas y se sincroniza con un `TabBarView` para cambiar entre secciones de contenido.

## ¿Qué es?

`TabBar` muestra una fila de pestañas seleccionables en la parte superior de una pantalla o sección, lo que permite a los usuarios alternar entre vistas de contenido relacionado. Cada pestaña es típicamente un widget `Tab` que contiene texto, un icono o ambos. La pestaña seleccionada se resalta con una línea indicadora animada o una píldora. `TabBar` funciona en conjunto con un `TabBarView` (para el contenido de la página) y un `TabController` (para el estado compartido), que se pueden proporcionar de forma explícita o a través de un ancestro `DefaultTabController`.

En Material Design 3, `TabBar` viene en dos variantes: **pestañas primarias** (colocadas debajo de un `AppBar`, utilizadas para la organización de contenido de nivel superior) y **pestañas secundarias** (utilizadas dentro del cuerpo de una página para dividir subsecciones aún más). Flutter refleja esta distinción a través de los constructores con nombre `TabBar.primary()` y `TabBar.secondary()` introducidos en Flutter 3.16.

`TabBar` se utiliza mejor cuando las secciones de contenido están estrechamente relacionadas y los usuarios necesitan compararlas o cambiar entre ellas con frecuencia. Para la navegación de nivel superior de la aplicación entre destinos no relacionados, prefiere `NavigationBar` o `NavigationRail`.

## Firma del Constructor

```dart
TabBar({
  Key? key,
  required List<Widget> tabs,
  TabController? controller,
  bool isScrollable = false,
  EdgeInsetsGeometry? padding,
  Color? indicatorColor,
  bool automaticIndicatorColorAdjustment = true,
  double indicatorWeight = 2.0,
  EdgeInsetsGeometry indicatorPadding = EdgeInsets.zero,
  Decoration? indicator,
  TabBarIndicatorSize? indicatorSize,
  Color? dividerColor,
  double? dividerHeight,
  Color? labelColor,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  Color? unselectedLabelColor,
  TextStyle? unselectedLabelStyle,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  MaterialStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  bool? enableFeedback,
  void Function(int)? onTap,
  ScrollPhysics? physics,
  TabAlignment? tabAlignment,
  TextScaler? textScaler,
  TabIndicatorAnimation? indicatorAnimation,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `tabs` | `List<Widget>` | requerido | Los widgets de pestaña a mostrar, generalmente instancias de `Tab`. |
| `controller` | `TabController?` | el `DefaultTabController` más cercano | El controlador que sincroniza la barra con un `TabBarView`. |
| `isScrollable` | `bool` | `false` | Cuando es `true`, las pestañas se pueden desplazar horizontalmente en lugar de estirarse para llenar el ancho. |
| `indicatorColor` | `Color?` | theme primary | Color del subrayado o indicador de la pestaña activa. |
| `indicatorWeight` | `double` | `2.0` | Grosor en píxeles lógicos de la línea indicadora. |
| `indicatorSize` | `TabBarIndicatorSize?` | `tab` | Indica si el indicador se extiende a lo largo de toda la pestaña o solo a la etiqueta. |
| `labelColor` | `Color?` | theme primary | Color de texto/icono de la pestaña seleccionada. |
| `unselectedLabelColor` | `Color?` | theme onSurface con opacidad | Color de texto/icono de las pestañas no seleccionadas. |
| `tabAlignment` | `TabAlignment?` | `start` (scrollable) / `fill` | Cómo se alinean las pestañas dentro de la barra. |
| `dividerColor` | `Color?` | theme surfaceVariant | Color del divisor horizontal dibujado debajo de la barra. |
| `dividerHeight` | `double?` | `1.0` | Altura de la línea divisoria inferior. |
| `onTap` | `void Function(int)?` | `null` | Callback opcional cuando se toca una pestaña, además de las actualizaciones del controlador. |

## Pautas de Uso

- Proporciona siempre un `DefaultTabController` encima del `TabBar` en el árbol de widgets, o pasa un `TabController` explícito; omitir ambos lanzará un error en tiempo de ejecución.
- Usa pestañas desplazables (`isScrollable: true`) when there are more tabs than can comfortably fit on a single screen width; para una cantidad fija pequeña (2 a 5), permite que llenen la barra.
- Combina `TabBar` con `TabBarView` como elementos hermanos dentro de un `Column` o como parte de un `Scaffold` con `AppBar.bottom`; deben compartir el mismo `TabController`.
- Prefiere el constructor `TabBar.secondary()` al colocar pestañas dentro del cuerpo de una página en lugar de en un `AppBar`, ya que utiliza el estilo visual correcto de M3 para pestañas secundarias.
- Mantén las etiquetas de las pestañas cortas (una o dos palabras) y distintas para que los usuarios puedan explorar sus opciones rápidamente.
- Evita el uso de `TabBar` para la navegación de nivel superior de la aplicación; utiliza `NavigationBar` o `NavigationRail` para ese propósito y reserva las pestañas para subsecciones dentro de una pantalla.

## Ejemplo de Código

```dart
// TabBar incrustado en la ranura bottom de un AppBar
DefaultTabController(
  length: 3,
  child: Scaffold(
    appBar: AppBar(
      title: const Text('Catalog'),
      bottom: const TabBar(
        tabs: [
          Tab(icon: Icon(Icons.directions_car), text: 'Cars'),
          Tab(icon: Icon(Icons.directions_transit), text: 'Transit'),
          Tab(icon: Icon(Icons.directions_bike), text: 'Bikes'),
        ],
      ),
    ),
    body: const TabBarView(
      children: [
        Center(child: Text('Cars content')),
        Center(child: Text('Transit content')),
        Center(child: Text('Bikes content')),
      ],
    ),
  ),
)
```

## Widgets Relacionados

- **TabBarView** — el compañero de cambio de página de `TabBar`; deben compartir el mismo `TabController`.
- **DefaultTabController** — un controlador heredado que conecta automáticamente `TabBar` y `TabBarView` sin administración manual del estado.
- **NavigationBar** — usa esto en lugar de `TabBar` al cambiar entre destinos de nivel superior de la aplicación.
- **PageView** — un contenedor de páginas desplazables de menor nivel cuando necesitas un comportamiento personalizado similar a pestañas sin los elementos visuales de `TabBar`.
