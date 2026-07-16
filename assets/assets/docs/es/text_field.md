# TextField

Un campo de entrada de texto de Material Design que permite a los usuarios escribir y editar texto utilizando un teclado físico o en pantalla.

## ¿Qué es?

El widget `TextField` es el mecanismo principal de Flutter para aceptar entradas de texto de formato libre por parte del usuario. Representa un área de entrada con estilo que puede mostrar una etiqueta (label), una sugerencia (hint), texto de ayuda (helper text), texto de error (error text), iconos de prefijo/sufijo y un borde configurable; todo gestionado a través de su parámetro `InputDecoration`. Internamente, `TextField` envuelve un widget `EditableText` y se conecta a un `TextEditingController` para leer y escribir el valor de entrada mediante programación.

En Material Design 3, los campos de texto vienen en dos estilos visuales: **lleno** (filled — con un contenedor de color y un subrayado) y **contorneado** (outlined — con un borde rectangular completo). Ambos estilos se configuran a través de `InputDecoration` estableciendo `filled: true` con un `fillColor`, o pasando `OutlineInputBorder()` como la propiedad `border`. El texto de la etiqueta se anima flotando hacia arriba cuando el campo recibe el foco o contiene texto.

Para su uso dentro de un formulario con validación integrada, prefiera `TextFormField`, el cual se integra con el widget `Form` y su `GlobalKey<FormState>` para los ciclos de validación y guardado/restablecimiento. `TextField` es el widget de nivel inferior sobre el cual se construye `TextFormField`.

## Firma del Constructor

```dart
TextField({
  Key? key,
  TextEditingController? controller,
  FocusNode? focusNode,
  UndoHistoryController? undoController,
  InputDecoration? decoration = const InputDecoration(),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  TextStyle? style,
  TextAlign textAlign = TextAlign.start,
  bool autofocus = false,
  bool obscureText = false,
  bool autocorrect = true,
  int? maxLines = 1,
  int? minLines,
  int? maxLength,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  bool? enabled,
  bool readOnly = false,
  List<TextInputFormatter>? inputFormatters,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `controller` | `TextEditingController?` | `null` | Controla el texto que se está editando. Úselo para leer o establecer mediante programación el valor del campo. |
| `decoration` | `InputDecoration?` | `InputDecoration()` | Configura la apariencia visual: etiqueta, sugerencia, borde, iconos, texto de error, etc. |
| `keyboardType` | `TextInputType?` | `TextInputType.text` | Especifica qué distribución de teclado mostrar (por ejemplo, `emailAddress`, `number`, `phone`). |
| `obscureText` | `bool` | `false` | Oculta los caracteres ingresados, utilizado para campos de contraseña. |
| `maxLines` | `int?` | `1` | El número máximo de líneas a mostrar. Establézcalo en `null` para que sea ilimitado (multilínea). |
| `minLines` | `int?` | `null` | El número mínimo de líneas a mostrar incluso cuando el contenido es más corto. |
| `maxLength` | `int?` | `null` | Limita el recuento de caracteres y opcionalmente muestra un contador debajo del campo. |
| `enabled` | `bool?` | `true` | Cuando es `false`, el campo se muestra pero no es interactivo. |
| `readOnly` | `bool` | `false` | Cuando es `true`, el usuario no puede cambiar el texto, pero este sigue siendo seleccionable. |
| `onChanged` | `ValueChanged<String>?` | `null` | Se llama cada vez que el usuario modifica el texto. |
| `onSubmitted` | `ValueChanged<String>?` | `null` | Se llama cuando el usuario presiona el botón de acción del teclado (por ejemplo, "Listo" o "Buscar"). |
| `inputFormatters` | `List<TextInputFormatter>?` | `null` | Procesa la entrada antes de que se confirme; utilícelo para restringir caracteres o aplicar máscaras. |
| `autofocus` | `bool` | `false` | Enfoca automáticamente el campo cuando se carga la pantalla. |

## Directrices de Uso

- Proporcione siempre un `labelText` o `hintText` dentro de `InputDecoration` para que el propósito del campo quede claro de inmediato. La etiqueta flota sobre la entrada al enfocarse; la sugerencia desaparece cuando comienza la escritura.
- Use `TextFormField` dentro de un widget `Form` en lugar de un `TextField` simple cuando necesite validación. Esto se integra con `FormState.validate()` para una lógica de validación limpia y centralizada.
- Establezca `keyboardType` para que coincida con la entrada esperada: `TextInputType.emailAddress` agrega una tecla `@` en dispositivos móviles; `TextInputType.number` muestra un teclado numérico. Esto es solo una sugerencia para el sistema operativo; valide siempre del lado de Dart.
- Use `obscureText: true` para campos de contraseña y proporcione un botón de alternancia (usando `suffixIcon`) para que los usuarios puedan revelar su entrada y verificar errores de escritura.
- Limite `maxLines` con criterio. Los campos de una sola línea con `maxLines: 1` truncan el desbordamiento; los campos multilínea con `maxLines: null` crecen con el contenido. Ajuste el tamaño del campo al volumen de texto esperado.
- Combine `maxLength` con `maxLengthEnforcement` para controlar si los caracteres adicionales se bloquean silenciosamente o simplemente se marcan. Muestre siempre el contador de caracteres cuando se aplique un límite para que los usuarios puedan controlarlo por sí mismos.

## Ejemplo de Código

```dart
// Outlined text field with label and validation-ready controller
final TextEditingController _emailController = TextEditingController();

TextField(
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
  decoration: const InputDecoration(
    labelText: 'Email address',
    hintText: 'you@example.com',
    prefixIcon: Icon(Icons.email_outlined),
    border: OutlineInputBorder(),
  ),
  onSubmitted: (String value) {
    // Handle submission
  },
)

// Password field with visibility toggle
bool _obscure = true;

TextField(
  obscureText: _obscure,
  decoration: InputDecoration(
    labelText: 'Password',
    border: const OutlineInputBorder(),
    suffixIcon: IconButton(
      icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
      onPressed: () => setState(() => _obscure = !_obscure),
    ),
  ),
)
```

## Widgets Relacionados

- **TextFormField** — un `TextField` que se integra con `Form` y `FormState` para operaciones de validación, guardado y restablecimiento; se prefiere en pantallas de formularios.
- **Form** — envuelve múltiples widgets `TextFormField` y proporciona un único punto para validar, restablecer o guardar todos los campos simultáneamente.
- **SearchBar** — un campo de entrada especializado enfocado en la búsqueda, con estilo conforme a los patrones de búsqueda de Material Design 3; no es para ingreso de texto general.
- **Autocomplete** — envuelve un `TextField` y añade un menú desplegable de sugerencias impulsado por una fuente de datos, para entradas de búsqueda con autocompletado.
