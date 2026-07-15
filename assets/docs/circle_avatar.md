# CircleAvatar

A Material Design circular container used to represent a user's identity through a profile image, initials, or icon.

## What is it?

`CircleAvatar` is a simple but highly practical widget that renders a circular area filled with a background color or image. It is most commonly used to display a user's profile picture in list items, app bars, comments, and contact cards. When a profile image is not available or fails to load, the avatar gracefully falls back to a `backgroundColor` with a `child` widget — typically a `Text` with the user's initials or an `Icon`.

Material Design 3 uses circular avatars extensively in list tiles, navigation drawers, account menus, and the new `NavigationDrawerDestination`. The standard avatar radius is 20 dp for list items and up to 40 dp for profile headers. Flutter's `CircleAvatar` handles the circular clip automatically via an internal `ClipOval`, so you do not need to apply clipping manually.

The `foregroundImage` property takes priority over `backgroundImage` when both are provided. If `foregroundImage` fails to load, it falls back to `backgroundImage`, and then to `backgroundColor` with `child`.

## Constructor Signature

```dart
CircleAvatar({
  Key? key,
  Widget? child,
  Color? backgroundColor,
  ImageProvider<Object>? backgroundImage,
  ImageProvider<Object>? foregroundImage,
  ImageErrorListener? onBackgroundImageError,
  ImageErrorListener? onForegroundImageError,
  Color? foregroundColor,
  double? radius,
  double? minRadius,
  double? maxRadius,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget?` | `null` | Widget rendered inside the circle; typically a `Text` with initials or an `Icon`. |
| `radius` | `double?` | `20.0` | Radius of the circle in logical pixels. Determines the overall size. |
| `backgroundColor` | `Color?` | `colorScheme.primaryContainer` | Fill color shown when no image is present or while the image loads. |
| `foregroundColor` | `Color?` | `colorScheme.onPrimaryContainer` | Default color applied to `child` text or icon. |
| `backgroundImage` | `ImageProvider?` | `null` | Image drawn as the avatar background (e.g., `NetworkImage`, `AssetImage`). |
| `foregroundImage` | `ImageProvider?` | `null` | Image drawn on top of `backgroundImage`; takes priority if both are set. |
| `onBackgroundImageError` | `ImageErrorListener?` | `null` | Callback when `backgroundImage` fails to load. |
| `onForegroundImageError` | `ImageErrorListener?` | `null` | Callback when `foregroundImage` fails to load. |
| `minRadius` | `double?` | `null` | Minimum radius when `radius` is null; used with flex-based layouts. |
| `maxRadius` | `double?` | `null` | Maximum radius when `radius` is null; used with flex-based layouts. |

## Usage Guidelines

- Always provide a fallback `child` (initials or icon) and `backgroundColor` for when an image cannot be loaded, ensuring the avatar always has meaningful content.
- Derive `backgroundColor` from `Theme.of(context).colorScheme` — for example, alternating between `primaryContainer` and `secondaryContainer` for different users in a contact list creates visual variety without custom colors.
- Keep avatar sizes consistent within a given context: use a 20 dp radius (40 dp diameter) for list tiles and chat bubbles, and a 40 dp radius (80 dp diameter) for profile headers.
- Do not manually clip content placed inside a `CircleAvatar` — the widget handles clipping internally. Adding your own `ClipOval` is redundant.
- When using `NetworkImage` as `backgroundImage`, handle loading and error states by providing `onBackgroundImageError` and ensuring the `child` initials are always rendered as a fallback.
- For accessibility, if the avatar represents a specific user and no adjacent text names them, wrap the `CircleAvatar` in a `Semantics` widget with a descriptive `label`.

## Code Example

```dart
// Avatar with network image and initials fallback
CircleAvatar(
  radius: 28,
  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
  foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
  backgroundImage: const NetworkImage('https://example.com/user.jpg'),
  onBackgroundImageError: (_, __) {},
  child: const Text('AB'), // shown if image fails
)
```

## Related Widgets

- **ListTile** — commonly uses `CircleAvatar` as its `leading` widget to show user photos or initials in list items.
- **ClipOval** — the lower-level clipping widget used internally by `CircleAvatar`; use it directly when you need a circular clip around arbitrary custom content.
- **Badge** — can be stacked on top of a `CircleAvatar` to indicate status (online/offline) or notification count.
- **NetworkImage** — the `ImageProvider` used to load avatar images from a URL; pass it to `backgroundImage`.
