# NavigationDrawer

Un cajón de navegación de Material Design 3 con resaltado de destino integrado y un estilo visual definido para la navegación principal de la aplicación.

## ¿Qué es?

`NavigationDrawer` es el widget de cajón (drawer) de alto nivel de Material Design 3 que envuelve una lista de elementos `NavigationDrawerDestination` y gestiona automáticamente el indicador de selección activa. Es la forma recomendada de construir un panel de navegación lateral en aplicaciones M3, reemplazando el patrón de construir manualmente un `Drawer` con un `ListView` de elementos `ListTile`.

Al igual que el `Drawer` de menor nivel, se conecta a un `Scaffold` a través de `Scaffold.drawer` o `Scaffold.endDrawer`. El drawer se desliza desde el costado y se superpone al contenido en pantallas pequeñas, o se puede hacer persistente en pantallas más grandes colocándolo directamente en un `Row` junto al área de contenido principal.

`NavigationDrawer` gestiona el `selectedIndex` de forma externa: el padre debe realizar el seguimiento del destino seleccionado actualmente en su estado y actualizarlo dentro de `onDestinationSelected`. Se puede mezclar libremente contenido personalizado, como encabezados de sección, divisores o widgets que no sean destinos en la lista `children` junto con los elementos `NavigationDrawerDestination`.

## Firma del Constructor

```dart
NavigationDrawer({
  Key? key,
  int? selectedIndex,
  void Function(int)? onDestinationSelected,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  required List<Widget> children,
  String? tilePadding,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `children` | `List<Widget>` | requerido | Lista de elementos `NavigationDrawerDestination`, opcionalmente mezclados con encabezados o widgets `Divider`. |
| `selectedIndex` | `int?` | `null` | Índice del destino actualmente activo entre los hijos `NavigationDrawerDestination`. |
| `onDestinationSelected` | `void Function(int)?` | `null` | Callback que se activa con el índice del destino tocado. |
| `backgroundColor` | `Color?` | theme surfaceContainerLow | Color de fondo del panel del drawer. |
| `elevation` | `double?` | `1.0` | Profundidad de la sombra del panel. |
| `shadowColor` | `Color?` | theme shadowColor | Color de la sombra paralela. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | Capa de tinte M3 utilizada para indicar elevación. |
| `indicatorColor` | `Color?` | theme secondaryContainer | Color de relleno del indicador de píldora de selección detrás del destino activo. |
| `indicatorShape` | `ShapeBorder?` | `StadiumBorder` | Forma del indicador de selección. |

## Pautas de Uso

- Cierra el drawer después de seleccionar un destino llamando a `Navigator.pop(context)` o `Scaffold.of(context).closeDrawer()` dentro de `onDestinationSelected`.
- Mezcla elementos `NavigationDrawerDestination` con encabezados de `Text` simples y widgets `Divider` en la lista `children` para organizar los destinos en grupos lógicos.
- Usa `NavigationDrawer` (en lugar de `Drawer` básico) cuando desees el estilo visual de M3 listo para usar: los indicadores de selección, los roles de color correctos y el relleno se manejan automáticamente.
- En pantallas grandes (> 1200 dp), coloca el `NavigationDrawer` de forma persistente en un `Row` junto al área de contenido principal en lugar de usarlo como un modal deslizable.
- Asegúrate de que el `selectedIndex` cuente únicamente los elementos `NavigationDrawerDestination`, no los widgets de encabezado o divisor de la lista.
- Proporciona etiquetas cortas y descriptivas para cada destino y combina iconos con texto para mayor claridad; los drawers que solo muestran iconos son difíciles de navegar sin etiquetas.

## Ejemplo de Código

```dart
// NavigationDrawer con destinos agrupados
Scaffold(
  drawer: NavigationDrawer(
    selectedIndex: _selectedIndex,
    onDestinationSelected: (index) {
      setState(() => _selectedIndex = index);
      Navigator.pop(context);
    },
    children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(28, 16, 16, 10),
        child: Text('Mail', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      const NavigationDrawerDestination(
        icon: Icon(Icons.inbox_outlined),
        selectedIcon: Icon(Icons.inbox),
        label: Text('Inbox'),
      ),
      const NavigationDrawerDestination(
        icon: Icon(Icons.send_outlined),
        selectedIcon: Icon(Icons.send),
        label: Text('Sent'),
      ),
      const Divider(indent: 28, endIndent: 28),
      const NavigationDrawerDestination(
        icon: Icon(Icons.settings_outlined),
        selectedIcon: Icon(Icons.settings),
        label: Text('Settings'),
      ),
    ],
  ),
  appBar: AppBar(title: const Text('My App')),
  body: const Center(child: Text('Main content')),
)
```

## Widgets Relacionados

- **Drawer** — el widget contenedor de nivel inferior; úsalo cuando necesites contenido de drawer completamente personalizado que no se ajuste al diseño estándar de la lista de destinos.
- **NavigationBar** — alternativa de navegación inferior para pantallas pequeñas con 3–5 destinos.
- **NavigationRail** — navegación lateral para pantallas medianas que permanece visible junto al contenido sin deslizarse.
- **NavigationDrawerDestination** — el widget de elemento de destino individual utilizado dentro de `NavigationDrawer.children`.
