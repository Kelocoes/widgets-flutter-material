# LinearProgressIndicator

A Material Design linear progress indicator, also known as a progress bar.

## Description
A widget that shows progress along a line. There are two kinds of progress indicators: determinate and indeterminate. Determinate indicators display the percentage of progress completed. Indeterminate indicators show an animation that displays progress without indicating how much is left.

## Key Properties
* **value**: The progress value between 0.0 and 1.0. If null, the indicator is indeterminate and animates continuously.
* **minHeight**: The minimum height of the indicator line. Defaults to 4.0.
* **borderRadius**: The border radius of the indicator's corners.
* **backgroundColor**: The color of the track of the progress indicator.
* **valueColor**: The progress indicator's color, typically defined as an AlwaysStoppedAnimation<Color>.