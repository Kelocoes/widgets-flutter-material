# RefreshIndicator

A Material Design widget that supports "pull-to-refresh" interactions by displaying a progress indicator when a scrollable child is pulled down.

## Description

The `RefreshIndicator` wraps a scrollable widget (such as `ListView`, `GridView`, or any custom scroll view that utilizes `AlwaysScrollableScrollPhysics` or has content overflowing the viewport). When the user pulls the scrollable widget past its boundary, a circular progress indicator appears. Once released, the indicator stays visible while executing the asynchronous `onRefresh` callback, disappearing only when the callback completes.

## Key Properties

- **color**: The color of the refresh indicator icon. If not specified, it falls back to the ThemeData's primary color.
- **backgroundColor**: The background color of the circular indicator track.
- **strokeWidth**: The width of the line used to draw the circular progress indicator.
- **displacement**: The distance from the child widget's edge to where the indicator settles during loading.
- **edgeOffset**: The starting offset where the refresh indicator begins to fade in and slide out.
- **triggerMode**: Determines whether the refresh gesture can be initiated anywhere in the scrollable viewport or only starting from the edge boundary.
