import 'package:flutter/material.dart';
import '../../core/constants/widget_categories.dart';
import '../../core/models/widget_entry.dart';
import '../container_docs/bloc/container_bloc.dart';
import '../container_docs/container_preview.dart';
import '../container_docs/container_properties.dart';
import '../container_docs/container_code.dart';
import '../button_docs/bloc/button_bloc.dart';
import '../button_docs/button_preview.dart';
import '../button_docs/button_properties.dart';
import '../button_docs/button_code.dart';
import '../text_docs/bloc/text_bloc.dart';
import '../text_docs/text_preview.dart';
import '../text_docs/text_properties.dart';
import '../text_docs/text_code.dart';

final List<WidgetEntry> widgetCatalog = [
  WidgetEntry(
    name: 'Container',
    description: 'A convenience widget that combines common painting, positioning, and sizing.',
    category: WidgetCategory.layout,
    routeName: 'container',
    icon: Icons.check_box_outline_blank,
    createBloc: () => ContainerConfigBloc(),
    buildPreview: () => const ContainerPreview(),
    buildProperties: () => const ContainerProperties(),
    generateCode: (bloc) => ContainerCodeGenerator.generate(
      (bloc as ContainerConfigBloc).state,
    ),
    documentation: '''
# Container

A convenience widget that combines common painting, positioning, and sizing widgets.

## Description
A `Container` surrounds the child with padding and then applies additional constraints to the padded extent. It can also apply decorations (like backgrounds, borders, or rounded corners) or transform it in 3D space.

## Key Properties
* **width & height**: Controls the sizing constraints.
* **color**: Background color of the container. If decoration is used, color must be defined inside it instead.
* **padding**: Empty space inside the container borders.
* **margin**: Empty space outside the container borders.
* **alignment**: Aligns the child within the container.
* **borderRadius**: Rounds the corners of the container (requires decoration).
''',
  ),
  WidgetEntry(
    name: 'Button',
    description: 'Material Design button (Elevated, Outlined, Text) options.',
    category: WidgetCategory.input,
    routeName: 'button',
    icon: Icons.smart_button,
    createBloc: () => ButtonConfigBloc(),
    buildPreview: () => const ButtonPreview(),
    buildProperties: () => const ButtonProperties(),
    generateCode: (bloc) => ButtonCodeGenerator.generate(
      (bloc as ButtonConfigBloc).state,
    ),
    documentation: '''
# Button

Material Design buttons let users take actions and make choices with a single tap.

## Description
This interactive explorer showcases three main types of Material Design buttons:
* **ElevatedButton**: High-emphasis buttons with drop shadows, best used for primary actions.
* **OutlinedButton**: Medium-emphasis buttons with borders, best used for secondary actions.
* **TextButton**: Low-emphasis buttons without borders or shadows, best used for tertiary actions.

## Key Properties
* **buttonType**: Switches the button style between Elevated, Outlined, and Text.
* **isEnabled**: If false, disables the button (onPressed is set to null).
* **hasIcon**: Toggle to show an icon next to the text label.
* **backgroundColor & foregroundColor**: Customizes the button style scheme.
''',
  ),
  WidgetEntry(
    name: 'Text',
    description: 'A run of text with single-style.',
    category: WidgetCategory.display,
    routeName: 'text',
    icon: Icons.text_fields,
    createBloc: () => TextConfigBloc(),
    buildPreview: () => const TextPreview(),
    buildProperties: () => const TextProperties(),
    generateCode: (bloc) => TextCodeGenerator.generate(
      (bloc as TextConfigBloc).state,
    ),
    documentation: '''
# Text

The `Text` widget displays a string of text with a single style.

## Description
A run of text with single-style. The string might break across multiple lines or might all be displayed on the same line depending on the layout constraints. The style parameter is optional; if omitted, the text inherits style values from its parent DefaultTextStyle.

## Key Properties
* **fontSize**: Sizing of the font in logical pixels.
* **fontWeight**: Thickness of the glyphs (w100 to w900).
* **color**: Foreground text paint color.
* **textAlign**: Alignment of text horizontally.
* **overflow**: Controls handling of overflowing text (clip, ellipsis, fade).
* **decoration**: Applies underlines, line-throughs, or strike-through lines.
''',
  ),
];
