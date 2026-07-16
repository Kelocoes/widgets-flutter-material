# BottomAppBar

Una barra de aplicaciones inferior de Material Design que ancla la navegación y las acciones principales en la parte inferior de un `Scaffold`.

## ¿Qué es?

`BottomAppBar` se coloca en la parte inferior de un `Scaffold` a través de la propiedad `Scaffold.bottomNavigationBar`. A diferencia de `NavigationBar` (que se dedica a cambiar entre destinos de nivel superior), `BottomAppBar` está diseñado para albergar una combinación de iconos de navegación y una acción principal; de manera más común, un `FloatingActionButton` que se acopla a la barra a través de un recorte o muesca (notch).

En Material Design 3, la barra de aplicaciones inferior se rediseñó con una altura fija y una ranura `child` incorporada para su contenido. El `FloatingActionButton` se posiciona por separado a través de `Scaffold.floatingActionButton` y `Scaffold.floatingActionButtonLocation`; la muesca se dibuja automáticamente cuando estableces `shape` en `CircularNotchedRectangle()`. La especificación de M3 recomienda colocar no más de cuatro botones de icono dentro de la barra junto al FAB.

`BottomAppBar` es muy útil para pantallas donde los usuarios necesitan acceso rápido tanto a acciones contextuales como a una acción principal prominente (por ejemplo, un botón de redacción en una aplicación de mensajería). Para el cambio puro de destinos, `NavigationBar` es la mejor opción.

## Firma del Constructor

```dart
BottomAppBar({
  Key? key,
  Color? color,
  double? elevation,
  NotchedShape? shape,
  Clip clipBehavior = Clip.none,
  double notchMargin = 4.0,
  Widget? child,
  bool? padding,
  double? height,
  Color? surfaceTintColor,
  Color? shadowColor,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `child` | `Widget?` | `null` | El contenido de la barra, generalmente un `Row` de widgets `IconButton`. |
| `color` | `Color?` | theme surfaceContainer | Color de fondo de la barra. |
| `elevation` | `double?` | `3.0` | Profundidad de la sombra debajo de la barra. |
| `height` | `double?` | `80.0` | Altura vertical de la barra. |
| `shape` | `NotchedShape?` | `null` | Forma de la muesca cortada en la barra para un FAB (por ejemplo, `CircularNotchedRectangle()`). |
| `notchMargin` | `double` | `4.0` | Espacio en píxeles lógicos entre el borde de la muesca y el FAB. |
| `clipBehavior` | `Clip` | `Clip.none` | Cómo recortar el contenido en los bordes de la barra. |
| `surfaceTintColor` | `Color?` | theme surfaceTint | Capa de tinte M3 utilizada para indicar elevación. |
| `shadowColor` | `Color?` | theme shadowColor | Color de la sombra paralela debajo de la barra. |

## Pautas de Uso

- Posiciona el `FloatingActionButton` usando `Scaffold.floatingActionButtonLocation = FloatingActionButtonLocation.endDocked` o `centerDocked` cuando desees acoplarlo en la muesca de `BottomAppBar`.
- Establece `shape: const CircularNotchedRectangle()` para crear el recorte para el FAB; sin una forma, la barra se representa como un rectángulo plano sin muesca.
- Mantén el número de botones de icono en la barra en un máximo de cuatro para que no se vea demasiado sobrecargada.
- No uses `BottomAppBar` como reemplazo de `NavigationBar`. Es mejor para pantallas con acciones contextuales, no para la navegación de nivel superior.
- Establece `elevation` en `0` si deseas que la barra se integre perfectamente con el fondo, o usa el valor predeterminado para elevarla visualmente por encima del contenido.
- En M3, prefiere `BottomAppBar` con un hijo `Row` sobre el patrón antiguo de usar `BottomNavigationBar` para barras inferiores orientadas a acciones.

## Ejemplo de Código

```dart
// BottomAppBar con botones de icono y un FAB acoplado
Scaffold(
  bottomNavigationBar: BottomAppBar(
    shape: const CircularNotchedRectangle(),
    notchMargin: 8.0,
    child: Row(
      children: [
        IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        IconButton(icon: const Icon(Icons.favorite_outline), onPressed: () {}),
        IconButton(icon: const Icon(Icons.share), onPressed: () {}),
      ],
    ),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: const Icon(Icons.add),
  ),
  floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
  body: const Center(child: Text('Main content')),
)
```

## Widgets Relacionados

- **NavigationBar** — úsalo para cambiar entre destinos de nivel superior; `BottomAppBar` es para barras orientadas a acciones con un FAB.
- **FloatingActionButton** — el botón de acción principal que se acopla en la muesca de `BottomAppBar`.
- **AppBar** — la contraparte superior de la pantalla para títulos, navegación principal y acciones.
- **NavigationDrawer** — alternativa para aplicaciones con muchos destinos de navegación que no caben en una barra inferior.
