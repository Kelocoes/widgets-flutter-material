# AppBar

Una barra de aplicaciones superior de Material Design que proporciona un encabezado consistente con un título, control de navegación principal (leading) y botones de acción.

## ¿Qué es?

`AppBar` se coloca en la parte superior de un `Scaffold` a través de la propiedad `Scaffold.appBar` y sirve como la superficie principal de navegación e identidad de marca de una pantalla. Por lo general, muestra el título de la página, un botón de icono principal (flecha de retroceso o menú de hamburguesa) y iconos de acción secundarios al final, como búsqueda o menús de más opciones.

Material Design 3 define cuatro variantes de barras de aplicaciones superiores según cómo se comporta el título al hacer scroll: **CenterAligned**, **Small** (el `AppBar` predeterminado), **Medium** y **Large**. Las variantes medium y large mueven el título a un espacio flexible más grande que se colapsa a medida que el usuario hace scroll, lo cual se implementa en Flutter mediante `SliverAppBar.medium()` and `SliverAppBar.large()`. El `AppBar` estándar cubre la variante small, que siempre está visible.

`AppBar` se integra con `TabBar` a través de su ranura `bottom`, con `FlexibleSpaceBar` para imágenes de héroe con efecto parallax, y con la barra de estado del sistema a través de `systemOverlayStyle`. También inserta automáticamente un botón de retroceso principal cuando se puede regresar en la ruta, lo que lo convierte en el centro neurálgico para la navegación en la mayoría de las aplicaciones Material.

## Firma del Constructor

```dart
AppBar({
  Key? key,
  Widget? leading,
  bool automaticallyImplyLeading = true,
  Widget? title,
  List<Widget>? actions,
  Widget? flexibleSpace,
  PreferredSizeWidget? bottom,
  double? elevation,
  double? scrolledUnderElevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? backgroundColor,
  Color? foregroundColor,
  IconThemeData? iconTheme,
  IconThemeData? actionsIconTheme,
  bool centerTitle = false,
  double? titleSpacing,
  double toolbarOpacity = 1.0,
  double bottomOpacity = 1.0,
  double? toolbarHeight,
  double? leadingWidth,
  TextStyle? toolbarTextStyle,
  TextStyle? titleTextStyle,
  SystemUiOverlayStyle? systemOverlayStyle,
  bool forceMaterialTransparency = false,
  Clip? clipBehavior,
  ScrollNotificationPredicate? notificationPredicate,
  double? actionsPadding,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `title` | `Widget?` | `null` | Widget principal que se muestra en la barra de herramientas, típicamente un `Text`. |
| `leading` | `Widget?` | auto back/menu | Widget que se muestra antes del título; se completa automáticamente con una flecha de retroceso o un icono de menú (drawer). |
| `actions` | `List<Widget>?` | `null` | Widgets que se muestran después del título, típicamente elementos `IconButton`. |
| `bottom` | `PreferredSizeWidget?` | `null` | Widget ubicado debajo de la barra de herramientas (por ejemplo, un `TabBar`). |
| `centerTitle` | `bool` | dependiente de la plataforma | Centra el título; de forma predeterminada es `true` en iOS, `false` en Android. |
| `backgroundColor` | `Color?` | theme surface | Color de fondo del material de la barra de aplicaciones. |
| `foregroundColor` | `Color?` | theme onSurface | Color predeterminado para el texto del título y los iconos. |
| `elevation` | `double?` | `0.0` | Profundidad de la sombra cuando la barra no tiene contenido desplazándose por debajo. |
| `scrolledUnderElevation` | `double?` | `3.0` | Elevación aplicada cuando el contenido se desplaza debajo de la barra. |
| `toolbarHeight` | `double?` | `56.0` | Altura de la sección de la barra de herramientas. |
| `flexibleSpace` | `Widget?` | `null` | Widget apilado detrás de la barra de herramientas (por ejemplo, `FlexibleSpaceBar` para imágenes). |
| `systemOverlayStyle` | `SystemUiOverlayStyle?` | `null` | Controla el brillo y el color de fondo de los iconos de la barra de estado. |

## Pautas de Uso

- Limita `actions` a dos o tres botones de icono; agrupa las acciones adicionales en un `PopupMenuButton` con un icono de tres puntos para mantener la barra despejada.
- Usa `scrolledUnderElevation` para dar profundidad visual cuando el contenido de la página se desplace debajo de la barra; este es el comportamiento recomendado por M3 en lugar de una sombra permanente.
- Para pantallas con imágenes de héroe grandes o encabezados colapsables, reemplaza `AppBar` con `SliverAppBar` dentro de un `CustomScrollView`; usa `SliverAppBar.medium()` o `SliverAppBar.large()` para variantes colapsables de M3.
- Establece `automaticallyImplyLeading: false` solo en pantallas raíz (como la pantalla de inicio) donde no sea apropiado un botón de retroceso o un icono de menú (drawer).
- Haz coincidir `backgroundColor` y `foregroundColor` con el esquema de colores de tu tema en lugar de definir colores fijos (hard-coding), para que la aplicación responda correctamente a los cambios entre modo claro y oscuro.
- Proporciona valores significativos de `semanticLabel` dentro de las acciones de `IconButton` para la accesibilidad de lectores de pantalla; el framework utiliza el texto del tooltip como la etiqueta semántica de forma predeterminada.

## Ejemplo de Código

```dart
// AppBar con título, un icono de menú inicial y dos botones de acción
Scaffold(
  appBar: AppBar(
    leading: const Icon(Icons.menu),
    title: const Text('Home'),
    centerTitle: false,
    actions: [
      IconButton(
        icon: const Icon(Icons.search),
        tooltip: 'Search',
        onPressed: () {},
      ),
      PopupMenuButton<String>(
        onSelected: (value) {},
        itemBuilder: (context) => [
          const PopupMenuItem(value: 'settings', child: Text('Settings')),
          const PopupMenuItem(value: 'help', child: Text('Help')),
        ],
      ),
    ],
  ),
  body: const Center(child: Text('Main content')),
)
```

## Widgets Relacionados

- **SliverAppBar** — una barra de aplicaciones que se desplaza y colapsa para su uso dentro de `CustomScrollView`; soporta las variantes medium y large de M3.
- **TabBar** — se puede colocar en `AppBar.bottom` para agregar navegación por pestañas debajo de la barra de herramientas.
- **PopupMenuButton** — el widget estándar para un menú de desbordamiento de tres puntos en la lista de acciones.
- **FlexibleSpaceBar** — utilizado con `SliverAppBar` para crear una imagen de héroe colapsable detrás de la barra de herramientas.
