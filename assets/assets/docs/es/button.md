# Buttons (ElevatedButton, OutlinedButton, TextButton)

Los botones de Material Design permiten a los usuarios desencadenar acciones y navegar entre pantallas, con tres niveles de énfasis que coinciden con la importancia de cada acción.

## ¿Qué es?

Material Design 3 define una jerarquía clara de tipos de botones, cada uno comunicando un nivel diferente de importancia. Flutter implementa estos a través de tres clases principales: `ElevatedButton`, `OutlinedButton` y `TextButton`. Elegir el tipo de botón correcto ayuda a los usuarios a comprender a primera vista qué acciones son primarias, secundarias o suplementarias.

`ElevatedButton` es un botón relleno con una sombra sutil, destinado a la acción única más importante en una pantalla, como "Enviar" o "Comprar ahora". `OutlinedButton` tiene un borde visible pero no tiene relleno, lo que lo hace adecuado para acciones secundarias que acompañan a una acción primaria pero no deben dominar la atención. `TextButton` no tiene relleno ni borde y se utiliza para acciones de bajo énfasis como "Cancelar", enlaces de navegación o acciones en línea contextuales.

En Material Design 3, las tres variantes obtuvieron una forma actualizada (completamente redondeada por defecto — forma de estadio), asignaciones de roles de color más ricas a partir del esquema de color y un comportamiento mejorado de la capa de estado para hover, press y focus. Los botones pueden mostrar opcionalmente un icono principal utilizando el constructor nombrado `.icon` disponible en cada clase.

## Firma del Constructor

```dart
// ElevatedButton
ElevatedButton({
  Key? key,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool autofocus = false,
  Clip? clipBehavior,
  WidgetStatesController? statesController,
  required Widget child,
  IconAlignment iconAlignment = IconAlignment.start,
})

// OutlinedButton and TextButton share the same constructor signature.
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `onPressed` | `VoidCallback?` | requerido | Callback invocado al tocar el botón. Establécelo en `null` para deshabilitarlo. |
| `onLongPress` | `VoidCallback?` | `null` | Callback invocado cuando el botón es presionado prolongadamente. |
| `child` | `Widget` | requerido | El widget de etiqueta mostrado dentro del botón, usualmente un `Text`. |
| `style` | `ButtonStyle?` | `null` | Invalida la apariencia visual predeterminada (colores, forma, padding, etc.). |
| `autofocus` | `bool` | `false` | Si el botón es el objetivo de enfoque inicial cuando se construye el árbol de widgets. |
| `focusNode` | `FocusNode?` | `null` | Un nodo de enfoque opcional para controlar el comportamiento del enfoque del teclado. |
| `clipBehavior` | `Clip?` | `null` | Cómo recortar el contenido del botón. Rara vez necesita ser configurado de forma explícita. |
| `statesController` | `WidgetStatesController?` | `null` | Proporciona un control detallado sobre los estados materiales del widget. |
| `iconAlignment` | `IconAlignment` | `IconAlignment.start` | Controla si el icono aparece al inicio o al final (solo en el constructor `.icon`). |

## Directrices de Uso

- Usa como máximo un `ElevatedButton` por sección de pantalla. El uso excesivo de botones de alto énfasis reduce su impacto visual y hace que la interfaz se sienta caótica.
- Empareja un `ElevatedButton` con un `OutlinedButton` o `TextButton` cuando se necesiten dos acciones relacionadas —por ejemplo, "Guardar" (elevado) junto con "Cancelar" (texto).
- Nunca deshabilites un botón sin proporcionar retroalimentación contextual. Usa texto de ayuda o un `Tooltip` para explicar por qué una acción no está disponible.
- Asegúrate de que los objetivos táctiles del botón cumplan con el mínimo de 48x48 dp recomendado por Material Design 3. Flutter aplica esto automáticamente a través de `MaterialTapTargetSize`.
- Usa el constructor `.icon` al agregar un icono principal o final para reforzar la acción del botón (por ejemplo, un icono de guardar junto a "Guardar"). Mantén el texto de la etiqueta corto —idealmente de una a dos palabras.
- Evita colocar los botones tan juntos que los usuarios toquen accidentalmente el incorrecto; mantén al menos 8 dp de espaciado entre botones adyacentes.

## Ejemplo de Código

```dart
// Three-button row demonstrating all emphasis levels
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ElevatedButton(
      onPressed: () {},
      child: const Text('Save'),
    ),
    const SizedBox(width: 8),
    OutlinedButton(
      onPressed: () {},
      child: const Text('Preview'),
    ),
    const SizedBox(width: 8),
    TextButton(
      onPressed: () {},
      child: const Text('Cancel'),
    ),
  ],
)

// ElevatedButton with a leading icon
ElevatedButton.icon(
  onPressed: () {},
  icon: const Icon(Icons.upload),
  label: const Text('Upload'),
)
```

## Widgets Relacionados

- **`FloatingActionButton`** — utilizado para la acción primaria única de toda una pantalla, se muestra flotando sobre el contenido en lugar de en línea (inline).
- **`IconButton`** — un botón que muestra solo un icono sin una etiqueta de texto; apropiado para acciones de barra de herramientas donde el espacio es limitado.
- **`SegmentedButton`** — agrupa de dos a cinco opciones mutuamente excluyentes o de selección múltiple en un solo control conectado, reemplazando a los `ToggleButtons` obsoletos.
- **`FilledButton`** — una variante de botón completamente rellena introducida en Material 3; énfasis similar a `ElevatedButton` pero sin la sombra, recomendada para contenedores que ya tienen elevación.
