# CircleAvatar

A Material Design circle avatar widget typically used to represent a user profile with an image, initials, or an icon.

## Description
A CircleAvatar is a circular image or icon container. It can display an image (via `backgroundImage` or `foregroundImage`), a text representation of a user's name (initials), or a fallback icon. If the background image fails to load or isn't specified, the avatar falls back to the configured background color.

## Key Properties
* **radius**: The size of the avatar, defined as the radius of the circle.
* **backgroundColor**: The color of the circle when there is no background image or the image is loading.
* **foregroundColor**: The default text or icon color inside the avatar.
* **backgroundImage**: An ImageProvider to display as the background image of the circle.
* **foregroundImage**: An ImageProvider to display on top of the background image, which is useful when overlaying text or icons.
* **child**: A widget (usually Text or Icon) to display inside the circle.
