# RefreshIndicator

A Material Design widget that implements the pull-to-refresh gesture by displaying a circular progress indicator when a scrollable child is pulled beyond its boundary.

## What is it?

`RefreshIndicator` wraps a scrollable widget (such as `ListView`, `GridView`, or `CustomScrollView`) and listens for the user pulling the content downward past its top edge. When released, a `CircularProgressIndicator` appears anchored above the content while the `onRefresh` callback executes. Once the returned `Future` completes, the indicator disappears and the content snaps back.

This "pull-to-refresh" pattern is a widely recognized mobile convention for fetching fresh data. In Material Design 3, the spinner uses the theme's primary color and animates in from above the content. For the gesture to work, the child scroll view must use `AlwaysScrollableScrollPhysics` or have content that already overflows its viewport; otherwise, there is nothing to drag against.

`RefreshIndicator` can also be triggered programmatically through a `GlobalKey<RefreshIndicatorState>` by calling `key.currentState!.show()`, which is useful for adding a refresh button in the `AppBar`.

## Constructor Signature

```dart
RefreshIndicator({
  Key? key,
  required Widget child,
  double displacement = 40.0,
  double edgeOffset = 0.0,
  required Future<void> Function() onRefresh,
  Color? color,
  Color? backgroundColor,
  ScrollNotificationPredicate notificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  double strokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | required | The scrollable widget to wrap (e.g., `ListView`, `GridView`). |
| `onRefresh` | `Future<void> Function()` | required | Async callback invoked when the user releases the pull gesture. |
| `color` | `Color?` | theme primary | Color of the circular progress indicator. |
| `backgroundColor` | `Color?` | theme surface | Background color of the circular indicator container. |
| `displacement` | `double` | `40.0` | Distance from the child's edge where the indicator settles during refresh. |
| `edgeOffset` | `double` | `0.0` | Offset from the scroll boundary where the drag-in animation begins. |
| `strokeWidth` | `double` | `2.5` | Thickness of the circular progress indicator stroke. |
| `triggerMode` | `RefreshIndicatorTriggerMode` | `onEdge` | Whether the refresh triggers only at the edge or anywhere in the scrollable. |
| `semanticsLabel` | `String?` | `null` | Accessibility label for the pull-to-refresh action. |

## Usage Guidelines

- Ensure the `onRefresh` callback returns a `Future<void>` that completes only after the data fetch is fully done. If the future resolves too early, the indicator will disappear before the content updates.
- For `ListView` with few items that do not overflow the viewport, add `physics: const AlwaysScrollableScrollPhysics()` to the scroll view; otherwise the pull gesture cannot be initiated.
- Use `triggerMode: RefreshIndicatorTriggerMode.anywhere` sparingly — it allows the refresh drag to start anywhere in the viewport, which can conflict with other scroll interactions.
- Combine with a `GlobalKey<RefreshIndicatorState>` to add a manual refresh `IconButton` in the `AppBar` for users who prefer tapping over swiping.
- Show a `SnackBar` or update the UI to indicate whether the refresh succeeded or failed after `onRefresh` completes.
- Avoid wrapping non-scrollable widgets with `RefreshIndicator`; the widget only responds to scroll notifications from its child.

## Code Example

```dart
// RefreshIndicator wrapping a ListView with programmatic trigger support
class RefreshableList extends StatefulWidget {
  const RefreshableList({super.key});

  @override
  State<RefreshableList> createState() => _RefreshableListState();
}

class _RefreshableListState extends State<RefreshableList> {
  final _refreshKey = GlobalKey<RefreshIndicatorState>();
  List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  Future<void> _fetchData() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _items = ['New item 1', 'New item 2', 'New item 3']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _refreshKey.currentState!.show(),
          ),
        ],
      ),
      body: RefreshIndicator(
        key: _refreshKey,
        onRefresh: _fetchData,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: _items.length,
          itemBuilder: (context, index) => ListTile(title: Text(_items[index])),
        ),
      ),
    );
  }
}
```

## Related Widgets

- **CircularProgressIndicator** — the indicator widget shown during the refresh animation; `RefreshIndicator` uses a specialized subclass internally.
- **ListView** — the most common scrollable child wrapped by `RefreshIndicator`.
- **FutureBuilder** — an alternative pattern for async data loading; combine with `RefreshIndicator` for pull-to-refresh with `FutureBuilder`-driven content.
- **CustomScrollView** — use when you need a `RefreshIndicator` alongside `SliverAppBar` or other sliver widgets.
