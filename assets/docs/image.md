# Image

A widget that displays a raster image from a variety of sources including network URLs, local assets, memory buffers, and the device file system.

## What is it?

The `Image` widget is Flutter's primary tool for displaying bitmap images. It supports multiple image sources through named constructors: `Image.network` loads from a URL, `Image.asset` reads from the app bundle, `Image.file` reads from the device file system, and `Image.memory` decodes from a byte array. All constructors share the same set of layout and appearance properties.

Flutter uses an image cache (`PaintingBinding.instance.imageCache`) to decode and store images in memory, so repeated displays of the same image URL or asset do not incur repeated decode costs. For network images, `Image.network` provides built-in loading and error states via `loadingBuilder` and `errorBuilder`, giving you full control over placeholder and error UI.

Material Design 3 does not prescribe a specific `Image` widget, but it does define how images behave within components such as cards, list tiles, and hero images — always respecting aspect ratio, meaningful cropping with `BoxFit.cover`, and smooth loading transitions.

## Constructor Signature

```dart
// From a network URL
Image.network(
  String src, {
  Key? key,
  double? width,
  double? height,
  BoxFit? fit,
  Alignment alignment = Alignment.center,
  ImageRepeat repeat = ImageRepeat.noRepeat,
  Color? color,
  BlendMode? colorBlendMode,
  bool gaplessPlayback = false,
  Widget Function(BuildContext, Widget, ImageChunkEvent?)? loadingBuilder,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
  String? semanticLabel,
  bool excludeFromSemantics = false,
  FilterQuality filterQuality = FilterQuality.low,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `src` / `image` | `String` / `ImageProvider` | required | The image source (URL string for `Image.network`, `ImageProvider` for base constructor). |
| `width` | `double?` | `null` | Desired width of the rendered image box in logical pixels. |
| `height` | `double?` | `null` | Desired height of the rendered image box in logical pixels. |
| `fit` | `BoxFit?` | `null` | How to inscribe the image into its box: `cover`, `contain`, `fill`, `fitWidth`, `fitHeight`, `scaleDown`, `none`. |
| `alignment` | `AlignmentGeometry` | `Alignment.center` | How to align the image within its bounds when it does not fill the box. |
| `repeat` | `ImageRepeat` | `ImageRepeat.noRepeat` | Whether to tile the image if it is smaller than its box. |
| `color` | `Color?` | `null` | Color to blend with the image using `colorBlendMode`. |
| `colorBlendMode` | `BlendMode?` | `null` | Blend mode applied when `color` is set (e.g., `BlendMode.darken`). |
| `loadingBuilder` | `Widget Function(...)?` | `null` | Builder called while the image loads; use for progress indicators or placeholders. |
| `errorBuilder` | `Widget Function(...)?` | `null` | Builder called if the image fails to load; provides a fallback widget. |
| `semanticLabel` | `String?` | `null` | Text description of the image for screen readers. |
| `filterQuality` | `FilterQuality` | `FilterQuality.low` | Rendering quality: `none`, `low`, `medium`, `high`. Higher quality is more expensive. |

## Usage Guidelines

- Always specify `fit: BoxFit.cover` when displaying images in fixed-size containers (cards, avatars) to ensure the image fills the space without distortion.
- Provide both `loadingBuilder` and `errorBuilder` for network images to handle slow connections and failed requests gracefully in production apps.
- Use `semanticLabel` to describe the image's content for users relying on screen readers; set `excludeFromSemantics: true` for purely decorative images.
- When displaying large network images, consider using the `cached_network_image` package for persistent disk caching, reducing redundant downloads.
- For images used as backgrounds inside a `Container`, prefer `DecorationImage` inside a `BoxDecoration` instead of stacking widgets — it integrates better with clipping and border radius.
- Avoid setting both `width` and `height` independently without specifying `fit` — doing so can distort the image's aspect ratio.

## Code Example

```dart
// Network image with loading placeholder and error fallback
Image.network(
  'https://picsum.photos/400/300',
  width: 400,
  height: 300,
  fit: BoxFit.cover,
  semanticLabel: 'A random landscape photo',
  loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) return child;
    return const Center(child: CircularProgressIndicator());
  },
  errorBuilder: (context, error, stackTrace) {
    return const Icon(Icons.broken_image, size: 48);
  },
)
```

## Related Widgets

- **DecorationImage** — displays an image as the background decoration of a `Container`; supports `fit`, `alignment`, and `colorFilter` within `BoxDecoration`.
- **FadeInImage** — shows a placeholder while the target image loads and fades it in when ready; a simpler alternative to a manual `loadingBuilder`.
- **CircleAvatar** — displays a circular image (via `backgroundImage`) for user profile pictures; handles clipping automatically.
- **CachedNetworkImage** — third-party widget (from the `cached_network_image` package) that caches images to disk for offline support.
