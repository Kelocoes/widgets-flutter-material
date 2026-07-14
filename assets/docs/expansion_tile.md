# ExpansionTile

A single-line ListTile that can be expanded to reveal additional content children.

## Description
An ExpansionTile displays a header tile that, when tapped, expands or collapses to show or hide a list of child widgets. It is useful for creating accordion-like headers, collapsible settings sections, or detail listings.

## Key Properties
* **title**: The primary widget displayed in the tile header, typically a Text widget.
* **subtitle**: An optional subtitle widget displayed below the title.
* **initiallyExpanded**: Whether the tile is initially expanded. Defaults to false.
* **childrenPadding**: The padding applied to the list of expanded children.
* **tilePadding**: The padding applied to the header tile itself.
* **controlAffinity**: Where to place the expand/collapse arrow icon relative to the title (leading, trailing, or platform default).
* **backgroundColor**: The background color of the tile when it is expanded.
* **collapsedBackgroundColor**: The background color of the tile when it is collapsed.
* **textColor**: The color of the header text when expanded.
* **collapsedTextColor**: The color of the header text when collapsed.
* **iconColor**: The color of the expand/collapse arrow icon when expanded.
* **collapsedIconColor**: The color of the expand/collapse arrow icon when collapsed.
* **children**: The list of Widgets displayed when the tile expands.