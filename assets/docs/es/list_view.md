# ListView

Una lista lineal de widgets desplazable que renderiza elementos de forma eficiente bajo demanda, siguiendo los patrones de componentes de lista de Material Design.

## ¿Qué es?

`ListView` es el widget de desplazamiento más utilizado en Flutter. Organiza a sus hijos uno tras otro a lo largo de la dirección de desplazamiento (vertical por defecto) y proporciona un desplazamiento suave guiado por físicas. `ListView` está construido sobre la arquitectura de slivers, lo que significa que solo mantiene en memoria los elementos visibles (más un área de caché), lo que lo hace eficiente para listas arbitrariamente largas.

`ListView` tiene cuatro constructores nombrados adaptados a diferentes casos de uso. El constructor por defecto acepta una lista explícita de hijos y es el mejor para listas cortas y estáticas. `ListView.builder` genera hijos de forma diferida (lazy) usando un callback `itemBuilder`: solo se crean los elementos cercanos al viewport visible, lo que lo hace ideal para cientos o miles de elementos. `ListView.separated` es como `ListView.builder` pero inserta un widget separador entre cada elemento, ideal para divisores o espaciados. `ListView.custom` acepta un `SliverChildDelegate` para un control completo sobre la gestión de los hijos.

En Material Design 3, las listas son un patrón fundamental para mostrar colecciones de elementos relacionados como contactos, mensajes, filas de configuración y entradas de navegación. El widget `ListTile` de Flutter está diseñado específicamente para servir como hijo de un `ListView` e implementa las especificaciones de elementos de lista de M3.

## Firma del Constructor

```dart
// Constructor nombrado con carga diferida (el más común)
ListView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  required NullableIndexedWidgetBuilder itemBuilder,
  int? itemCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  double? cacheExtent,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `scrollDirection` | `Axis` | `Axis.vertical` | El eje a lo largo del cual se desplaza la lista. |
| `reverse` | `bool` | `false` | Si es true, los elementos se organizan de abajo hacia arriba (o de derecha a izquierda). |
| `controller` | `ScrollController?` | `null` | Se usa para controlar y observar la posición de desplazamiento. |
| `physics` | `ScrollPhysics?` | por defecto de la plataforma | Define el comportamiento de desplazamiento (por ejemplo, `BouncingScrollPhysics` en iOS, `ClampingScrollPhysics` en Android). |
| `shrinkWrap` | `bool` | `false` | Si es true, la lista se dimensiona a la altura total de sus hijos. Desactiva la carga diferida; úsalo con moderación. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Introduce márgenes (insets) en el contenido de la lista. Se adapta automáticamente a las áreas seguras (safe areas) de `MediaQuery`. |
| `itemExtent` | `double?` | `null` | Si se proporciona, todos los elementos tienen esta dimensión fija, lo que mejora significativamente el rendimiento del desplazamiento. |
| `itemBuilder` | `NullableIndexedWidgetBuilder` | requerido (builder) | Construye cada elemento de la lista por índice; devuelve `null` para finalizar la lista. |
| `itemCount` | `int?` | `null` | Número total de elementos. Si es null, la lista es infinita hasta que `itemBuilder` devuelva `null`. |
| `cacheExtent` | `double?` | `null` | Píxeles fuera del viewport que se mantienen vivos para reducir los tirones (jank) durante un desplazamiento rápido. |
| `separatorBuilder` | `IndexedWidgetBuilder` | requerido (separated) | Construye el widget separador entre elementos; solo disponible en `ListView.separated`. |

## Directrices de Uso

- Prefiere siempre `ListView.builder` sobre el constructor por defecto para listas con más de ~20 elementos; construye solo los elementos visibles, manteniendo bajo el uso de memoria.
- Establece `itemExtent` cuando todos los elementos de la lista tengan la misma altura; esto permite que Flutter evite medir cada elemento y acelere significativamente el desplazamiento.
- Evita usar `shrinkWrap: true` dentro de un `Column` u otro contenedor desplazable a menos que sea absolutamente necesario; obliga a organizar todos los elementos a la vez, anulando los beneficios de la carga diferida y causando tirones (jank).
- Para listas de Material Design 3, usa `ListTile` como valor de retorno de tu `itemBuilder`; maneja iconos principales (leading), títulos, subtítulos y widgets finales (trailing) con el espaciado y la tipografía correctos de M3.
- Agrega funcionalidad de desplazamiento a un índice o desplazamiento a un offset a través de un `ScrollController` en lugar de un reemplazo programático de widgets; esto preserva la posición y el estado del desplazamiento.
- Asegura que cada elemento de la lista tenga una altura de objetivo táctil mínima de 48 dp (estándar de M3) para cumplir con las normas de accesibilidad.

## Ejemplo de Código

```dart
// A contact list built lazily with separators
ListView.separated(
  padding: const EdgeInsets.symmetric(vertical: 8),
  itemCount: contacts.length,
  separatorBuilder: (context, index) => const Divider(height: 1),
  itemBuilder: (context, index) {
    final contact = contacts[index];
    return ListTile(
      leading: CircleAvatar(child: Text(contact.initials)),
      title: Text(contact.name),
      subtitle: Text(contact.phone),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => openContact(contact),
    );
  },
)
```

## Widgets Relacionados

- **`GridView`** — la contraparte bidimensional de `ListView`; organiza a los hijos en filas y columnas.
- **`SingleChildScrollView`** — úsalo para un área desplazable con un conjunto pequeño y estático de hijos (por ejemplo, un formulario); envuelve un `Column` en lugar de construirse de forma diferida.
- **`CustomScrollView`** — úsalo cuando necesites mezclar listas, cuadrículas, encabezados y otros slivers en una sola vista de desplazamiento.
- **`ListTile`** — el widget estándar para elementos de lista de Material Design 3; funciona perfectamente como hijo de `ListView`.
