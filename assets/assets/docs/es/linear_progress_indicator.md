# LinearProgressIndicator

Una barra de progreso horizontal de Material Design que muestra el avance de una operación, o se anima indefinidamente cuando se desconoce la duración.

## ¿Qué es?

`LinearProgressIndicator` renderiza una barra horizontal delgada que se llena de izquierda a derecha para visualizar el progreso. Al igual que `CircularProgressIndicator`, funciona en dos modos: **determinado** (cuando `value` es un número del 0.0 al 1.0, representando el porcentaje completado) e **indeterminado** (cuando `value` es `null`, mostrando un brillo animado continuo).

En Material Design 3, el indicador de progreso lineal se actualizó con un `borderRadius` redondeado de forma predeterminada, un punto indicador de parada al final para el progreso determinado y colores distintos para la pista activa y la pista de amortiguamiento (buffer). `LinearProgressIndicator` se adapta mejor al progreso que ocupa un amplio espacio horizontal, como descargas de archivos, finalización de pasos de formularios o almacenamiento en búfer de medios, donde una señal visual de ancho completo es más informativa que un pequeño spinner.

El widget siempre llena el ancho de su contenedor padre horizontal. Úsalo dentro de un `SizedBox` o dentro de un widget de diseño que restrinja su ancho y alto según sea necesario.

## Firma del Constructor

```dart
LinearProgressIndicator({
  Key? key,
  double? value,
  Color? backgroundColor,
  Color? color,
  Animation<Color?>? valueColor,
  double? minHeight,
  String? semanticsLabel,
  String? semanticsValue,
  BorderRadiusGeometry borderRadius = BorderRadius.zero,
  Color? stopIndicatorColor,
  double? stopIndicatorRadius,
  double? trackGap,
  double? year2023,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `value` | `double?` | `null` | Progreso de 0.0 a 1.0; `null` hace que el indicador sea indeterminado. |
| `minHeight` | `double?` | `4.0` | Altura mínima de la pista de la barra de progreso. |
| `borderRadius` | `BorderRadiusGeometry` | `BorderRadius.zero` | Redondea las esquinas de la pista y el relleno del progreso. |
| `backgroundColor` | `Color?` | theme surfaceVariant | Color de la pista no rellena detrás del progreso. |
| `color` | `Color?` | theme primary | Color de la parte de progreso rellenada (atajo para un `valueColor` estático). |
| `valueColor` | `Animation<Color?>?` | `null` | Color animado para el relleno; anula `color` cuando se establece. |
| `stopIndicatorColor` | `Color?` | theme primary | Color del punto indicador de parada M3 en el extremo final del progreso. |
| `stopIndicatorRadius` | `double?` | `2.0` | Radio del punto indicador de parada M3. |
| `trackGap` | `double?` | `4.0` | Espacio en píxeles lógicos entre el progreso rellenado y el indicador de parada. |
| `semanticsLabel` | `String?` | `null` | Etiqueta de accesibilidad que describe el propósito del indicador. |
| `semanticsValue` | `String?` | `null` | Valor de accesibilidad que anuncia el porcentaje de progreso actual. |

## Pautas de Uso

- Usa `LinearProgressIndicator` en la parte superior de una pantalla o sección (por ejemplo, justo debajo de un `AppBar`) para la carga a nivel de página, y en línea dentro de los contenidos (por ejemplo, dentro de una tarjeta) para el progreso a nivel de elemento.
- Establece `borderRadius: BorderRadius.circular(8)` para que coincida con el estilo de esquinas redondeadas de M3 recomendado para aplicaciones modernas Material.
- Para el progreso determinado, calcula `value` as `unidadesCompletadas / unidadesTotales` y actualízalo con `setState` a medida que avanza el progreso.
- Proporciona `semanticsLabel` para que los lectores de pantalla puedan describir qué se está cargando, y `semanticsValue` (por ejemplo, `'${(value! * 100).toStringAsFixed(0)}%'`) para el progreso determinado.
- Mantén `minHeight` en `4.0` para un uso estándar. Auméntalo (por ejemplo, a `8.0`) solo cuando el indicador deba ser más prominente, como en una barra de búsqueda de reproductor multimedia.
- No uses `LinearProgressIndicator` como una barra de progreso de pasos/asistente; usa `Stepper` para ese patrón de interacción.

## Ejemplo de Código

```dart
// Indicador lineal determinado que muestra el progreso de descarga
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Text('Downloading update...'),
    const SizedBox(height: 8),
    LinearProgressIndicator(
      value: 0.45,
      minHeight: 6,
      borderRadius: BorderRadius.circular(8),
      backgroundColor: Colors.grey.shade200,
      semanticsLabel: 'Download progress',
      semanticsValue: '45%',
    ),
    const SizedBox(height: 4),
    const Text('45%'),
  ],
)
```

## Widgets Relacionados

- **CircularProgressIndicator** — úsalo para spinners de carga en línea y compactos donde el espacio horizontal sea limitado.
- **Stepper** — para el progreso de formularios o asistentes paso a paso con indicadores de paso explícitos.
- **RefreshIndicator** — envuelve una vista con desplazamiento y muestra un spinner circular al deslizar para actualizar; utiliza un indicador circular internamente.
- **FutureBuilder** — combínalo con `LinearProgressIndicator` para mostrar el progreso indeterminado mientras un `Future` está pendiente.
