# SearchBar

Una entrada de búsqueda de Material Design 3 que proporciona un campo de texto con estilo y persistente para ingresar consultas de búsqueda con widgets de acción opcionales al inicio y al final.

## ¿Qué es?

El widget `SearchBar` es la implementación en Flutter del componente de barra de búsqueda de Material Design 3. Se representa como un contenedor redondeado y elevado que alberga un campo de entrada de texto, un icono de búsqueda predeterminado al inicio y espacio para widgets de acción al final, como un botón de micrófono o un avatar. A diferencia de un `TextField` de propósito general, `SearchBar` está diseñado específicamente para interacciones de búsqueda y cuenta de fábrica con los tokens correctos de forma, elevación y color de M3.

`SearchBar` funciona en conjunto con `SearchAnchor`, el cual asocia la barra a una vista de búsqueda flotante o a pantalla completa. `SearchAnchor.bar` es un constructor de conveniencia que crea un `SearchBar` que abre automáticamente un `SearchView` con sugerencias de búsqueda al ser tocado. Este patrón de dos partes reemplaza al antiguo enfoque de `showSearch()`, ofreciendo una experiencia más integrada y animada que se alinea con las especificaciones de búsqueda de M3.

En su uso independiente, `SearchBar` se comporta de manera muy similar a un `TextField`: puede asociarle un `SearchController` (una subclase de `TextEditingController`) para leer la consulta actual, escuchar cambios y abrir o cerrar mediante programación la vista asociada. El widget es siempre sin estado (stateless) con respecto al contenido del texto; el widget padre o el `SearchController` gestionan el estado.

## Firma del Constructor

```dart
SearchBar({
  Key? key,
  SearchController? controller,
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  ValueChanged<String>? onChanged,
  ValueChanged<String>? onSubmitted,
  VoidCallback? onTap,
  GestureTapOutsideCallback? onTapOutside,
  FocusNode? focusNode,
  bool autofocus = false,
  String? hintText,
  Widget? leading,
  Iterable<Widget>? trailing,
  EdgeInsetsGeometry? padding,
  WidgetStateProperty<Color?>? backgroundColor,
  WidgetStateProperty<double?>? elevation,
  WidgetStateProperty<Color?>? shadowColor,
  WidgetStateProperty<Color?>? surfaceTintColor,
  WidgetStateProperty<Color?>? overlayColor,
  WidgetStateProperty<BorderSide?>? side,
  WidgetStateProperty<OutlinedBorder?>? shape,
  WidgetStateProperty<EdgeInsetsGeometry?>? textCapitalization,
  TextStyle? textStyle,
  TextStyle? hintStyle,
  BoxConstraints? constraints,
  bool? autoDisposeController,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `controller` | `SearchController?` | `null` | Controla el texto y el estado abierto/cerrado de la vista de búsqueda asociada. |
| `hintText` | `String?` | `null` | Texto de sugerencia (placeholder) que se muestra dentro de la barra cuando no se ha ingresado ninguna consulta. |
| `leading` | `Widget?` | icono de búsqueda | Widget que se muestra al inicio de la barra, típicamente un `Icon(Icons.search)`. |
| `trailing` | `Iterable<Widget>?` | `null` | Widgets que se muestran al final de la barra (por ejemplo, botón de micrófono, avatar, botón para limpiar texto). |
| `onChanged` | `ValueChanged<String>?` | `null` | Se llama cada vez que cambia el texto de la consulta. |
| `onSubmitted` | `ValueChanged<String>?` | `null` | Se llama cuando el usuario envía la consulta (presiona el botón de acción del teclado). |
| `onTap` | `VoidCallback?` | `null` | Se llama cuando se toca la barra, típicamente para abrir una vista de búsqueda o navegar. |
| `backgroundColor` | `WidgetStateProperty<Color?>?` | `surface` del tema | Color de fondo, controlable por estado de material. |
| `elevation` | `WidgetStateProperty<double?>?` | `3.0` | Elevación de la sombra del contenedor de la barra de búsqueda. |
| `padding` | `EdgeInsetsGeometry?` | simétrico 8 dp | Relleno interno alrededor del contenido de la barra. |
| `shape` | `WidgetStateProperty<OutlinedBorder?>?` | estadio (stadium) | La forma del borde del contenedor de la barra. |
| `constraints` | `BoxConstraints?` | `null` | Restricciones de tamaño aplicadas a la barra. Útil para establecer un ancho máximo fijo. |

## Directrices de Uso

- Use `SearchBar` para una entrada de búsqueda persistente que siempre esté visible en la pantalla (por ejemplo, en la parte superior de una página de exploración o descubrimiento). Para búsquedas que inician una experiencia a pantalla completa desde un menú o icono, use `SearchAnchor` con `SearchAnchor.bar`.
- Establezca un `hintText` descriptivo (por ejemplo, `'Buscar recetas...'`) para comunicar el alcance de la búsqueda inmediatamente sin necesidad de etiquetas.
- Añada un botón para limpiar el texto como widget final (`trailing`) que aparezca solo cuando haya texto escrito, proporcionando a los usuarios una forma rápida de restablecer la consulta.
- Evite incrustar `SearchBar` dentro de otro widget desplazable sin las restricciones adecuadas; la barra debe permanecer anclada y visible mientras el usuario se desplaza por los resultados.
- Por motivos de accesibilidad, asegúrese de que el icono de búsqueda y cualquier icono final tengan etiquetas `Tooltip` o `Semantics` para que los lectores de pantalla puedan describir cada acción.
- En pantallas anchas (tabletas, computadoras de escritorio), restrinja el ancho de la barra usando `constraints: BoxConstraints(maxWidth: 600)` para evitar que ocupe todo el ancho de la pantalla, lo que dificulta la legibilidad.

## Ejemplo de Código

```dart
// Standalone SearchBar with a clear button
final SearchController _searchController = SearchController();

SearchBar(
  controller: _searchController,
  hintText: 'Search products...',
  leading: const Icon(Icons.search),
  trailing: [
    ValueListenableBuilder<TextEditingValue>(
      valueListenable: _searchController,
      builder: (context, value, _) {
        return value.text.isEmpty
            ? const SizedBox.shrink()
            : IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () => _searchController.clear(),
              );
      },
    ),
  ],
  onChanged: (String query) {
    // Filter results
  },
)

// SearchBar integrated with SearchAnchor for suggestions
SearchAnchor.bar(
  barHintText: 'Search...',
  suggestionsBuilder: (context, controller) {
    return ['Apple', 'Banana', 'Cherry']
        .where((s) => s.toLowerCase().contains(controller.text.toLowerCase()))
        .map((s) => ListTile(
              title: Text(s),
              onTap: () => controller.closeView(s),
            ))
        .toList();
  },
)
```

## Widgets Relacionados

- **SearchAnchor** — se asocia con `SearchBar` para abrir una vista de búsqueda flotante o a pantalla completa que contiene sugerencias o resultados.
- **TextField** — una entrada de texto de propósito general; utilícela cuando necesite un control de diseño completo y no se requiera el estilo de búsqueda de M3.
- **AppBar** con `actions` — el enfoque clásico para incrustar un icono de búsqueda que navega a una ruta de búsqueda a pantalla completa a través de `showSearch()`.
- **Autocomplete** — envuelve un `TextField` con un menú desplegable de sugerencias; una alternativa a `SearchAnchor` para interfaces de sugerencias más sencillas.
