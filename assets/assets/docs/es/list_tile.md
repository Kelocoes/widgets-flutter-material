# ListTile

Un elemento de lista de una sola fila de Material Design 3 que proporciona un diseño estandarizado para un widget inicial (leading), un título, un subtítulo y un widget final (trailing).

## ¿Qué es?

`ListTile` es uno de los widgets más utilizados en Flutter. Renderiza una fila de altura fija que sigue la especificación de Material Design para elementos de lista, manejando automáticamente el espaciado (padding) y la alineación entre un elemento inicial (icono o avatar), un título principal, un subtítulo opcional y un elemento final opcional (icono, interruptor o texto).

En Material Design 3, los elementos de lista se utilizan dentro de contenedores desplazables `ListView` para presentar colecciones de datos relacionados — contactos, configuraciones, mensajes o resultados. M3 define tres variantes de línea: de una línea (solo título), de dos líneas (título + subtítulo) y de tres líneas (título + subtítulo de dos líneas). `ListTile` admite las tres a través de las propiedades `subtitle` e `isThreeLine`.

`ListTile` se integra con los efectos de ondas de tinta (ink effects) de Material: cuando se proporciona `onTap`, la celda muestra un efecto splash de ondas que respeta la forma (`shape`) de la celda. También adapta su espaciado interno y altura al `ListTileTheme` definido en el `ThemeData` de la aplicación, lo que facilita el diseño consistente de todas las celdas sin tener que modificar cada una de ellas.

## Constructor Signature

```dart
ListTile({
  Key? key,
  Widget? leading,
  Widget? title,
  Widget? subtitle,
  Widget? trailing,
  bool isThreeLine = false,
  bool? dense,
  VisualDensity? visualDensity,
  ShapeBorder? shape,
  ListTileStyle? style,
  Color? selectedColor,
  Color? iconColor,
  Color? textColor,
  EdgeInsetsGeometry? contentPadding,
  bool enabled = true,
  GestureTapCallback? onTap,
  GestureLongPressCallback? onLongPress,
  bool selected = false,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Color? tileColor,
  Color? selectedTileColor,
  bool? enableFeedback,
  double? horizontalTitleGap,
  double? minVerticalPadding,
  double? minLeadingWidth,
  ListTileTitleAlignment? titleAlignment,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `title` | `Widget?` | `null` | Contenido principal, típicamente un widget `Text`. |
| `subtitle` | `Widget?` | `null` | Contenido secundario que se muestra debajo del título. |
| `leading` | `Widget?` | `null` | Widget mostrado antes del título (icono, avatar, imagen). |
| `trailing` | `Widget?` | `null` | Widget mostrado después del título (icono, interruptor, casilla de verificación). |
| `onTap` | `GestureTapCallback?` | `null` | Callback cuando se toca la celda; habilita el efecto visual de ondas de tinta (ink ripple). |
| `selected` | `bool` | `false` | Si es `true`, renderiza el título y los iconos en `selectedColor` (o el color primario del tema). |
| `tileColor` | `Color?` | `null` | Color de fondo cuando la celda no está seleccionada. |
| `selectedTileColor` | `Color?` | `null` | Color de fondo cuando `selected` es `true`. |
| `dense` | `bool?` | `null` | Si es `true`, reduce la altura vertical de la celda para listas más densas. |
| `isThreeLine` | `bool` | `false` | Fuerza a la celda a reservar espacio para tres líneas de texto. |
| `contentPadding` | `EdgeInsetsGeometry?` | `EdgeInsets.symmetric(horizontal: 16)` | Espaciado interno entre el borde de la celda y su contenido. |
| `shape` | `ShapeBorder?` | `null` | Forma del efecto splash de ondas de tinta y forma de fondo de la celda. |

## Usage Guidelines

- Utiliza `ListTile` dentro de un `ListView` o `Column` para mostrar colecciones de elementos — proporciona de fábrica el espaciado correcto de M3 y objetivos táctiles adecuados.
- Proporciona siempre `onTap` (incluso si está vacío) para habilitar el efecto de ondas de tinta que comunica interactividad al usuario.
- Utiliza `leading` con un `CircleAvatar` or `Icon` para distinguir visualmente los elementos; mantén el widget inicial dentro del ancho estándar de 40 dp.
- Para elementos que realizan navegación, combina `ListTile` con un icono final `Icon(Icons.chevron_right)` para indicar que al tocar se abrirá una nueva pantalla.
- Establece `selected: true` y `selectedTileColor` juntos para resaltar el elemento activo en una lista de navegación o en un menú lateral (drawer).
- Evita colocar demasiado contenido en `subtitle` — mantenlo en una o dos líneas. Si necesitas más detalle, navega a una pantalla de detalles al tocar.

## Code Example

```dart
// A contact-style list tile with avatar, name, and phone number
ListTile(
  leading: const CircleAvatar(
    child: Text('AB'),
  ),
  title: const Text('Alice Brown'),
  subtitle: const Text('+1 (555) 000-0000'),
  trailing: const Icon(Icons.call),
  onTap: () {
    // Handle call action
  },
)
```

## Related Widgets

- **ExpansionTile** — un `ListTile` que se expande para mostrar widgets hijos adicionales cuando se toca; útil para secciones estilo acordeón.
- **CheckboxListTile** — un `ListTile` con una casilla de verificación (`Checkbox`) incorporada como widget final; maneja el estado de selección automáticamente.
- **SwitchListTile** — un `ListTile` con un interruptor (`Switch`) incorporado; comúnmente utilizado en pantallas de configuración.
- **CircleAvatar** — el widget estándar para el espacio de `leading` cuando se muestran imágenes de perfil de usuario o iniciales.
