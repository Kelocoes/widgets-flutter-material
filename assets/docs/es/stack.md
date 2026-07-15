# Stack

Un widget que superpone a sus hijos uno encima de otro, lo que permite diseños posicionados y en capas complejos.

## ¿Qué es?

`Stack` es un widget de diseño que dibuja (pinta) a sus hijos en orden de abajo hacia arriba, de modo que el último hijo de la lista aparece encima de todos. Esto lo convierte en la herramienta principal en Flutter para superponer widgets: úsalo para colocar una insignia (badge) sobre un avatar, un botón de acción sobre una imagen o una superposición de degradado (gradient overlay) sobre una foto de fondo.

Los hijos de un `Stack` pueden estar posicionados o no posicionados. Los hijos no posicionados se alinean de acuerdo con la propiedad `alignment` y se dimensionan de acuerdo con la propiedad `fit`. Los hijos posicionados se envuelven en un widget `Positioned` y se colocan mediante offsets explícitos (`top`, `bottom`, `left`, `right`) relativos a los bordes del `Stack`. También puedes usar `Positioned.fill` para hacer que un hijo se estire para llenar todo el `Stack`.

Material Design 3 utiliza capas de manera extensiva para lograr efectos como botones de acción flotantes sobre contenido desplazable, banners de imágenes con texto superpuesto y hojas inferiores (bottom sheets) que se deslizan sobre la vista principal. `Stack` es la primitiva de bajo nivel que permite todos estos patrones.

## Firma del Constructor

```dart
Stack({
  Key? key,
  AlignmentGeometry alignment = AlignmentDirectional.topStart,
  TextDirection? textDirection,
  StackFit fit = StackFit.loose,
  Clip clipBehavior = Clip.hardEdge,
  List<Widget> children = const <Widget>[],
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `alignment` | `AlignmentGeometry` | `AlignmentDirectional.topStart` | Alinea los hijos no posicionados dentro de la pila (stack). |
| `textDirection` | `TextDirection?` | heredado | Resuelve el `start` y `end` de los valores de `AlignmentDirectional`. |
| `fit` | `StackFit` | `StackFit.loose` | Cómo se dimensionan los hijos no posicionados para adaptarse a la pila. |
| `clipBehavior` | `Clip` | `Clip.hardEdge` | Si se recortan los hijos que se dibujan fuera de los límites de la pila. |
| `children` | `List<Widget>` | `const []` | Los widgets a apilar; el último hijo se dibuja encima. |

**Valores de `StackFit`:**

| Valor | Descripción |
|---|---|
| `StackFit.loose` | Los hijos se restringen de forma laxa; pueden ser más pequeños que la pila. |
| `StackFit.expand` | Los hijos son obligados a coincidir con el tamaño completo de la pila. |
| `StackFit.passthrough` | La pila pasa las restricciones de su propio padre directamente a los hijos. |

## Directrices de Uso

- Lista a los hijos en orden de abajo hacia arriba: el primer hijo en `children` aparece al fondo, el último aparece al frente.
- Usa `Positioned.fill` en un hijo no posicionado que deba servir como una capa de fondo a tamaño completo (por ejemplo, una imagen o una superficie coloreada).
- Establece `clipBehavior: Clip.none` solo cuando quieras intencionalmente que los hijos se dibujen fuera de los límites de la pila (por ejemplo, una insignia flotante). Ten en cuenta que esto puede afectar las pruebas de impacto (hit-testing).
- No uses `Stack` simplemente para centrar un widget sobre otro; prefiere `Center` o `Align` para ese propósito.
- Para la accesibilidad, asegúrate de que los elementos interactivos superpuestos no obstruyan los objetivos táctiles de los demás; realiza pruebas con herramientas de lectura de pantalla.
- Evita la anidación profunda de `Stack`, ya que cada capa añade complejidad de dibujo. Prefiere componer con `ClipRRect` o elevación de `Material` para efectos de profundidad.

## Ejemplo de Código

```dart
// An image with a gradient overlay and text label
Stack(
  alignment: Alignment.bottomLeft,
  children: [
    Image.network(
      'https://example.com/photo.jpg',
      width: 300,
      height: 200,
      fit: BoxFit.cover,
    ),
    Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black54],
          ),
        ),
      ),
    ),
    const Padding(
      padding: EdgeInsets.all(12),
      child: Text(
        'Mountain View',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    ),
  ],
)
```

## Widgets Relacionados

- **`Positioned`** — envuelve a un hijo dentro de un `Stack` para colocarlo en un offset específico de los bordes del stack.
- **`Align`** — úsalo dentro de un `Stack` (o independiente) para alinear a un único hijo sin offsets de píxeles explícitos.
- **`IndexedStack`** — una subclase de `Stack` que muestra solo un hijo a la vez según su índice; útil para vistas tipo pestañas sin reconstruir.
- **`OverflowBox`** — permite que un hijo se renderice fuera de los límites de su padre; útil junto con `Stack` para efectos de desbordamiento creativos.
