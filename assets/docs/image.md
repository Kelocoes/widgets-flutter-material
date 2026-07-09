# Image

A widget that displays an image.

## Description
The `Image` widget in Flutter displays an image in the UI. In this catalog, we demonstrate the usage of `Image.network` which loads and displays an image from a URL, letting you customize sizing, fitting rules, alignment inside its layout boundary, and repeat behavior.

## Key Properties
- `imageUrl`: The target URL to download/fetch the network image from.
- `width` & `height`: Constraints on the dimensions of the rendered widget.
- `fit`: How the image should be inscribed into the box allocated during layout (`fill`, `contain`, `cover`, `fitWidth`, `fitHeight`, `none`, `scaleDown`).
- `alignment`: How the image is aligned relative to its bounds.
- `repeat`: Repeating strategy if the image does not fill its bounding box (`noRepeat`, `repeat`, `repeatX`, `repeatY`).
