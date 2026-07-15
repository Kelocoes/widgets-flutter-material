# CircleAvatar

Un contenedor circular de Material Design utilizado para representar la identidad de un usuario a través de una imagen de perfil, iniciales o un icono.

## ¿Qué es?

`CircleAvatar` es un widget simple pero altamente práctico que renderiza un área circular rellena con un color de fondo o una imagen. Se utiliza con mayor frecuencia para mostrar la foto de perfil de un usuario en elementos de lista, barras de aplicación, comentarios y tarjetas de contacto. Cuando la imagen de perfil no está disponible o no se puede cargar, el avatar recurre con elegancia a un `backgroundColor` con un widget `child` — normalmente un `Text` con las iniciales del usuario o un `Icon`.

Material Design 3 utiliza avatares circulares de forma extensiva en celdas de lista (list tiles), cajones de navegación (navigation drawers), menús de cuenta y el nuevo `NavigationDrawerDestination`. El radio estándar del avatar es de 20 dp para los elementos de lista y hasta 40 dp para los encabezados de perfil. El `CircleAvatar` de Flutter maneja el recorte circular automáticamente a través de un `ClipOval` interno, por lo que no es necesario aplicar el recorte manualmente.

La propiedad `foregroundImage` tiene prioridad sobre `backgroundImage` cuando se proporcionan ambas. Si `foregroundImage` no se puede cargar, recurre a `backgroundImage` y, en última instancia, a `backgroundColor` con `child`.

## Constructor Signature

```dart
CircleAvatar({
  Key? key,
  Widget? child,
  Color? backgroundColor,
  ImageProvider<Object>? backgroundImage,
  ImageProvider<Object>? foregroundImage,
  ImageErrorListener? onBackgroundImageError,
  ImageErrorListener? onForegroundImageError,
  Color? foregroundColor,
  double? radius,
  double? minRadius,
  double? maxRadius,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | Widget renderizado dentro del círculo; típicamente un `Text` con iniciales o un `Icon`. |
| `radius` | `double?` | `20.0` | Radio del círculo en píxeles lógicos. Determina el tamaño general. |
| `backgroundColor` | `Color?` | `colorScheme.primaryContainer` | Color de fondo que se muestra cuando no hay una imagen o mientras se carga la imagen. |
| `foregroundColor` | `Color?` | `colorScheme.onPrimaryContainer` | Color predeterminado aplicado al texto o icono del widget `child`. |
| `backgroundImage` | `ImageProvider?` | `null` | Imagen dibujada como fondo del avatar (por ejemplo, `NetworkImage`, `AssetImage`). |
| `foregroundImage` | `ImageProvider?` | `null` | Imagen dibujada sobre `backgroundImage`; tiene prioridad si se configuran ambas. |
| `onBackgroundImageError` | `ImageErrorListener?` | `null` | Callback cuando `backgroundImage` no se puede cargar. |
| `onForegroundImageError` | `ImageErrorListener?` | `null` | Callback cuando `foregroundImage` no se puede cargar. |
| `minRadius` | `double?` | `null` | Radio mínimo cuando `radius` es nulo; utilizado con diseños basados en flex. |
| `maxRadius` | `double?` | `null` | Radio máximo cuando `radius` es nulo; utilizado con diseños basados en flex. |

## Usage Guidelines

- Proporciona siempre un `child` de respaldo (iniciales o icono) y un `backgroundColor` para cuando no se pueda cargar una imagen, asegurando que el avatar siempre tenga contenido significativo.
- Deriva el `backgroundColor` de `Theme.of(context).colorScheme` — por ejemplo, alternar entre `primaryContainer` y `secondaryContainer` para diferentes usuarios en una lista de contactos crea variedad visual sin usar colores personalizados.
- Mantén consistentes los tamaños de los avatares dentro de un contexto dado: utiliza un radio de 20 dp (diámetro de 40 dp) para celdas de lista y burbujas de chat, y un radio de 40 dp (diámetro de 80 dp) para encabezados de perfil.
- No recortes manualmente el contenido colocado dentro de un `CircleAvatar` — el widget maneja el recorte internamente. Agregar tu propio `ClipOval` es redundante.
- Al usar `NetworkImage` como `backgroundImage`, maneja los estados de carga y error proporcionando `onBackgroundImageError` y asegurando que las iniciales del `child` se rendericen siempre como respaldo.
- Para accesibilidad, si el avatar representa a un usuario específico y ningún texto adyacente lo identifica, envuelve el `CircleAvatar` en un widget `Semantics` con un `label` descriptivo.

## Code Example

```dart
// Avatar with network image and initials fallback
CircleAvatar(
  radius: 28,
  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
  foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
  backgroundImage: const NetworkImage('https://example.com/user.jpg'),
  onBackgroundImageError: (_, __) {},
  child: const Text('AB'), // shown if image fails
)
```

## Related Widgets

- **ListTile** — comúnmente utiliza `CircleAvatar` como su widget `leading` para mostrar fotos o iniciales de usuarios en elementos de lista.
- **ClipOval** — el widget de recorte de nivel inferior utilizado internamente por `CircleAvatar`; úsalo directamente cuando necesites un recorte circular al rededor de contenido personalizado arbitrario.
- **Badge** — se puede apilar en la parte superior de un `CircleAvatar` para indicar el estado (en línea/fuera de línea) o el recuento de notificaciones.
- **NetworkImage** — el `ImageProvider` utilizado para cargar imágenes de avatar desde una URL; pásalo a `backgroundImage`.
