# Stack

A widget that overlays its children on top of each other.

## Description
The `Stack` widget allows you to position children relative to the edges of its box. This is particularly useful for overlaying text on images, creating custom badges, or building complex floating widgets. 

Children of a `Stack` are either **positioned** or **non-positioned**:
* Non-positioned children are aligned according to the `alignment` property.
* Positioned children are wrapped in a `Positioned` widget and placed using specific offsets (e.g. `top`, `left`, `right`, `bottom`).

## Key Properties
* **alignment**: Aligns non-positioned children within the Stack (e.g. `topLeft`, `center`, `bottomRight`).
* **fit**: Dictates how non-positioned children are sized to fit the Stack bounds:
  * `loose`: Sizes non-positioned children constraints loosely (within the Stack's size).
  * `expand`: Forces non-positioned children to match the Stack's size.
  * `passthrough`: Passes the constraints from the Stack's parent directly to its children.
* **clipBehavior**: Determines how to handle children that paint outside the Stack boundaries. Options include `none` (allow overflow), `hardEdge` (clip tightly without anti-aliasing), and `antiAlias`.
