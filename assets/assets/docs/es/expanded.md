# Expanded

Un widget que hace que un hijo de un Row, Column o Flex llene el espacio disponible a lo largo del eje principal.

## ¿Qué es?

`Expanded` es un widget de diseño de propósito único que obliga a su hijo a ocupar todo el espacio libre restante a lo largo del eje principal de su padre `Row`, `Column` o `Flex`. Es equivalente a envolver un hijo en un widget `Flexible` con `fit: FlexFit.tight`, lo que significa que el hijo está obligado a llenar el espacio asignado; no puede reducirse por debajo de este.

Cuando hay múltiples widgets `Expanded` presentes en el mismo contenedor flex, el espacio disponible se divide proporcionalmente de acuerdo con el factor `flex` de cada widget (un entero que por defecto es 1). Por ejemplo, dos hijos `Expanded` con `flex: 2` y `flex: 1` recibirán dos tercios y un tercio del espacio disponible, respectivamente.

La diferencia conceptual clave entre `Expanded` y `Flexible` es el ajuste (fit): `Expanded` obliga al hijo a llenar su porción (`FlexFit.tight`), mientras que `Flexible` simplemente le da permiso al hijo para usar hasta su porción, permitiéndole ser más pequeño si su tamaño intrínseco es menor (`FlexFit.loose`). Usa `Flexible` cuando desees un dimensionamiento proporcional pero no quieras obligar al hijo a estirarse.

## Firma del Constructor

```dart
Expanded({
  Key? key,
  int flex = 1,
  required Widget child,
})
```

## Propiedades Clave

| Propiedad | Tipo | Por defecto | Descripción |
|---|---|---|---|
| `flex` | `int` | `1` | El factor flex para este hijo. Los valores más altos reclaman proporcionalmente más espacio disponible. |
| `child` | `Widget` | requerido | El widget a expandir a lo largo del eje principal del contenedor flex padre. |

## Directrices de Uso

- `Expanded` debe ser un hijo directo de un `Row`, `Column` o `Flex`; usarlo en cualquier otro lugar causará un error en tiempo de ejecución.
- Usa `flex` para crear diseños proporcionales: por ejemplo, `flex: 2` en un panel izquierdo y `flex: 1` en un panel derecho produce una división 2:1, algo común en los diseños adaptativos de M3 en tabletas y computadoras de escritorio.
- Prefiere `Flexible` sobre `Expanded` cuando el hijo tenga un tamaño mínimo natural que deba respetarse (por ejemplo, un widget de texto que deba encogerse si el texto es corto).
- Evita colocar otro contenedor desplazable (como `ListView`) dentro de un `Expanded` en un `Column` sin usar también un `ConstrainedBox`; el `Expanded` proporciona la restricción de altura que el `ListView` interno necesita para renderizarse correctamente.
- Nunca uses `Expanded` dentro de un `Stack` o cualquier padre que no sea flex; solo tiene sentido dentro de `Row`, `Column` o `Flex`.
- En diseños adaptativos que siguen las directrices de M3, usa `Expanded` para dividir el espacio de pantalla entre los paneles de navegación y las áreas de contenido en pantallas más anchas.

## Ejemplo de Código

```dart
// A two-panel layout with a 1:2 flex ratio
Row(
  children: [
    Expanded(
      flex: 1,
      child: Container(
        color: Theme.of(context).colorScheme.secondaryContainer,
        padding: const EdgeInsets.all(16),
        child: const Text('Side Panel'),
      ),
    ),
    Expanded(
      flex: 2,
      child: Container(
        color: Theme.of(context).colorScheme.surface,
        padding: const EdgeInsets.all(16),
        child: const Text('Main Content'),
      ),
    ),
  ],
)
```

## Widgets Relacionados

- **`Flexible`** — similar a `Expanded` pero con `FlexFit.loose`, lo que permite al hijo ser más pequeño que su espacio asignado.
- **`Row`** / **`Column`** — los contenedores flex padres dentro de los cuales debe vivir `Expanded`.
- **`SizedBox`** — úsalo para espaciados de tamaño fijo entre hijos flex; no participa en la distribución flex.
- **`Spacer`** — un widget de conveniencia que equivale a `Expanded(child: SizedBox.shrink())`; crea un espacio vacío proporcional entre elementos hermanos.
