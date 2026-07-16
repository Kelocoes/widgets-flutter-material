# RangeSlider

Un deslizador de Material Design con dos selectores (thumbs) para seleccionar un rango de valores continuo o discreto.

## ¿Qué es?

El widget `RangeSlider` extiende el concepto de un `Slider` de un solo selector para admitir dos selectores que se pueden arrastrar de forma independiente (un selector de inicio/inferior y un selector de fin/superior), lo que permite a los usuarios definir tanto el mínimo como el máximo de un rango seleccionado. Los casos de uso comunes incluyen filtrar productos por rango de precio, establecer una edad mínima y máxima en un filtro de búsqueda o elegir la ventana de duración para un evento.

El rango seleccionado se representa mediante un objeto `RangeValues` que contiene los valores de tipo double `start` y `end`, ambos restringidos dentro de los límites de `min`..`max`. El widget evita automáticamente que el selector de inicio cruce al de fin y viceversa, por lo que el rango siempre es válido. Cuando se especifica `divisions`, ambos selectores se ajustan a pasos discretos y aparecen etiquetas flotantes opcionales `RangeLabels` sobre cada selector mientras se arrastran.

En Material Design 3, el `RangeSlider` comparte su tema con `Slider` a través de `SliderThemeData`. El segmento activo de la barra (entre los dos selectores) se dibuja con el `activeColor`, y los segmentos inactivos (fuera del rango) usan `inactiveColor`. Ambos selectores responden a los estados de enfoque, cursor encima (hover) y presión de forma independiente.

## Firma del Constructor

```dart
RangeSlider({
  Key? key,
  required RangeValues values,
  double? secondaryTrackValue,
  required ValueChanged<RangeValues>? onChanged,
  ValueChanged<RangeValues>? onChangeStart,
  ValueChanged<RangeValues>? onChangeEnd,
  double min = 0.0,
  double max = 1.0,
  int? divisions,
  RangeLabels? labels,
  Color? activeColor,
  Color? inactiveColor,
  Color? secondaryActiveColor,
  WidgetStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  SemanticFormatterCallback? semanticFormatterCallback,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `values` | `RangeValues` | requerido | Los valores actuales de inicio y fin del rango seleccionado. |
| `onChanged` | `ValueChanged<RangeValues>?` | requerido | Se llama continuamente mientras el usuario arrastra cualquiera de los selectores. Establézcalo en `null` para deshabilitarlo. |
| `min` | `double` | `0.0` | El valor mínimo posible (límite inferior de la barra). |
| `max` | `double` | `1.0` | El valor máximo posible (límite superior de la barra). |
| `divisions` | `int?` | `null` | Número de pasos discretos. Cuando es `null`, el deslizador es continuo. |
| `labels` | `RangeLabels?` | `null` | Etiquetas que se muestran sobre los selectores de inicio y fin durante el arrastre (requiere que se establezca `divisions`). |
| `activeColor` | `Color?` | `primary` del tema | Color de la barra entre los dos selectores y de los propios selectores. |
| `inactiveColor` | `Color?` | `surfaceContainerHighest` del tema | Color de la barra fuera del rango seleccionado. |
| `onChangeStart` | `ValueChanged<RangeValues>?` | `null` | Se llama una vez cuando el usuario comienza a arrastrar un selector. |
| `onChangeEnd` | `ValueChanged<RangeValues>?` | `null` | Se llama una vez cuando el usuario suelta un selector. Úselo para operaciones costosas. |
| `semanticFormatterCallback` | `SemanticFormatterCallback?` | `null` | Formatea los valores para los anuncios de los lectores de pantalla (por ejemplo, `'$50'` en lugar de `'50'`). |

## Directrices de Uso

- Muestre los valores actuales `start` y `end` en un widget `Text` junto al deslizador para que los usuarios siempre conozcan el rango exacto seleccionado sin depender únicamente de las etiquetas de tooltip.
- Use `onChangeEnd` para efectos secundarios costosos, como solicitudes de filtrado por red. La función de devolución de llamada `onChanged` se activa en cada posición de arrastre intermedia, lo que puede causar excesivas reconstrucciones o llamadas a la API si se utiliza para tales operaciones.
- Establezca `divisions` cuando los valores del rango correspondan a pasos discretos significativos (por ejemplo, rangos de edad de 5 años, niveles de precio de $10). Déjelo como `null` para valores inherentemente continuos como coordenadas geográficas.
- Proporcione siempre `labels` junto con `divisions` para que los usuarios vean comentarios de texto claros sobre su selección mientras arrastran. Formatee las etiquetas con las unidades o abreviaturas apropiadas (por ejemplo, `RangeLabels('\$${start.round()}', '\$${end.round()}')`).
- Proporcione un `semanticFormatterCallback` que devuelva cadenas de texto legibles por humanos (por ejemplo, incluyendo símbolos de moneda o unidades). Los lectores de pantalla leerán estas en lugar del valor `double` bruto.
- Asegúrese de que el `RangeSlider` tenga suficiente espacio horizontal; un ancho restringido dificulta la manipulación de ambos selectores de forma independiente, especialmente cuando el rango es estrecho.

## Ejemplo de Código

```dart
// Price range filter
RangeValues _priceRange = const RangeValues(20, 80);

Column(
  children: [
    RangeSlider(
      values: _priceRange,
      min: 0,
      max: 200,
      divisions: 20,
      labels: RangeLabels(
        '\$${_priceRange.start.round()}',
        '\$${_priceRange.end.round()}',
      ),
      onChanged: (RangeValues newValues) {
        setState(() => _priceRange = newValues);
      },
    ),
    Text(
      'Price: \$${_priceRange.start.round()} – \$${_priceRange.end.round()}',
    ),
  ],
)
```

## Widgets Relacionados

- **Slider** — utilícelo cuando solo se necesite seleccionar un único valor en lugar de un rango.
- **TextField** — utilícelo cuando los usuarios necesiten escribir valores de límite numérico exactos para mayor precisión (por ejemplo, en un formulario de búsqueda avanzada).
- **FilterChip** — utilícelo para categorías de filtro discretas y nombradas como una alternativa a la selección de rango cuando los valores son enumerables.
