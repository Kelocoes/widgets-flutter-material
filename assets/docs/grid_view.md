# GridView

A scrollable, two-dimensional grid of widgets that arranges items in rows and columns following Material Design layout principles.

## What is it?

`GridView` is a scrollable widget that lays out its children in a grid pattern. It is built on the `CustomScrollView` and sliver infrastructure, which makes it memory-efficient — only the items visible on screen (plus a configurable cache extent) are kept alive. The grid structure is controlled by a `SliverGridDelegate` that determines how many columns or rows exist, and how much space each cell occupies.

`GridView` comes with four named constructors for common use cases: the default constructor takes a fixed list of children; `GridView.builder` generates items on demand (ideal for large or infinite grids); `GridView.count` creates a fixed-column-count grid in a single line; and `GridView.extent` creates a grid where each cell has a maximum cross-axis extent. The layout delegate — `SliverGridDelegateWithFixedCrossAxisCount` or `SliverGridDelegateWithMaxCrossAxisExtent` — is the key to controlling the grid dimensions.

Material Design 3 uses grids in components such as image galleries, product catalogs, and icon pickers. M3 recommends at least 8 dp of space between grid cells and consistent aspect ratios for clean visual alignment.

## Constructor Signature

```dart
// Most commonly used named constructor
GridView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required SliverGridDelegate gridDelegate,
  required NullableIndexedWidgetBuilder itemBuilder,
  int? itemCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  double? cacheExtent,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `gridDelegate` | `SliverGridDelegate` | required | Controls the layout: number of columns, spacing, and cell aspect ratio. |
| `scrollDirection` | `Axis` | `Axis.vertical` | The primary scroll direction of the grid. |
| `reverse` | `bool` | `false` | Whether to scroll in the opposite direction of the reading axis. |
| `controller` | `ScrollController?` | `null` | Controls and listens to the scroll position. |
| `physics` | `ScrollPhysics?` | platform default | How the grid responds to user scroll gestures. |
| `shrinkWrap` | `bool` | `false` | If true, the grid sizes itself to its content. Use carefully — it disables lazy loading. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Padding around the entire grid content. |
| `itemBuilder` | `NullableIndexedWidgetBuilder` | required (builder) | Builds each grid item by index. |
| `itemCount` | `int?` | `null` | Total number of items. Omit for infinite grids. |
| `cacheExtent` | `double?` | `null` | Pixels beyond the viewport that are pre-built to reduce jank during scrolling. |

**Common `SliverGridDelegate` options:**

| Delegate | Key Parameters | Description |
|---|---|---|
| `SliverGridDelegateWithFixedCrossAxisCount` | `crossAxisCount`, `mainAxisSpacing`, `crossAxisSpacing`, `childAspectRatio` | Fixed number of columns/rows. |
| `SliverGridDelegateWithMaxCrossAxisExtent` | `maxCrossAxisExtent`, `mainAxisSpacing`, `crossAxisSpacing`, `childAspectRatio` | Each cell is at most this wide; column count adapts to screen width. |

## Usage Guidelines

- Prefer `GridView.builder` over the default constructor for any list with more than a few dozen items — it builds cells lazily and avoids creating all widgets upfront.
- Use `SliverGridDelegateWithMaxCrossAxisExtent` instead of a fixed column count for responsive grids that adapt naturally to different screen widths (e.g., phone vs. tablet).
- Never set `shrinkWrap: true` inside an outer `ListView` or `Column` unless the grid is very small — it forces the grid to measure all items at once, eliminating lazy-loading benefits.
- Follow M3 spacing guidelines: use at least 8 dp for `mainAxisSpacing` and `crossAxisSpacing`, and 16 dp for outer grid padding.
- Provide a consistent `childAspectRatio` that fits your content; product cards typically use 3:4 (portrait), while image thumbnails use 1:1 (square).
- Add semantic labels to interactive grid items using `Semantics` or widget properties like `Tooltip` so screen readers can describe each cell.

## Code Example

```dart
// A responsive photo grid that adapts to screen width
GridView.builder(
  padding: const EdgeInsets.all(16),
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 180,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
    childAspectRatio: 1,
  ),
  itemCount: photos.length,
  itemBuilder: (context, index) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(photos[index], fit: BoxFit.cover),
    );
  },
)
```

## Related Widgets

- **`ListView`** — the one-dimensional equivalent of `GridView`; use for simple vertical or horizontal scrolling lists.
- **`Wrap`** — similar to a grid but children wrap automatically without a fixed column count; preferred for tag clouds and filter chips.
- **`SliverGrid`** — the sliver version of `GridView`; use inside `CustomScrollView` to combine the grid with app bars, headers, and other slivers.
- **`GridTile`** — a convenience widget for adding a footer or header label to each cell in a `GridView`.

