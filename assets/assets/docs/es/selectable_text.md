# SelectableText

Un widget de texto de solo lectura que permite a los usuarios seleccionar y copiar su contenido, proporcionando funcionalidad de portapapeles para la información mostrada.

## ¿Qué es?

`SelectableText` tiene una apariencia idéntica al widget `Text`, pero añade la capacidad de que los usuarios interactúen con el texto — seleccionando un rango de caracteres al mantener presionado y arrastrar, al tocar dos veces una palabra o al usar atajos de teclado (en escritorio y web). Una vez seleccionado, el contenido se puede copiar al portapapeles a través del menú de contexto del sistema.

Este widget es la elección correcta cuando muestras información que los usuarios puedan necesitar copiar, como direcciones de correo electrónico, números de teléfono, URL, claves de API, códigos de confirmación o mensajes de error. El uso de un widget `Text` común para dicho contenido obliga a los usuarios a volver a escribir manualmente la información que simplemente podría copiarse.

`SelectableText` está respaldado internamente por un `EditableText`, lo que significa que admite un cursor parpadeante, controladores de selección personalizables y una barra de herramientas de selección. Sin embargo, a diferencia de `TextField`, no acepta entradas del usuario — el contenido siempre se establece programáticamente a través del parámetro de cadena `data`.

## Constructor Signature

```dart
SelectableText(
  String data, {
  Key? key,
  FocusNode? focusNode,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign? textAlign,
  TextDirection? textDirection,
  double? textScaleFactor,
  bool showCursor = false,
  bool autofocus = false,
  int? minLines,
  int? maxLines,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius? cursorRadius,
  Color? cursorColor,
  BoxHeightStyle selectionHeightStyle = BoxHeightStyle.tight,
  BoxWidthStyle selectionWidthStyle = BoxWidthStyle.tight,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool enableInteractiveSelection = true,
  TextSelectionControls? selectionControls,
  GestureTapCallback? onTap,
  ScrollPhysics? scrollPhysics,
  String? semanticsLabel,
  TextHeightBehavior? textHeightBehavior,
  TextWidthBasis? textWidthBasis,
  SelectionChangedCallback? onSelectionChanged,
  EditableTextContextMenuBuilder? contextMenuBuilder,
  TextMagnifierConfiguration? magnifierConfiguration,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `data` | `String` | required | El contenido de texto a mostrar y hacer seleccionable. |
| `style` | `TextStyle?` | `null` | Tamaño de fuente, color, grosor, etc. Hereda de `DefaultTextStyle` si es nulo. |
| `textAlign` | `TextAlign?` | `null` | Alineación horizontal del texto. |
| `maxLines` | `int?` | `null` | Cantidad máxima de líneas antes de recortar el texto. |
| `showCursor` | `bool` | `false` | Indica si se debe mostrar un cursor parpadeante que señale la posición del cursor. |
| `cursorColor` | `Color?` | `null` | Color del cursor de selección. |
| `cursorWidth` | `double` | `2.0` | Ancho del cursor en píxeles lógicos. |
| `enableInteractiveSelection` | `bool` | `true` | Si es `false`, deshabilita la selección y copia; se renderiza como texto no interactivo. |
| `onTap` | `GestureTapCallback?` | `null` | Callback que se activa cuando el usuario toca cualquier parte del texto. |
| `onSelectionChanged` | `SelectionChangedCallback?` | `null` | Callback que se llama cada vez que el usuario cambia el rango seleccionado. |
| `selectionControls` | `TextSelectionControls?` | predeterminado de plataforma | Controladores personalizados y barra de herramientas para la interfaz de usuario de selección. |

## Usage Guidelines

- Utiliza `SelectableText` para cualquier contenido de texto que el usuario probablemente vaya a copiar — códigos de confirmación, números de seguimiento, detalles de errores, respuestas de API, información de contacto.
- No utilices `SelectableText` para texto decorativo o de navegación (encabezados, etiquetas de botones, elementos de navegación) — añade una sobrecarga de selección innecesaria y puede confundir a los usuarios.
- En una visualización tipo formulario de pares clave-valor (por ejemplo, detalles de perfil), haz que las celdas de valor sean seleccionables mientras mantienes las etiquetas como widgets `Text` comunes.
- Para texto seleccionable con múltiples estilos, utiliza `SelectableText.rich`, el cual acepta un árbol `TextSpan` — el mismo patrón que `Text.rich`.
- En dispositivos móviles, la selección se activa al mantener presionado; en escritorio/web, al hacer clic y arrastrar. Asegúrate de que tu diseño deje suficiente espacio para que los controladores de selección no se vean cortados por el desbordamiento.
- Combínalo con `semanticsLabel` cuando el contenido de texto no se explique por sí mismo para los usuarios de lectores de pantalla.

## Code Example

```dart
// Display a verification code the user can copy
SelectableText(
  'XK-7829-ALPHA',
  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
    fontFamily: 'monospace',
    letterSpacing: 2,
  ),
  showCursor: true,
  cursorColor: Theme.of(context).colorScheme.primary,
  textAlign: TextAlign.center,
)
```

## Related Widgets

- **Text** — la contraparte no seleccionable; utilízalo para texto decorativo o estructural donde no sea necesaria la selección.
- **TextField** — un campo de entrada de texto editable; utilízalo cuando el usuario necesite ingresar o modificar texto en lugar de simplemente copiarlo.
- **RichText** / **Text.rich** — admite múltiples estilos en línea; utiliza `SelectableText.rich` para el equivalente seleccionable con múltiples estilos.
- **CopyableText** (personalizado) — si solo necesitas una interacción de tocar para copiar sin selección por arrastre, un widget personalizado con `Clipboard.setData` al tocar puede ser más simple.
