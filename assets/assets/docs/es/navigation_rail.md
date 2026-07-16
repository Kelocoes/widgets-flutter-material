# NavigationRail

Un componente de navegación lateral de Material Design para pantallas medianas y grandes que muestra los destinos verticalmente junto al contenido principal.

## ¿Qué es?

`NavigationRail` proporciona una barra de navegación vertical compacta que se ubica en el lado izquierdo de la pantalla. Está diseñado para su uso en tabletas, dispositivos plegables y ventanas de escritorio donde hay suficiente espacio horizontal para mostrar la navegación y el contenido simultáneamente. Cada destino está representado por un `NavigationRailDestination`, que contiene un icono y una etiqueta opcional.

El riel de navegación (rail) se puede mostrar en dos modos: colapsado (mostrando solo iconos con una etiqueta opcional debajo) o extendido (mostrando iconos con etiquetas lado a lado, activado estableciendo `extended: true`). La propiedad `labelBehavior` en otros componentes tiene su homóloga aquí en `labelType`, que proporciona un control más detallado sobre cuándo aparecen las etiquetas cuando el riel no está extendido.

El patrón adaptable estándar de Material Design 3 consiste en renderizar un `NavigationBar` en la parte inferior en pantallas pequeñas (ancho < 600 dp) y cambiar a un `NavigationRail` en pantallas medianas (600–1200 dp) y a un `NavigationDrawer` en pantallas grandes (> 1200 dp). Implementa este cambio utilizando `LayoutBuilder` o el paquete `adaptive_breakpoints`.

## Firma del Constructor

```dart
NavigationRail({
  Key? key,
  Color? backgroundColor,
  bool extended = false,
  Widget? leading,
  Widget? trailing,
  required List<NavigationRailDestination> destinations,
  required int? selectedIndex,
  void Function(int)? onDestinationSelected,
  double? elevation,
  double? groupAlignment,
  NavigationRailLabelType? labelType,
  TextStyle? unselectedLabelTextStyle,
  TextStyle? selectedLabelTextStyle,
  IconThemeData? unselectedIconTheme,
  IconThemeData? selectedIconTheme,
  double? minWidth,
  double? minExtendedWidth,
  bool? useIndicator,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `destinations` | `List<NavigationRailDestination>` | requerido | Lista vertical de destinos de navegación. |
| `selectedIndex` | `int?` | requerido | Índice del destino activo actualmente. |
| `onDestinationSelected` | `void Function(int)?` | `null` | Callback que se activa cuando el usuario toca un destino. |
| `extended` | `bool` | `false` | Cuando es `true`, el riel se ensancha para mostrar etiquetas junto a los iconos. |
| `labelType` | `NavigationRailLabelType?` | `none` | Controla la visibilidad de las etiquetas: `all` (todas), `selected` (seleccionadas) o `none` (ninguna). |
| `leading` | `Widget?` | `null` | Widget colocado encima de los destinos (por ejemplo, un FAB o botón de alternancia). |
| `trailing` | `Widget?` | `null` | Widget colocado debajo de los destinos (por ejemplo, icono de configuración). |
| `groupAlignment` | `double?` | `-1.0` | Alineación vertical de los destinos: -1.0 arriba, 0.0 centrado, 1.0 abajo. |
| `backgroundColor` | `Color?` | theme surface | Color de fondo del riel. |
| `minWidth` | `double?` | `72.0` | Ancho del riel cuando está colapsado. |
| `minExtendedWidth` | `double?` | `256.0` | Ancho del riel cuando está extendido. |
| `useIndicator` | `bool?` | `true` | Indica si se debe mostrar un indicador en forma de píldora detrás del icono seleccionado. |
| `indicatorColor` | `Color?` | theme secondaryContainer | Color de relleno del indicador de selección. |

## Pautas de Uso

- Usa `NavigationRail` como la contraparte en pantalla mediana de `NavigationBar`. Envuelve tu diseño en un `Row` con el riel a la izquierda y el contenido principal en un widget `Expanded` a la derecha.
- Coloca un `IconButton` de alternancia en la ranura `leading` para permitir a los usuarios colapsar o expandir el riel (propiedad `extended`) según lo requieran, dándoles control sobre el espacio de la pantalla.
- Mantén la cantidad de destinos entre 3 y 7. Menos de 3 destinos se atienden mejor con pestañas; más de 7 crea una lista larga con scroll que es difícil de navegar.
- Cuando `extended` sea `true`, establece `labelType` en `NavigationRailLabelType.none`; de lo contrario, Flutter lanzará un error de aserción debido a que las etiquetas se mostrarían en ambos lugares.
- Asegúrate de que los pares de iconos seleccionados y no seleccionados sean visualmente distintos (rellenos vs. contornos) para ayudar a los usuarios a identificar de inmediato la sección activa.
- En pantallas de menos de 600 dp, reemplaza el riel con un `NavigationBar`; no intentes renderizar ambos simultáneamente.

## Ejemplo de Código

```dart
// NavigationRail junto al contenido principal en un Row
class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            labelType: NavigationRailLabelType.selected,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: Text('Home')),
              NavigationRailDestination(icon: Icon(Icons.star_outline), selectedIcon: Icon(Icons.star), label: Text('Favorites')),
              NavigationRailDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: Text('Profile')),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: Center(child: Text('Page $_selectedIndex')),
          ),
        ],
      ),
    );
  }
}
```

## Widgets Relacionados

- **NavigationBar** — la barra de navegación inferior de M3 para pantallas pequeñas; combínala con `NavigationRail` en layouts adaptables.
- **NavigationDrawer** — drawer de superposición de altura completa para pantallas grandes o aplicaciones con muchos destinos.
- **Drawer** — un contenedor de drawer de menor nivel cuando necesitas un diseño personalizado dentro del panel de navegación.
- **BottomNavigationBar** — el equivalente anterior de M2; reemplazado por `NavigationBar` en M3.
