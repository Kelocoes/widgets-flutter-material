# Slider

Un control de Material Design que permite a los usuarios seleccionar un único valor numérico arrastrando un selector (thumb) a lo largo de una barra (track).

## ¿Qué es?

El widget `Slider` permite a los usuarios elegir un valor de un rango continuo o discreto deslizando un selector a lo largo de una barra horizontal. Es muy adecuado para configuraciones donde la entrada es inherentemente analógica y donde importan tanto la dirección como la magnitud aproximada de un valor, como al ajustar el volumen, el brillo, la velocidad de reproducción o un presupuesto de precio.

Un `Slider` puede funcionar en modo continuo (cualquier valor dentro de `min`..`max`) o en modo discreto (ajustándose a incrementos específicos definidos por `divisions`). Cuando se establece `divisions` y se proporciona un `label`, aparece un tooltip flotante sobre el selector mientras el usuario arrastra, mostrando el valor actual. El `label` es un `String` que usted calcula a partir del valor actual, por ejemplo, usando `.toStringAsFixed(1)` o un sufijo de unidad.

En Material Design 3, la barra del deslizador ganó segmentos activos e inactivos distintos con extremos redondeados, y el selector se convirtió en una manija más grande en forma de píldora con un indicador de valor que cambia de forma. El `Slider` de Flutter se adapta automáticamente al `ThemeData` y `SliderThemeData` activos, lo que permite una personalización profunda de cada componente visual sin necesidad de escribir un widget personalizado.

## Firma del Constructor

```dart
Slider({
  Key? key,
  required double value,
  double? secondaryTrackValue,
  required ValueChanged<double>? onChanged,
  ValueChanged<double>? onChangeStart,
  ValueChanged<double>? onChangeEnd,
  double min = 0.0,
  double max = 1.0,
  int? divisions,
  String? label,
  Color? activeColor,
  Color? inactiveColor,
  Color? secondaryActiveColor,
  Color? thumbColor,
  WidgetStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  SemanticFormatterCallback? semanticFormatterCallback,
  FocusNode? focusNode,
  bool autofocus = false,
  SliderInteraction? allowedInteraction,
  bool? useCupertinoCheckmarkStyle,
  String? year2023Behavior,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `value` | `double` | requerido | El valor actualmente seleccionado. Debe estar dentro de `min`..`max`. |
| `onChanged` | `ValueChanged<double>?` | requerido | Se llama continuamente mientras el usuario arrastra. Establézcalo en `null` para deshabilitar. |
| `min` | `double` | `0.0` | El valor mínimo seleccionable. |
| `max` | `double` | `1.0` | El valor máximo seleccionable. |
| `divisions` | `int?` | `null` | Número de pasos discretos. Cuando es `null`, el deslizador es continuo. |
| `label` | `String?` | `null` | Texto que se muestra en el tooltip flotante sobre el selector durante el arrastre. Solo es visible cuando se establece `divisions`. |
| `activeColor` | `Color?` | `primary` del tema | Color de la barra entre `min` y el valor actual, y del selector. |
| `inactiveColor` | `Color?` | `surfaceContainerHighest` del tema | Color de la barra entre el valor actual y `max`. |
| `secondaryTrackValue` | `double?` | `null` | Punto final opcional de llenado de una segunda barra, útil para indicadores de almacenamiento en búfer (por ejemplo, el progreso de un video). |
| `onChangeStart` | `ValueChanged<double>?` | `null` | Se llama una vez cuando el usuario comienza a arrastrar. |
| `onChangeEnd` | `ValueChanged<double>?` | `null` | Se llama una vez cuando el usuario termina de arrastrar. |
| `semanticFormatterCallback` | `SemanticFormatterCallback?` | `null` | Formatea el valor para los anuncios de accesibilidad/lectores de pantalla. |

## Directrices de Uso

- Muestre el valor numérico actual cerca del deslizador (por ejemplo, en un widget `Text`) para que los usuarios siempre conozcan la selección exacta, especialmente para configuraciones que requieren precisión.
- Use `onChangeEnd` para activar operaciones costosas (como solicitudes de red o escrituras en bases de datos) de modo que solo se activen una vez por cada gesto de arrastre, no en cada movimiento intermedio.
- Establezca `divisions` solo cuando los pasos discretos tengan un sentido real (por ejemplo, tamaño de fuente de 10 a 30 en pasos de 2). Evite forzar pasos discretos en valores que son inherentemente continuos, como el volumen.
- Proporcione un `label` significativo cuando se establezca `divisions`. Use unidades en la cadena del label (por ejemplo, `'${value.round()} px'`) para que el tooltip se explique por sí mismo.
- Proporcione un `semanticFormatterCallback` para dar a los lectores de pantalla una descripción hablada significativa del valor actual (por ejemplo, `'75 por ciento'` en lugar de `'0.75'`).
- Evite colocar un deslizador dentro de un padre con desplazamiento vertical sin el manejo adecuado de gestos; los conflictos de arrastre pueden dificultar el uso del control.

## Ejemplo de Código

```dart
// Continuous slider displaying its value
double _volume = 0.5;

Column(
  children: [
    Slider(
      value: _volume,
      min: 0.0,
      max: 1.0,
      onChanged: (double newValue) {
        setState(() => _volume = newValue);
      },
    ),
    Text('Volume: ${(_volume * 100).round()}%'),
  ],
)

// Discrete slider with tooltip label
double _fontSize = 16;

Slider(
  value: _fontSize,
  min: 10,
  max: 30,
  divisions: 10,
  label: '${_fontSize.round()} sp',
  onChanged: (double newValue) {
    setState(() => _fontSize = newValue);
  },
)
```

## Widgets Relacionados

- **RangeSlider** — una extensión de `Slider` con dos selectores para elegir un rango de valores (mínimo y máximo), ideal para paneles de filtros.
- **TextField** — utilícelo cuando el usuario necesite escribir un valor numérico exacto en lugar de seleccionar un valor aproximado de un rango.
- **DropdownButton** — utilícelo para opciones discretas y nombradas donde no se aplica el continuo de un deslizador.
