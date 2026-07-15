# Drawer

Un panel de navegación de Material Design que se desliza desde el costado de un `Scaffold` para exponer los destinos principales de la aplicación.

## ¿Qué es?

El widget `Drawer` es un panel lateral que se desliza horizontalmente desde el borde izquierdo (o derecho) de la pantalla, generalmente activado al tocar un icono de hamburguesa en el `AppBar`. Se conecta a un `Scaffold` a través de sus propiedades `drawer` o `endDrawer` y se utiliza para dar a los usuarios acceso a enlaces de navegación, configuraciones y otras secciones de la aplicación que no necesitan estar constantemente visibles.

En Material Design 3, los cajones de navegación (drawers) son más adecuados para aplicaciones con cinco o más destinos de nivel superior, o siempre que la barra de navegación se vuelva demasiado sobrecargada. El drawer presenta un panel de altura completa que se superpone al área de contenido principal, manteniendo limpio el diseño principal. En pantallas más grandes, un cajón de navegación también se puede hacer persistente, permaneciendo visible de forma permanente junto al contenido.

El widget `Drawer` en sí mismo es un contenedor simple; lo llenas con un `ListView` (que generalmente comienza con un `DrawerHeader` o `UserAccountsDrawerHeader`) seguido de widgets `ListTile` para cada destino. Llamar a `Navigator.pop(context)` dentro del callback de una casilla cierra el drawer después de la navegación.

## Firma del Constructor

```dart
Drawer({
  Key? key,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  double? width,
  Widget? child,
  String? semanticLabel,
  Clip? clipBehavior,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `child` | `Widget?` | `null` | El widget que se muestra dentro del drawer, generalmente un `ListView`. |
| `width` | `double?` | `304.0` | Ancho horizontal del panel del drawer. |
| `backgroundColor` | `Color?` | theme surface | Color de fondo del contenedor del drawer. |
| `elevation` | `double?` | `1.0` | Profundidad de la sombra en la coordenada Z del panel. |
| `shadowColor` | `Color?` | theme shadowColor | Color de la sombra paralela proyectada por el drawer. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | Capa de tinte aplicada a la superficie para indicar elevación en M3. |
| `shape` | `ShapeBorder?` | rounded right corners | Forma del contorno del panel; se utiliza para aplicar esquinas redondeadas. |
| `clipBehavior` | `Clip?` | `Clip.hardEdge` | Define si el contenido secundario se recorta según el límite de la forma. |
| `semanticLabel` | `String?` | system default | Etiqueta de accesibilidad anunciada cuando el drawer se abre o se cierra. |

## Pautas de Uso

- Asigna el drawer a `Scaffold.drawer` para el acceso por el lado izquierdo; usa `Scaffold.endDrawer` para drawers del lado derecho (útil para filtros o menús secundarios).
- Cierra siempre el drawer después de que el usuario seleccione un destino llamando a `Navigator.pop(context)` o `Scaffold.of(context).closeDrawer()` para evitar dejar la superposición abierta.
- Prefiere `NavigationDrawer` (la variante específica de M3) en lugar de un `Drawer` base cuando desees destacar el destino seleccionado y utilizar el estilo visual estándar de M3.
- Llena el drawer con un `DrawerHeader` o `UserAccountsDrawerHeader` en la parte superior, seguido de elementos `ListTile`; esto coincide con la estructura recomendada de Material Design.
- Establece `semanticLabel` en una cadena localizada (por ejemplo, `"Menú de navegación"`) para que los lectores de pantalla anuncien correctamente el panel al abrirse.
- Evita colocar demasiados elementos en el drawer sin agruparlos con widgets `Divider`; las listas largas y sin estructura son difíciles de explorar visualmente.

## Ejemplo de Código

```dart
// Scaffold con un cajón de navegación que contiene dos destinos
Scaffold(
  appBar: AppBar(title: const Text('My App')),
  drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color: Colors.blue),
          child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Home'),
          onTap: () => Navigator.pop(context),
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text('Settings'),
          onTap: () => Navigator.pop(context),
        ),
      ],
    ),
  ),
  body: const Center(child: Text('Main content')),
)
```

## Widgets Relacionados

- **NavigationDrawer** — el drawer específico de Material 3 con indicadores de selección incorporados y elementos `NavigationDrawerDestination`; se prefiere para aplicaciones nuevas.
- **NavigationBar** — alternativa de navegación inferior para aplicaciones con 3–5 destinos en pantallas pequeñas.
- **NavigationRail** — navegación lateral para pantallas medianas y grandes que permanece permanentemente visible junto al contenido.
- **DrawerHeader** — un widget de encabezado temático diseñado para ubicarse en la parte superior de la lista secundaria de un `Drawer`.
