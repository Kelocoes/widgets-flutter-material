# Tooltip

A Material Design tooltip that displays an informational text label when a widget is long-pressed (mobile) or hovered over (desktop/web).

## What is it?

`Tooltip` is a wrapper widget that adds an accessible hint label to any child widget. When the user long-presses (on touch screens) or hovers the pointer (on desktop and web), a small floating label appears near the child showing the `message` text. The tooltip dismisses automatically after a short delay or when the user interacts elsewhere.

Beyond providing in-context help, `Tooltip` plays an important accessibility role: it is the mechanism by which screen readers announce the purpose of icon-only buttons and unlabeled controls. Flutter's built-in `IconButton` and similar widgets already wrap themselves in a `Tooltip` using the `tooltip` parameter, but you can apply `Tooltip` to any custom widget.

In Material Design 3, tooltips use the `inverseSurface` color role for high contrast against the app background, and support both short text labels and richer `richMessage` content via an `InlineSpan`. The `triggerMode` property added in Flutter 2.5 lets you control whether the tooltip fires on `tap`, `longPress`, or only programmatically (`manual`).

## Constructor Signature

```dart
Tooltip({
  Key? key,
  String? message,
  InlineSpan? richMessage,
  double? height,
  EdgeInsetsGeometry? padding,
  EdgeInsetsGeometry? margin,
  double? verticalOffset,
  bool? preferBelow,
  bool? excludeFromSemantics,
  Decoration? decoration,
  TextStyle? textStyle,
  TextAlign? textAlign,
  Duration? waitDuration,
  Duration? showDuration,
  Duration? exitDuration,
  bool enableTapToDismiss = true,
  TooltipTriggerMode? triggerMode,
  bool? enableFeedback,
  void Function(bool)? onTriggered,
  Widget? child,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `message` | `String?` | `null` | Plain-text label shown in the tooltip (mutually exclusive with `richMessage`). |
| `richMessage` | `InlineSpan?` | `null` | Rich text label; use when you need styling or links inside the tooltip. |
| `preferBelow` | `bool?` | `true` | Whether the tooltip appears below the child widget by default. |
| `verticalOffset` | `double?` | `24.0` | Distance between the child's edge and the tooltip box. |
| `waitDuration` | `Duration?` | `0ms` on mobile, `1500ms` on desktop | Delay before the tooltip appears after the trigger gesture. |
| `showDuration` | `Duration?` | `1500ms` | How long the tooltip remains visible after appearing. |
| `triggerMode` | `TooltipTriggerMode?` | `longPress` | Gesture that triggers the tooltip: `tap`, `longPress`, or `manual`. |
| `decoration` | `Decoration?` | rounded rect, inverseSurface | Background shape and color of the tooltip box. |
| `textStyle` | `TextStyle?` | theme bodySmall, onInverseSurface | Text style applied to the `message`. |
| `excludeFromSemantics` | `bool?` | `false` | If `true`, the tooltip text is excluded from the accessibility tree. |
| `enableTapToDismiss` | `bool` | `true` | Whether tapping while the tooltip is visible dismisses it. |

## Usage Guidelines

- Wrap icon-only buttons with `Tooltip` to provide an accessible description; without it, screen reader users will hear only "button" with no context.
- Set `excludeFromSemantics: true` only when the tooltip message duplicates information already available in the semantics tree (e.g., when the child already has a meaningful label).
- On desktop and web, set a `waitDuration` of 500–1500 ms to avoid tooltips flashing on rapid cursor movement over many interactive elements.
- Keep `message` text short — one to five words. Longer explanations belong in a help dialog or documentation link.
- Use `TooltipTriggerMode.tap` for mobile interfaces where long-press would conflict with other gestures (e.g., lists that support long-press selection).
- Do not rely solely on tooltips to convey information that is critical for task completion; tooltips are supplementary hints, not primary UI text.

## Code Example

```dart
// Tooltip wrapping a custom icon-only button
Tooltip(
  message: 'Add to favorites',
  preferBelow: false,
  child: IconButton(
    icon: const Icon(Icons.favorite_outline),
    onPressed: () {
      // Toggle favorite
    },
  ),
)
```

## Related Widgets

- **IconButton** — has a built-in `tooltip` parameter that creates a `Tooltip` wrapper automatically.
- **Semantics** — for finer-grained accessibility annotations when `Tooltip` alone is not sufficient.
- **HoverRegion** — low-level widget for detecting pointer hover events, used internally by `Tooltip` on desktop.
- **MouseRegion** — enables hover detection for custom desktop interactions similar to tooltip hover behavior.
