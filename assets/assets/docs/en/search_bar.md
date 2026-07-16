# SearchBar

A Material Design 3 search input that provides a persistent, styled text field for entering search queries with optional leading and trailing action widgets.

## What is it?

The `SearchBar` widget is Flutter's Material Design 3 implementation of the search bar component. It renders as a rounded, elevated container housing a text input field, a default leading search icon, and space for trailing action widgets such as a mic button or avatar. Unlike a general-purpose `TextField`, `SearchBar` is purpose-built for search interactions and carries the correct M3 shape, elevation, and color tokens out of the box.

`SearchBar` works together with `SearchAnchor`, which attaches the bar to a full-screen or floating search view. `SearchAnchor.bar` is a convenience factory that builds a `SearchBar` that automatically opens a `SearchView` containing search suggestions when tapped. This two-part pattern replaces the older `showSearch()` approach, providing a more integrated, animated experience aligned with M3 search specifications.

In standalone use, `SearchBar` behaves much like a `TextField` — you can attach a `SearchController` (a `TextEditingController` subclass) to read the current query, listen to changes, and programmatically open or close the associated view. The widget is always stateless with respect to the text content; the parent widget or the `SearchController` manages state.

## Constructor Signature

```dart
SearchBar({
  Key? key,
  SearchController? controller,
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  ValueChanged<String>? onChanged,
  ValueChanged<String>? onSubmitted,
  VoidCallback? onTap,
  GestureTapOutsideCallback? onTapOutside,
  FocusNode? focusNode,
  bool autofocus = false,
  String? hintText,
  Widget? leading,
  Iterable<Widget>? trailing,
  EdgeInsetsGeometry? padding,
  WidgetStateProperty<Color?>? backgroundColor,
  WidgetStateProperty<double?>? elevation,
  WidgetStateProperty<Color?>? shadowColor,
  WidgetStateProperty<Color?>? surfaceTintColor,
  WidgetStateProperty<Color?>? overlayColor,
  WidgetStateProperty<BorderSide?>? side,
  WidgetStateProperty<OutlinedBorder?>? shape,
  WidgetStateProperty<EdgeInsetsGeometry?>? textCapitalization,
  TextStyle? textStyle,
  TextStyle? hintStyle,
  BoxConstraints? constraints,
  bool? autoDisposeController,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `controller` | `SearchController?` | `null` | Controls the text and the open/close state of the associated search view. |
| `hintText` | `String?` | `null` | Placeholder text shown inside the bar when no query has been entered. |
| `leading` | `Widget?` | search icon | Widget displayed at the start of the bar, typically an `Icon(Icons.search)`. |
| `trailing` | `Iterable<Widget>?` | `null` | Widgets displayed at the end of the bar (e.g., mic button, avatar, clear button). |
| `onChanged` | `ValueChanged<String>?` | `null` | Called every time the query text changes. |
| `onSubmitted` | `ValueChanged<String>?` | `null` | Called when the user submits the query (presses the keyboard action button). |
| `onTap` | `VoidCallback?` | `null` | Called when the bar is tapped, typically used to open a search view or navigate. |
| `backgroundColor` | `WidgetStateProperty<Color?>?` | theme surface | Background fill color, controllable per material state. |
| `elevation` | `WidgetStateProperty<double?>?` | `3.0` | Shadow elevation of the search bar container. |
| `padding` | `EdgeInsetsGeometry?` | symmetric 8 dp | Inner padding around the content of the bar. |
| `shape` | `WidgetStateProperty<OutlinedBorder?>?` | stadium | The border shape of the bar container. |
| `constraints` | `BoxConstraints?` | `null` | Size constraints applied to the bar. Useful for setting a fixed maximum width. |

## Usage Guidelines

- Use `SearchBar` for persistent search input that is always visible on the screen (e.g., at the top of a browse or discovery page). For search that launches a full-screen experience from a menu or icon, use `SearchAnchor` with `SearchAnchor.bar`.
- Set a descriptive `hintText` (e.g., `'Search recipes...'`) to communicate the scope of the search immediately without labels.
- Add a clear button as a trailing widget that appears only when text is present, to give users a quick way to reset the query.
- Avoid embedding `SearchBar` inside another scrollable widget without appropriate constraints — the bar should remain anchored and visible as the user scrolls through results.
- For accessibility, ensure the search icon and any trailing icons have `Tooltip` or `Semantics` labels so screen readers can describe each action.
- On wide screens (tablets, desktops), constrain the bar width using `constraints: BoxConstraints(maxWidth: 600)` to prevent it from spanning the full screen width, which impairs readability.

## Code Example

```dart
// Standalone SearchBar with a clear button
final SearchController _searchController = SearchController();

SearchBar(
  controller: _searchController,
  hintText: 'Search products...',
  leading: const Icon(Icons.search),
  trailing: [
    ValueListenableBuilder<TextEditingValue>(
      valueListenable: _searchController,
      builder: (context, value, _) {
        return value.text.isEmpty
            ? const SizedBox.shrink()
            : IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () => _searchController.clear(),
              );
      },
    ),
  ],
  onChanged: (String query) {
    // Filter results
  },
)

// SearchBar integrated with SearchAnchor for suggestions
SearchAnchor.bar(
  barHintText: 'Search...',
  suggestionsBuilder: (context, controller) {
    return ['Apple', 'Banana', 'Cherry']
        .where((s) => s.toLowerCase().contains(controller.text.toLowerCase()))
        .map((s) => ListTile(
              title: Text(s),
              onTap: () => controller.closeView(s),
            ))
        .toList();
  },
)
```

## Related Widgets

- **SearchAnchor** — pairs with `SearchBar` to open a floating or full-screen search view containing suggestions or results.
- **TextField** — a general-purpose text input; use it when you need full layout control and the M3 search styling is not required.
- **AppBar** with `actions` — the classic approach to embedding a search icon that navigates to a full-screen search route via `showSearch()`.
- **Autocomplete** — wraps a `TextField` with a suggestion dropdown; an alternative to `SearchAnchor` for simpler suggestion UIs.
