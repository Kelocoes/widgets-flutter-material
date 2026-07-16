# SizedBox

Un widget que impone restricciones de tamaño específicas a su hijo o crea un espacio en blanco de tamaño fijo en un diseño.

## ¿Qué es?

`SizedBox` es un widget de diseño ligero con un único propósito: forzar un ancho, altura o ambos específicos en su hijo. Si se proporciona un hijo, el `SizedBox` sobrescribe las restricciones pasadas por su padre y le dice al hijo que debe tener exactamente el tamaño especificado (sujeto a las propias restricciones del padre). Si no se proporciona un hijo, `SizedBox` actúa como un espaciador en blanco que ocupa las dimensiones dadas.

Debido a que `SizedBox` es un widget de un solo objeto de renderizado (render object) sin lógica de decoración, es mucho más eficiente que `Container` para espaciados de tamaño fijo. El constructor nombrado `SizedBox.expand()` crea una caja que crece para llenar todo el espacio disponible en ambos ejes, y `SizedBox.shrink()` crea una caja de tamaño cero, lo cual es útil como marcador de posición invisible.

En Material Design 3, el espaciado consistente entre los componentes es fundamental. En lugar de depender de `Padding` para cada espacio, muchos desarrolladores de Flutter utilizan `SizedBox(height: 8)` o `SizedBox(width: 16)` entre los hijos de un `Column` o `Row` para crear un espaciado preciso e intencional que se alinee con los tokens de espaciado de M3.

## Firma del Constructor

```dart
SizedBox({
  Key? key,
  double? width,
  double? height,
  Widget? child,
})

// Named constructors
SizedBox.expand({Key? key, Widget? child})
SizedBox.shrink({Key? key, Widget? child})
SizedBox.fromSize({Key? key, Widget? child, Size? size})
SizedBox.square({Key? key, Widget? child, double? dimension})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `width` | `double?` | `null` | Fuerza al hijo (o a la caja misma) a tener exactamente este ancho. |
| `height` | `double?` | `null` | Fuerza al hijo (o a la caja misma) a tener exactamente esta altura. |
| `child` | `Widget?` | `null` | El widget al cual dimensionar. Si es null, la caja es un espaciador vacío. |

## Directrices de Uso

- Usa `SizedBox(height: n)` o `SizedBox(width: n)` entre elementos en un `Column` o `Row` para un espaciado explícito y legible; es más intencional que usar `Padding` para los espacios.
- Usa `SizedBox.expand()` como alternativa a `Expanded` cuando necesites que un hijo llene todo el espacio disponible sin estar dentro de un diseño flex `Row`/`Column`.
- Usa `SizedBox.shrink()` como un widget invisible de tamaño cero; es un patrón común para mostrar/ocultar condicionalmente un widget sin reordenar el árbol de widgets.
- Evita usar `SizedBox` para establecer un tamaño que pueda entrar en conflicto con las restricciones estrictas (tight constraints) del padre; Flutter limitará (clamp) el tamaño a los límites del padre y podría no mostrar ningún efecto.
- Para diseños responsivos, usa `FractionallySizedBox` en lugar de valores de `SizedBox` predefinidos (hardcoded) cuando quieras que el tamaño se adapte proporcionalmente al espacio disponible del padre.
- Los tokens de espaciado de Material Design 3 sugieren múltiplos de 4 dp (4, 8, 12, 16, 24, 32, 48 dp). Usa esos valores para los espaciadores de `SizedBox` para mantener la consistencia del diseño.

## Ejemplo de Código

```dart
// Spacing items in a Column using SizedBox
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Title', style: Theme.of(context).textTheme.headlineSmall),
    const SizedBox(height: 8),
    Text('Subtitle', style: Theme.of(context).textTheme.bodyMedium),
    const SizedBox(height: 16),
    SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(
        onPressed: () {},
        child: const Text('Continue'),
      ),
    ),
  ],
)
```

## Widgets Relacionados

- **`Padding`** — úsalo cuando necesites espacio dentro de los bordes de un widget en lugar de un espaciado de tamaño fijo entre elementos hermanos.
- **`Container`** — úsalo cuando necesites restricciones de tamaño combinadas con decoración, color o alineación en un solo widget.
- **`Expanded`** — úsalo dentro de `Row`/`Column` para llenar el espacio restante proporcionalmente en lugar de usar un tamaño fijo.
- **`FractionallySizedBox`** — úsalo cuando quieras que el tamaño sea una fracción del tamaño del padre en lugar de un valor de píxel fijo.
