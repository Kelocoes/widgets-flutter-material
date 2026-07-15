# CircularProgressIndicator

Un indicador de progreso circular de Material Design que comunica una operación en curso, ya sea con un porcentaje de finalización conocido o como un indicador giratorio indefinido (spinner).

## ¿Qué es?

`CircularProgressIndicator` renderiza un arco que barre un círculo para indicar el progreso. Funciona en dos modos: **determinado** (cuando `value` se establece en un número entre 0.0 y 1.0) e **indeterminado** (cuando `value` es `null`), en cuyo caso se anima continuamente como un arco giratorio, comúnmente utilizado como indicador de carga (spinner).

Es parte de una familia más amplia de indicadores de progreso en Material Design 3 que comunican el estado de la actividad a los usuarios. La especificación de M3 recomienda utilizar indicadores circulares para contextos de carga pequeños y autónomos, como dentro de un botón, un marcador de posición de avatar o un elemento de lista, mientras que los indicadores lineales se adaptan mejor a barras de progreso de ancho completo (por ejemplo, el progreso de descarga de un archivo).

`CircularProgressIndicator` no se dimensiona a sí mismo; toma el espacio disponible de su padre. Envuélvelo en un `SizedBox` para limitar sus dimensiones. El widget es puramente visual; no gestiona la operación asíncrona por sí mismo; debes proporcionar el valor (`value`) desde tu propio estado o animación.

## Firma del Constructor

```dart
CircularProgressIndicator({
  Key? key,
  double? value,
  Color? backgroundColor,
  Color? color,
  Animation<Color?>? valueColor,
  double strokeWidth = 4.0,
  double strokeAlign = BorderSide.strokeAlignCenter,
  String? semanticsLabel,
  String? semanticsValue,
  StrokeCap? strokeCap,
  @Deprecated() double? year2023,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `value` | `double?` | `null` | Progreso de 0.0 a 1.0. `null` produce un spinner indeterminado. |
| `strokeWidth` | `double` | `4.0` | Grosor de la línea del arco circular. |
| `strokeCap` | `StrokeCap?` | `StrokeCap.round` (M3) | Forma de los extremos del arco: `round` (redondeado), `butt` (plano) o `square` (cuadrado). |
| `strokeAlign` | `double` | `0.0` (centro) | Posiciona el trazo dentro (-1.0), centrado (0.0) o fuera (1.0) de los límites. |
| `backgroundColor` | `Color?` | `null` | Color de la pista circular no rellena detrás del arco. |
| `color` | `Color?` | theme primary | Color del arco giratorio (atajo para un `valueColor` estático). |
| `valueColor` | `Animation<Color?>?` | `null` | Color animado para el arco; anula `color` cuando se establece. |
| `semanticsLabel` | `String?` | `null` | Etiqueta de accesibilidad que describe el propósito del indicador. |
| `semanticsValue` | `String?` | `null` | Valor de accesibilidad que anuncia el porcentaje de progreso actual. |

## Pautas de Uso

- Envuelve siempre `CircularProgressIndicator` en un `SizedBox` (o `ConstrainedBox`) con dimensiones explícitas, porque el indicador se expande para llenar el espacio disponible y puede volverse inesperadamente grande.
- Proporciona `semanticsLabel` (por ejemplo, `'Cargando perfil'`) y, para indicadores determinados, `semanticsValue` (por ejemplo, `'50%'`) para que los usuarios de lectores de pantalla reciban información de progreso significativa.
- Usa el modo indeterminado (`value: null`) cuando se desconozca la duración total de la operación; cambia al modo determinado cuando puedas informar con precisión el porcentaje de finalización.
- Para pantallas de carga a pantalla completa, centra el indicador y opcionalmente agrega una etiqueta corta debajo explicando qué se está cargando.
- Evita mostrar un indicador circular dentro de un `ListTile` o widget pequeño sin limitar su tamaño; usa una envoltura pequeña y fija como `SizedBox(width: 24, height: 24)`.
- No bloquees la interacción del usuario con una superposición de carga modal para operaciones que duren más de unos pocos segundos; muestra en su lugar un estado de carga dentro del widget correspondiente y permite que el resto de la interfaz de usuario siga siendo utilizable.

## Ejemplo de Código

```dart
// Indicador circular determinado dentro de un SizedBox
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    SizedBox(
      width: 64,
      height: 64,
      child: CircularProgressIndicator(
        value: 0.65, // 65% complete
        strokeWidth: 6,
        backgroundColor: Colors.grey.shade300,
        semanticsLabel: 'Upload progress',
        semanticsValue: '65%',
      ),
    ),
    const SizedBox(height: 16),
    const Text('Uploading... 65%'),
  ],
)
```

## Widgets Relacionados

- **LinearProgressIndicator** — una barra de progreso horizontal; se prefiere para progreso de ancho completo o estilo descarga de archivos.
- **RefreshIndicator** — utiliza un indicador circular como parte del patrón del gesto de deslizar para actualizar (pull-to-refresh).
- **FutureBuilder** — un widget que reacciona al estado asíncrono; combínalo con `CircularProgressIndicator` para mostrar un spinner mientras un `Future` está pendiente.
- **AnimatedBuilder** — se utiliza para manejar el `value` de un indicador determinado a partir de un `AnimationController` personalizado.
