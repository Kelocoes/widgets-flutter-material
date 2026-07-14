# Expanded & Flexible

Widgets that control how children of a Row, Column, or Flex expand to fill available space.

## Description
Expanded and Flexible are layout widgets used as children of flex containers (like Row or Column). 
- **Expanded** forces its child to fill all remaining available space along the main axis. It is equivalent to a Flexible with `fit: FlexFit.tight`.
- **Flexible** allows its child to size itself to be smaller than the available space (if `fit: FlexFit.loose`), but still prevents it from overflowing.

Using `flex` integers, you can control the ratio of spacing distributed to each child.

## Key Properties
- **flex**: The flex factor to use for this child (default is 1).
- **fit**: How a flexible child is inscribed into the available space (default is FlexFit.loose for Flexible, tight for Expanded).
- **child**: The widget to be made flexible or expanded.
