# FutureBuilder

A widget that builds its subtree based on the latest snapshot of an asynchronous computation, bridging `Future`-based data fetching and the synchronous Flutter widget tree.

## What is it?

`FutureBuilder<T>` subscribes to a `Future<T>` and calls its `builder` function every time the connection state changes: first while waiting (showing a loader), then when the computation completes with data or an error (showing content or an error message). This removes the need for manual state variables and `setState` calls to track async lifecycle events.

The `builder` receives a `BuildContext` and an `AsyncSnapshot<T>`, which carries the connection state (`none`, `waiting`, `active`, `done`) and either `data` or `error`. By checking `snapshot.connectionState` and `snapshot.hasData`, you can render the appropriate UI for each phase.

An important detail: if the `future` passed to `FutureBuilder` is created inline in the `build` method (e.g., `future: fetchData()`), it will restart on every rebuild. Always create the `Future` in `initState` and store it in a field, then pass the field to `FutureBuilder`.

## Constructor Signature

```dart
FutureBuilder<T>({
  Key? key,
  Future<T>? future,
  T? initialData,
  required Widget Function(BuildContext, AsyncSnapshot<T>) builder,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `future` | `Future<T>?` | `null` | The asynchronous computation whose result drives rebuilds. |
| `builder` | `Widget Function(BuildContext, AsyncSnapshot<T>)` | required | Called on each state change; returns the widget subtree for the current snapshot. |
| `initialData` | `T?` | `null` | Optional seed value shown before the future completes, avoiding an empty-state flash. |

## Usage Guidelines

- Store the `Future` in a `StatefulWidget`'s state field (assigned in `initState`), not inline in the `build` method. Inline futures are recreated on every rebuild, restarting the computation unnecessarily.
- Always handle all three cases in `builder`: `connectionState == waiting` (show `CircularProgressIndicator`), `snapshot.hasError` (show an error message), and `snapshot.hasData` (show the content).
- Use `initialData` to pre-populate the widget with a cached or default value, so users do not see a blank or loading state if data is already available.
- For stream-based data sources (e.g., real-time database updates), use `StreamBuilder` instead of `FutureBuilder`.
- Avoid nesting multiple `FutureBuilder` widgets for data that should be fetched together — combine the futures using `Future.wait([...])` and use a single `FutureBuilder<List<dynamic>>`.
- In production apps, prefer state-management solutions (Provider, Riverpod, Bloc) with dedicated repository layers over raw `FutureBuilder` for complex async flows; `FutureBuilder` is best for simple, isolated data fetches.

## Code Example

```dart
// FutureBuilder fetching user data with loading and error states
class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  late Future<Map<String, String>> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = _fetchUser(); // Assigned once in initState
  }

  Future<Map<String, String>> _fetchUser() async {
    await Future.delayed(const Duration(seconds: 2));
    return {'name': 'Ada Lovelace', 'role': 'Engineer'};
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, String>>(
      future: _userFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final user = snapshot.data!;
        return ListTile(
          title: Text(user['name']!),
          subtitle: Text(user['role']!),
        );
      },
    );
  }
}
```

## Related Widgets

- **StreamBuilder** — the streaming counterpart to `FutureBuilder`; use when the data source emits multiple values over time.
- **CircularProgressIndicator** — the standard loading indicator to show while `connectionState == waiting`.
- **AsyncSnapshot** — the object received by `builder`; inspect its `connectionState`, `data`, and `error` fields to drive UI decisions.
- **ValueListenableBuilder** — an alternative for synchronous `ValueListenable` sources that do not involve futures.
