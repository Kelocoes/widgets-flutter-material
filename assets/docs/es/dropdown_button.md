# DropdownButton

Un botón de Material Design que despliega un menú desplazable de elementos al ser tocado, permitiendo al usuario seleccionar una opción de una lista.

## ¿Qué es?

El widget `DropdownButton<T>` muestra el elemento actualmente seleccionado como un botón etiquetado. Al ser tocado, abre un menú superpuesto flotante que enumera todos los widgets `DropdownMenuItem<T>` disponibles para que el usuario elija. El valor seleccionado se devuelve a través de la función de devolución de llamada (callback) `onChanged`, y el widget padre es responsable de actualizar su estado.

Los menús desplegables son apropiados cuando hay cinco o más opciones, o cuando mostrar todas las opciones simultáneamente (como lo harían los botones de radio) consumiría demasiado espacio vertical. Para menos de cinco opciones, prefiera `SegmentedButton` o botones `Radio` que mantienen todas las opciones visibles sin requerir un toque adicional para expandirse.

En Material Design 3, el reemplazo preferido para `DropdownButton` es `DropdownMenu<T>`, que ofrece un disparador basado en un campo de texto con filtrado integrado y una alineación más cercana a la especificación de M3. El `DropdownButton` clásico sigue siendo compatible para la retrocompatibilidad, pero no adopta por defecto el estilo de M3. Considere `DropdownMenu` para nuevas aplicaciones con tema de M3.

## Firma del Constructor

```dart
DropdownButton<T>({
  Key? key,
  required List<DropdownMenuItem<T>>? items,
  DropdownButtonBuilder? selectedItemBuilder,
  T? value,
  Widget? hint,
  Widget? disabledHint,
  required ValueChanged<T?>? onChanged,
  VoidCallback? onTap,
  int elevation = 8,
  TextStyle? style,
  Widget? underline,
  Widget? icon,
  Color? iconDisabledColor,
  Color? iconEnabledColor,
  double iconSize = 24.0,
  bool isDense = false,
  bool isExpanded = false,
  double? itemHeight = kMinInteractiveDimension,
  Color? focusColor,
  FocusNode? focusNode,
  bool autofocus = false,
  Color? dropdownColor,
  double? menuMaxHeight,
  bool? enableFeedback,
  AlignmentGeometry alignment = AlignmentDirectional.centerStart,
  BorderRadius? borderRadius,
  EdgeInsetsGeometry? padding,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `items` | `List<DropdownMenuItem<T>>?` | requerido | La lista de elementos seleccionables, cada uno envolviendo un valor y un widget hijo. |
| `value` | `T?` | `null` | El valor seleccionado actualmente. Debe coincidir con uno de los valores de `items`, o ser `null` si no hay selección. |
| `onChanged` | `ValueChanged<T?>?` | requerido | Se llama cuando el usuario selecciona un elemento. Establézcalo en `null` para deshabilitar el menú desplegable. |
| `hint` | `Widget?` | `null` | Se muestra cuando `value` es `null` (sin selección). Típicamente es un mensaje de texto (`Text`). |
| `disabledHint` | `Widget?` | `null` | Se muestra en lugar de `hint` cuando `onChanged` es `null` (estado deshabilitado). |
| `isExpanded` | `bool` | `false` | Cuando es `true`, el botón se estira para llenar el ancho de su padre. |
| `isDense` | `bool` | `false` | Cuando es `true`, reduce la altura del botón para diseños compactos. |
| `elevation` | `int` | `8` | La elevación en la coordenada z del menú desplegable abierto. |
| `dropdownColor` | `Color?` | color de superficie del tema | Color de fondo del menú desplegable abierto. |
| `icon` | `Widget?` | flecha por defecto | El widget de icono final. Reemplaza al icono de chevron hacia abajo por defecto. |
| `iconSize` | `double` | `24.0` | Tamaño del icono final. |
| `borderRadius` | `BorderRadius?` | `null` | Redondea las esquinas del panel del menú desplegable abierto. |
| `menuMaxHeight` | `double?` | `null` | Altura máxima del menú desplegable antes de que se vuelva desplazable. |

## Directrices de Uso

- Proporcione un widget `hint` siempre que `value` pueda ser `null` (es decir, sin selección inicial). Sin un `hint`, el botón aparece vacío, lo que resulta confuso para los usuarios.
- Establezca `isExpanded: true` cuando el menú desplegable se coloque dentro de un `Row` o `Column` para evitar que se colapse al ancho mínimo y se trunque la etiqueta seleccionada.
- Mantenga la lista de elementos concisa y ordenada de manera predecible (alfabética o por frecuencia). Para listas dinámicas muy largas, considere usar `Autocomplete` o `SearchBar` con lógica de filtrado en su lugar.
- Para aplicaciones alineadas con M3, evalúe `DropdownMenu<T>` como una alternativa moderna: se representa como un disparador de estilo `TextField` con filtrado de búsqueda integrado y tokens actualizados de M3.
- Incluya siempre una etiqueta descriptiva fuera del menú desplegable (por ejemplo, usando un widget `Text` encima de este o un contenedor `InputDecorator`) para que los usuarios entiendan qué están seleccionando antes de abrir el menú.
- Asegúrese de que cada `DropdownMenuItem` tenga suficiente relleno (padding) para cumplir con la altura mínima del objetivo táctil de 48 dp. El `itemHeight` por defecto de `kMinInteractiveDimension` (48 dp) cumple con esto.

## Ejemplo de Código

```dart
// Country selector dropdown
String? _selectedCountry;

DropdownButton<String>(
  value: _selectedCountry,
  hint: const Text('Select a country'),
  isExpanded: true,
  items: ['Colombia', 'Mexico', 'Argentina', 'Spain']
      .map((country) => DropdownMenuItem<String>(
            value: country,
            child: Text(country),
          ))
      .toList(),
  onChanged: (String? newValue) {
    setState(() => _selectedCountry = newValue);
  },
)
```

## Widgets Relacionados

- **DropdownMenu** — el reemplazo de Material Design 3 para `DropdownButton`, con estilo de disparador de campo de texto y filtrado de búsqueda integrado; se prefiere para nuevos proyectos.
- **SegmentedButton** — utilícelo para dos a cinco opciones mutuamente excluyentes que se benefician de estar todas visibles a la vez.
- **Radio** — utilícelo cuando el conjunto completo de opciones deba estar siempre visible y haya menos de aproximadamente siete opciones.
- **PopupMenuButton** — muestra un menú emergente de acciones (no de valores) anclado a un widget, comúnmente utilizado en barras de aplicaciones.
