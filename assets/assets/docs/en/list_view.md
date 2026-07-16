# ListView

A scrollable, linear list of widgets that efficiently renders items on demand, following Material Design list component patterns.

## What is it?

`ListView` is the most commonly used scrolling widget in Flutter. It lays out its children one after another along the scroll direction (vertical by default) and provides smooth, physics-driven scrolling. `ListView` is built on the sliver architecture, which means it only keeps visible items (plus a cache area) alive in memory, making it efficient for arbitrarily long lists.

`ListView` has four named constructors tailored to different use cases. The default constructor accepts an explicit list of children and is best for short, static lists. `ListView.builder` generates children lazily using an `itemBuilder` callback — only items near the visible viewport are created, making it ideal for hundreds or thousands of items. `ListView.separated` is like `ListView.builder` but inserts a separator widget between each item, great for dividers or spacing. `ListView.custom` accepts a `SliverChildDelegate` for complete control over child management.

In Material Design 3, lists are a fundamental pattern for displaying collections of related items such as contacts, messages, settings rows, and navigation entries. Flutter's `ListTile` widget is purpose-built to serve as the child of a `ListView` and implements M3 list item specifications.

## Constructor Signature

```dart
// Lazy-loading named constructor (most common)
ListView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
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
| `scrollDirection` | `Axis` | `Axis.vertical` | The axis along which the list scrolls. |
| `reverse` | `bool` | `false` | If true, items are laid out from bottom to top (or right to left). |
| `controller` | `ScrollController?` | `null` | Used to control and observe the scroll position. |
| `physics` | `ScrollPhysics?` | platform default | Defines the scroll behavior (e.g., `BouncingScrollPhysics` on iOS, `ClampingScrollPhysics` on Android). |
| `shrinkWrap` | `bool` | `false` | If true, the list sizes to its children's total height. Disables lazy loading — use sparingly. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Insets the list content. Automatically adapts to `MediaQuery` safe areas. |
| `itemExtent` | `double?` | `null` | If provided, all items have this fixed extent, improving scroll performance significantly. |
| `itemBuilder` | `NullableIndexedWidgetBuilder` | required (builder) | Builds each list item by index; return `null` to terminate the list. |
| `itemCount` | `int?` | `null` | Total number of items. If null, the list is infinite until `itemBuilder` returns `null`. |
| `cacheExtent` | `double?` | `null` | Pixels outside the viewport that are kept alive to reduce jank during fast scrolling. |
| `separatorBuilder` | `IndexedWidgetBuilder` | required (separated) | Builds the separator widget between items — only available in `ListView.separated`. |

## Usage Guidelines

- Always prefer `ListView.builder` over the default constructor for lists with more than ~20 items; it builds only the visible items, keeping memory usage low.
- Set `itemExtent` when all list items have the same height — this allows Flutter to skip measuring each item and significantly speeds up scrolling.
- Avoid `shrinkWrap: true` inside a `Column` or another scrollable unless absolutely necessary — it forces all items to be laid out at once, negating lazy-loading benefits and causing jank.
- For Material Design 3 lists, use `ListTile` as your `itemBuilder` return value — it handles leading icons, title, subtitle, and trailing widgets with correct M3 spacing and typography.
- Add scroll-to-index or scroll-to-offset functionality via a `ScrollController` rather than programmatic widget replacement; this preserves the scroll position and state.
- Ensure each list item has a minimum touch target height of 48 dp (M3 standard) for accessibility compliance.

## Code Example

```dart
// A contact list built lazily with separators
ListView.separated(
  padding: const EdgeInsets.symmetric(vertical: 8),
  itemCount: contacts.length,
  separatorBuilder: (context, index) => const Divider(height: 1),
  itemBuilder: (context, index) {
    final contact = contacts[index];
    return ListTile(
      leading: CircleAvatar(child: Text(contact.initials)),
      title: Text(contact.name),
      subtitle: Text(contact.phone),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => openContact(contact),
    );
  },
)
```

## Related Widgets

- **`GridView`** — the two-dimensional counterpart of `ListView`; arranges children in rows and columns.
- **`SingleChildScrollView`** — use for a scrollable area with a small, static set of children (e.g., a form); wraps a `Column` rather than building lazily.
- **`CustomScrollView`** — use when you need to mix lists, grids, headers, and other slivers in a single scroll view.
- **`ListTile`** — the standard Material Design 3 list item widget; works perfectly as a child of `ListView`.

