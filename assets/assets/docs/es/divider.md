# Divider

Una línea horizontal delgada utilizada para crear una separación visual entre secciones de contenido, alineada con las pautas para divisores de Material Design 3.

## ¿Qué es?

`Divider` renderiza una sola regla horizontal — una línea delgada — que ayuda a organizar el contenido separando secciones, grupos de listas o elementos relacionados. Ocupa un espacio vertical fijo (`height`) dentro del cual la línea real se dibuja con el grosor configurado (`thickness`), centrada verticalmente. El espacio por encima y por debajo de la línea está vacío, lo que proporciona un respiro visual entre los bloques de contenido.

Material Design 3 utiliza los divisores de forma limitada: aparecen en listas entre elementos de diferentes categorías, en cajones de navegación para separar grupos de navegación y en tarjetas para dividir secciones de contenido. M3 recomienda usar el espacio en blanco y la tipografía como los medios principales para agrupar el contenido, reservando los divisores para casos donde un límite visual claro sea verdaderamente necesario.

Flutter proporciona dos variantes: `Divider` para separación horizontal y `VerticalDivider` para separación vertical (por ejemplo, entre una barra lateral y las áreas de contenido). Ambos heredan el estilo predeterminado del `DividerTheme` en el `ThemeData` de la aplicación.

## Constructor Signature

```dart
Divider({
  Key? key,
  double? height,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `height` | `double?` | `16.0` | Espacio vertical total ocupado por el widget del divisor (no solo la línea). |
| `thickness` | `double?` | `0.0` (fina) | Grosor de la línea visible en píxeles lógicos. `0.0` se renderiza como una línea fina de un píxel. |
| `indent` | `double?` | `0.0` | Espacio vacío inicial (izquierdo) antes de que comience la línea. |
| `endIndent` | `double?` | `0.0` | Espacio vacío final (derecho) después de que termina la línea. |
| `color` | `Color?` | `DividerTheme.color` | Color de la línea; recurre a `ThemeData.dividerColor` o `colorScheme.outlineVariant`. |

## Usage Guidelines

- Utiliza `indent` y `endIndent` para alinear la línea del divisor con el contenido de texto en una lista — por ejemplo, establece `indent: 72` para omitir el área del icono y comenzar la línea en la columna del título.
- Prefiere utilizar `DividerTheme` para establecer el color y el grosor del divisor de manera global, en lugar de especificarlos en cada `Divider` individual.
- Utiliza `thickness: 1` para divisores visibles en tarjetas o diálogos; confía en el grosor de línea fina predeterminado para separaciones sutiles de listas.
- No abuses de los divisores — las directrices de M3 favorecen el espaciado (padding) y la jerarquía tipográfica para agrupar contenido. Utiliza divisores solo cuando los límites del contenido sean realmente ambiguos.
- Para un divisor vertical entre widgets en un `Row`, utiliza `VerticalDivider` en su lugar, el cual tiene propiedades análogas de `width`, `thickness`, `indent` y `endIndent`.
- En un `ListView`, utiliza `Divider` como separador de lista agregándolo entre los elementos, o utiliza `ListView.separated` con un `separatorBuilder` que devuelva un `Divider`.

## Code Example

```dart
// Indented divider aligned with text in a list (skipping the leading icon area)
Column(
  children: const [
    ListTile(
      leading: Icon(Icons.inbox),
      title: Text('Inbox'),
    ),
    Divider(
      height: 1,
      thickness: 1,
      indent: 72,
      endIndent: 0,
    ),
    ListTile(
      leading: Icon(Icons.send),
      title: Text('Sent'),
    ),
  ],
)
```

## Related Widgets

- **VerticalDivider** — la contraparte vertical de `Divider`; utilízalo dentro de un `Row` para separar secciones horizontales.
- **ListView.separated** — construye un `ListView` con un constructor de separadores automático entre elementos; es más eficiente que insertar manualmente widgets `Divider`.
- **PopupMenuDivider** — un divisor diseñado específicamente para menús dentro de un `PopupMenuButton`, donde un `Divider` estándar podría no renderizarse correctamente.
```
