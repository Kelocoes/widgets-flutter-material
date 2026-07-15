# NavigationBar

Una barra de navegación inferior de Material Design 3 para cambiar entre los destinos principales de nivel superior de una aplicación.

## ¿Qué es?

`NavigationBar` es el sucesor en Material Design 3 de la versión anterior llamada `BottomNavigationBar`. Se sitúa en la parte inferior de la pantalla, acoplado a `Scaffold.bottomNavigationBar`, y muestra entre tres y cinco destinos. Cada destino está representado por un widget `NavigationDestination` que contiene un icono y una etiqueta. Cuando se selecciona un destino, un indicador animado en forma de píldora resalta el icono activo, proporcionando una retroalimentación visual clara.

En comparación con su predecesor, `NavigationBar` incluye roles de color de M3, animaciones de indicador integradas y un estilo predeterminado más definido. Es sin estado (stateless) por diseño: el widget padre debe realizar el seguimiento de `selectedIndex` y llamar a `setState` dentro de `onDestinationSelected` para actualizar el destino activo.

Usa `NavigationBar` para aplicaciones con un número pequeño de secciones igualmente importantes y siempre accesibles. Para más de cinco destinos, es más apropiado un `NavigationDrawer` o `Drawer`. En pantallas más anchas (tabletas, computadoras de escritorio), considera combinarlo con un `NavigationRail` dentro de un diseño adaptable (adaptive layout).

## Firma del Constructor

```dart
NavigationBar({
  Key? key,
  Duration animationDuration = const Duration(milliseconds: 500),
  int selectedIndex = 0,
  required List<Widget> destinations,
  void Function(int)? onDestinationSelected,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  double? height,
  NavigationDestinationLabelBehavior? labelBehavior,
  OverlayAutoAdaptStrategy? overlayColor,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `selectedIndex` | `int` | `0` | Índice del destino activo actualmente. |
| `destinations` | `List<Widget>` | requerido | Lista de widgets `NavigationDestination` (se recomiendan de 3 a 5). |
| `onDestinationSelected` | `void Function(int)?` | `null` | Callback que se activa cuando el usuario toca un destino. |
| `labelBehavior` | `NavigationDestinationLabelBehavior?` | `alwaysShow` | Controla cuándo son visibles las etiquetas: siempre, nunca o solo al estar seleccionadas. |
| `height` | `double?` | `80.0` | Altura vertical de la barra de navegación. |
| `backgroundColor` | `Color?` | theme surfaceContainer | Color de fondo de la barra. |
| `elevation` | `double?` | `3.0` | Profundidad de la sombra debajo de la barra. |
| `indicatorColor` | `Color?` | theme secondaryContainer | Color de relleno de la píldora indicadora de selección. |
| `indicatorShape` | `ShapeBorder?` | `StadiumBorder` | Forma del indicador de selección detrás del icono activo. |
| `animationDuration` | `Duration` | `500ms` | Duración de las animaciones de deslizamiento y desvanecimiento del indicador. |

## Pautas de Uso

- Mantén la cantidad de destinos entre 3 y 5. Menos de 3 destinos rara vez justifican una barra de navegación completa; más de 5 hace que la barra se vea sobrecargada visualmente y deberían moverse a un `Drawer`.
- Usa iconos rellenos (filled) para el destino seleccionado e iconos de contorno (outlined) para los no seleccionados; esta es la convención estándar de M3 y ayuda a los usuarios a identificar la sección activa de un vistazo.
- Administra siempre el estado externamente: almacena `selectedIndex` en un `StatefulWidget` y actualízalo dentro de `onDestinationSelected` con `setState`.
- No mezcles `NavigationBar` con `BottomNavigationBar` en la misma aplicación; elige un estilo de forma consistente.
- Combínalo con un `PageView` o un `IndexedStack` en el cuerpo para cambiar el contenido sin perder la posición de scroll de cada página.
- Asegúrate de que cada etiqueta de destino sea corta (una o dos palabras) y descriptiva; evita los diseños que solo tengan iconos a menos que `labelBehavior` se configure intencionalmente en `onlyShowSelected` o `alwaysHide`.

## Ejemplo de Código

```dart
// Simple NavigationBar con tres destinos
class MyShell extends StatefulWidget {
  const MyShell({super.key});

  @override
  State<MyShell> createState() => _MyShellState();
}

class _MyShellState extends State<MyShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          Center(child: Text('Home')),
          Center(child: Text('Search')),
          Center(child: Text('Profile')),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
```

## Widgets Relacionados

- **NavigationRail** — navegación lateral vertical para pantallas medianas y grandes; combínalo con `NavigationBar` en un diseño adaptable.
- **NavigationDrawer** — drawer de M3 para aplicaciones con más de cinco destinos.
- **BottomNavigationBar** — el equivalente anterior de M2; prefiere `NavigationBar` para proyectos nuevos.
- **TabBar** — navegación horizontal basada en pestañas para el contenido dentro de una sola sección de la pantalla, no para destinos de la aplicación de nivel superior.
