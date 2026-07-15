# Padding

A widget that insets its child by the given padding, creating breathing room in your layouts.

## What is it?

`Padding` is a dedicated layout widget that applies empty space around a single child widget using an `EdgeInsetsGeometry` value. While `Container` also has a `padding` property, using the standalone `Padding` widget is preferred when padding is the only transformation you need — it is lighter, more readable, and clearly communicates its purpose to other developers.

The amount of space is specified with the `EdgeInsets` class, which supports uniform padding on all sides, symmetric padding for horizontal and vertical axes, or per-side control. Flutter resolves padding values at layout time after taking into account the text direction (LTR vs RTL), so using directional variants like `EdgeInsetsDirectional` ensures correct behavior for international apps.

In Material Design 3, adequate padding is critical for establishing visual hierarchy and touch target size. M3 recommends a minimum touch target height of 48 dp and generally advises at least 16 dp of horizontal margin from screen edges for most content areas.

## Constructor Signature

```dart
Padding({
  Key? key,
  required EdgeInsetsGeometry padding,
  Widget? child,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `padding` | `EdgeInsetsGeometry` | required | The insets to apply around the child. Cannot be negative. |
| `child` | `Widget?` | `null` | The widget to inset. If null, the widget occupies the given padding area as empty space. |

**Common `EdgeInsets` constructors:**

| Constructor | Description |
|---|---|
| `EdgeInsets.all(value)` | Applies the same inset to all four sides. |
| `EdgeInsets.symmetric(vertical, horizontal)` | Different insets for vertical (top/bottom) and horizontal (left/right) axes. |
| `EdgeInsets.only(left, top, right, bottom)` | Individual control for each side; unspecified sides default to 0. |
| `EdgeInsets.fromLTRB(left, top, right, bottom)` | Positional shorthand for all four sides. |

## Usage Guidelines

- Prefer `Padding` over `Container` when padding is the only thing you need — it avoids constructing unnecessary internal widgets.
- Always use `EdgeInsetsDirectional` (or `EdgeInsets.symmetric`) for apps that must support right-to-left languages; directional variants flip `start` and `end` automatically.
- Follow M3 spacing guidelines: use 16 dp horizontal padding for standard content areas, 24 dp for dialogs, and 8 dp between inline elements such as list item content.
- Never use negative padding — Flutter will throw an assertion. Use a `Transform.translate` or a `Stack` with negative positioning if you need overlap effects.
- When `Padding` has no child, it creates an invisible spacer. Prefer `SizedBox` for blank spacing because it is more explicit about its intent.

## Code Example

```dart
// Adding consistent padding around a text label
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  child: Text(
    'Material Design 3 recommends 16 dp horizontal margins.',
    style: Theme.of(context).textTheme.bodyMedium,
  ),
)
```

## Related Widgets

- **`Container`** — use when you need padding combined with decoration, size constraints, or alignment in a single widget.
- **`SizedBox`** — use for fixed-size blank spacing between widgets instead of a childless `Padding`.
- **`EdgeInsets`** — the class used to specify padding values; also used by `Container`, `ListTile`, `Card`, and many other Material widgets.
- **`Sliver­Padding`** — the sliver-equivalent of `Padding`, used inside `CustomScrollView` to add insets around sliver children.

