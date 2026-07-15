# AnimatedList

Un widget de lista con desplazamiento que anima la inserción y eliminación de elementos, proporcionando transiciones visuales fluidas y basadas en físicas cuando cambia el contenido de la lista.

## ¿Qué es?

`AnimatedList` es una variante de `ListView` que hace que los elementos aparezcan y desaparezcan con animaciones personalizadas en lugar de mostrarse o desaparecer abruptamente. Cuando agregas un elemento, llamas a `AnimatedListState.insertItem` y el framework llama a tu `itemBuilder` con un token `Animation<double>` que usas para manejar una transición de widget (como `SizeTransition`, `FadeTransition` o `SlideTransition`). Cuando eliminas un elemento, llamas a `AnimatedListState.removeItem`, lo cual llama a un constructor independiente con el estado final del elemento y una animación de salida.

Se accede al `AnimatedListState` a través de una `GlobalKey<AnimatedListState>`, la cual debe pasarse al parámetro `key` del `AnimatedList`. Este objeto de estado es la única forma de activar inserciones y eliminaciones animadas; la manipulación directa de los datos subyacentes sin pasar por el estado causará desajustes y errores.

Material Design 3 recomienda un movimiento que se sienta natural y con propósito. Para cambios en listas, usa transiciones cortas y sutilmente suavizadas (150–250 ms) para que los usuarios entiendan qué cambió sin distraerse. `AnimatedList` combinado con las transiciones de M3 proporciona una manera elegante de animar cambios en colecciones que coincide con los principios de movimiento de M3.

## Firma del Constructor

```dart
AnimatedList({
  Key? key,
  required AnimatedListItemBuilder itemBuilder,
  int initialItemCount = 0,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  Clip clipBehavior = Clip.hardEdge,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `key` | `GlobalKey<AnimatedListState>` | — | Requerido para acceder a `insertItem` y `removeItem` en el estado. |
| `itemBuilder` | `AnimatedListItemBuilder` | requerido | Construye cada elemento de lista visible; recibe el `BuildContext`, el `index` del elemento y un `Animation<double>`. |
| `initialItemCount` | `int` | `0` | El número de elementos presentes cuando la lista se construye por primera vez (no animado). |
| `scrollDirection` | `Axis` | `Axis.vertical` | La dirección de desplazamiento principal de la lista. |
| `reverse` | `bool` | `false` | Si es true, los elementos se desplazan de abajo hacia arriba. |
| `controller` | `ScrollController?` | `null` | Se utiliza para controlar mediante programación la posición de desplazamiento. |
| `physics` | `ScrollPhysics?` | por defecto de la plataforma | Cómo responde la lista a los gestos de desplazamiento del usuario. |
| `shrinkWrap` | `bool` | `false` | Si es true, la lista se dimensiona a la altura de su contenido. Desactiva la carga diferida (lazy loading). |
| `padding` | `EdgeInsetsGeometry?` | `null` | Espaciado (padding) alrededor del área de contenido de la lista. |

## Directrices de Uso

- Almacena siempre la `GlobalKey<AnimatedListState>` en el estado de un `StatefulWidget` para que persista entre reconstrucciones; no la crees dentro del método `build`.
- Al eliminar un elemento, llama a `removeItem` antes de eliminar los datos de tu lista subyacente; la función de callback del constructor necesita renderizar el elemento una última vez con la animación de salida.
- Mantén las animaciones de inserción/eliminación cortas (150–300 ms) y usa curvas de suavizado estándar de M3 (`Easing.standard` o `Easing.emphasizedDecelerate`) para asegurar que las transiciones se sientan pulidas sin ser lentas.
- Combina `SizeTransition` with `FadeTransition` para una entrada/salida de elementos de lista con sensación natural: el tamaño hace aparecer el elemento mientras que el desvanecimiento suaviza la aparición.
- Para listas donde muchos elementos cambian simultáneamente (por ejemplo, reordenamiento, filtrado), considera usar `AnimatedList` con operaciones en lote o cambia a paquetes de `implicitly_animated_list` para animaciones basadas en diferencias (diff).
- Actualiza siempre tu modelo de datos y llama a `insertItem`/`removeItem` en el mismo paso lógico; mantén el modelo y el estado de la lista sincronizados.

## Ejemplo de Código

```dart
// An animated to-do list with add and remove transitions
final _listKey = GlobalKey<AnimatedListState>();
final _items = <String>[];

void _addItem(String text) {
  final index = _items.length;
  _items.insert(index, text);
  _listKey.currentState!.insertItem(index, duration: const Duration(milliseconds: 300));
}

void _removeItem(int index) {
  final removed = _items.removeAt(index);
  _listKey.currentState!.removeItem(
    index,
    (context, animation) => SizeTransition(
      sizeFactor: animation,
      child: ListTile(title: Text(removed)),
    ),
    duration: const Duration(milliseconds: 200),
  );
}

Widget build(BuildContext context) {
  return AnimatedList(
    key: _listKey,
    initialItemCount: _items.length,
    itemBuilder: (context, index, animation) {
      return SizeTransition(
        sizeFactor: animation,
        child: ListTile(
          title: Text(_items[index]),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _removeItem(index),
          ),
        ),
      );
    },
  );
}
```

## Widgets Relacionados

- **`ListView`** — úsalo cuando los elementos sean estáticos o se actualicen sin animaciones por elemento; es más simple y rápido que `AnimatedList`.
- **`SizeTransition`** / **`FadeTransition`** / **`SlideTransition`** — los widgets de animación estándar utilizados dentro del `itemBuilder` de `AnimatedList` para manejar los efectos de inserción y eliminación.
- **`AnimatedListState`** — el objeto de estado al que se accede a través de `GlobalKey`; expone los métodos `insertItem` y `removeItem`.
- **`ReorderableListView`** — úsalo cuando necesites la funcionalidad de arrastrar para reordenar con animaciones integradas en lugar de una gestión explícita de inserción/eliminación.
