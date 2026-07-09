import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import '../switch_docs/bloc/switch_bloc.dart';
import '../switch_docs/switch_preview.dart';
import '../switch_docs/switch_properties.dart';
import '../switch_docs/switch_code.dart';
import '../slider_docs/bloc/slider_bloc.dart';
import '../slider_docs/slider_preview.dart';
import '../slider_docs/slider_properties.dart';
import '../slider_docs/slider_code.dart';
import '../icon_docs/bloc/icon_bloc.dart';
import '../icon_docs/icon_preview.dart';
import '../icon_docs/icon_properties.dart';
import '../icon_docs/icon_code.dart';
import '../card_docs/bloc/card_bloc.dart';
import '../card_docs/card_preview.dart';
import '../card_docs/card_properties.dart';
import '../card_docs/card_code.dart';
import '../padding_docs/bloc/padding_bloc.dart';
import '../padding_docs/padding_preview.dart';
import '../padding_docs/padding_properties.dart';
import '../padding_docs/padding_code.dart';
import '../row_docs/bloc/row_bloc.dart';
import '../row_docs/row_preview.dart';
import '../row_docs/row_properties.dart';
import '../row_docs/row_code.dart';
<<<<<<< HEAD
import '../image_docs/bloc/image_bloc.dart';
import '../image_docs/image_preview.dart';
import '../image_docs/image_properties.dart';
import '../image_docs/image_code.dart';
import '../checkbox_docs/bloc/checkbox_bloc.dart';
import '../checkbox_docs/checkbox_preview.dart';
import '../checkbox_docs/checkbox_properties.dart';
import '../checkbox_docs/checkbox_code.dart';
=======
import '../text_field_docs/bloc/text_field_bloc.dart';
import '../text_field_docs/text_field_preview.dart';
import '../text_field_docs/text_field_properties.dart';
import '../text_field_docs/text_field_code.dart';
>>>>>>> subagent-TextField-Implementer-self-8f991ef9

/// Creates a typed [buildProvider] function for a given BLoC type.
Widget Function(Bloc, Widget) _provider<B extends Bloc>(B Function(Bloc) cast) =>
    (bloc, child) => BlocProvider<B>.value(
          value: cast(bloc),
          child: child,
        );

final List<WidgetEntry> widgetCatalog = [
  WidgetEntry(
    name: 'Checkbox',
    description: 'A Material Design control that allows users to toggle a setting or select multiple items.',
    category: WidgetCategory.input,
    routeName: 'checkbox',
    icon: Icons.check_box,
    createBloc: () => CheckboxConfigBloc(),
    buildPreview: () => const CheckboxPreview(),
    buildProperties: () => const CheckboxProperties(),
    generateCode: (bloc) => CheckboxCodeGenerator.generate(
      (bloc as CheckboxConfigBloc).state,
    ),
    documentation: 'assets/docs/checkbox.md',
    buildProvider: _provider<CheckboxConfigBloc>((b) => b as CheckboxConfigBloc),
  ),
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
    documentation: 'assets/docs/container.md',
    buildProvider: _provider<ContainerConfigBloc>((b) => b as ContainerConfigBloc),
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
    documentation: 'assets/docs/button.md',
    buildProvider: _provider<ButtonConfigBloc>((b) => b as ButtonConfigBloc),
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
    documentation: 'assets/docs/text.md',
    buildProvider: _provider<TextConfigBloc>((b) => b as TextConfigBloc),
  ),
  WidgetEntry(
    name: 'Switch',
    description: 'A Material Design selection control that allows users to toggle a setting on or off.',
    category: WidgetCategory.input,
    routeName: 'switch',
    icon: Icons.toggle_on,
    createBloc: () => SwitchConfigBloc(),
    buildPreview: () => const SwitchPreview(),
    buildProperties: () => const SwitchProperties(),
    generateCode: (bloc) => SwitchCodeGenerator.generate(
      (bloc as SwitchConfigBloc).state,
    ),
    documentation: 'assets/docs/switch.md',
    buildProvider: _provider<SwitchConfigBloc>((b) => b as SwitchConfigBloc),
  ),
  WidgetEntry(
    name: 'Slider',
    description: 'A Material Design control for selecting a single value from a range of values.',
    category: WidgetCategory.input,
    routeName: 'slider',
    icon: Icons.linear_scale,
    createBloc: () => SliderConfigBloc(),
    buildPreview: () => const SliderPreview(),
    buildProperties: () => const SliderProperties(),
    generateCode: (bloc) => SliderCodeGenerator.generate(
      (bloc as SliderConfigBloc).state,
    ),
    documentation: 'assets/docs/slider.md',
    buildProvider: _provider<SliderConfigBloc>((b) => b as SliderConfigBloc),
  ),
  WidgetEntry(
    name: 'Icon',
    description: 'A graphical icon helper widget.',
    category: WidgetCategory.display,
    routeName: 'icon',
    icon: Icons.star,
    createBloc: () => IconConfigBloc(),
    buildPreview: () => const IconPreview(),
    buildProperties: () => const IconProperties(),
    generateCode: (bloc) => IconCodeGenerator.generate(
      (bloc as IconConfigBloc).state,
    ),
    documentation: 'assets/docs/icon.md',
    buildProvider: _provider<IconConfigBloc>((b) => b as IconConfigBloc),
  ),
  WidgetEntry(
    name: 'Card',
    description: 'A Material Design card with slightly rounded corners and an elevation shadow.',
    category: WidgetCategory.display,
    routeName: 'card',
    icon: Icons.credit_card,
    createBloc: () => CardConfigBloc(),
    buildPreview: () => const CardPreview(),
    buildProperties: () => const CardProperties(),
    generateCode: (bloc) => CardCodeGenerator.generate(
      (bloc as CardConfigBloc).state,
    ),
    documentation: 'assets/docs/card.md',
    buildProvider: _provider<CardConfigBloc>((b) => b as CardConfigBloc),
  ),
  WidgetEntry(
    name: 'Padding',
    description: 'A widget that insets its child by the given padding.',
    category: WidgetCategory.layout,
    routeName: 'padding',
    icon: Icons.space_bar,
    createBloc: () => PaddingConfigBloc(),
    buildPreview: () => const PaddingPreview(),
    buildProperties: () => const PaddingProperties(),
    generateCode: (bloc) => PaddingCodeGenerator.generate(
      (bloc as PaddingConfigBloc).state,
    ),
    documentation: 'assets/docs/padding.md',
    buildProvider: _provider<PaddingConfigBloc>((b) => b as PaddingConfigBloc),
  ),
  WidgetEntry(
    name: 'Row',
    description: 'A widget that displays its children in a horizontal array.',
    category: WidgetCategory.layout,
    routeName: 'row',
    icon: Icons.view_column,
    createBloc: () => RowConfigBloc(),
    buildPreview: () => const RowPreview(),
    buildProperties: () => const RowProperties(),
    generateCode: (bloc) => RowCodeGenerator.generate(
      (bloc as RowConfigBloc).state,
    ),
    documentation: 'assets/docs/row.md',
    buildProvider: _provider<RowConfigBloc>((b) => b as RowConfigBloc),
  ),
  WidgetEntry(
    name: 'Image',
    description: 'A widget that displays an image, supporting sizing, fitting, alignment, and repeat options.',
    category: WidgetCategory.display,
    routeName: 'image',
    icon: Icons.image,
    createBloc: () => ImageConfigBloc(),
    buildPreview: () => const ImagePreview(),
    buildProperties: () => const ImageProperties(),
    generateCode: (bloc) => ImageCodeGenerator.generate(
      (bloc as ImageConfigBloc).state,
    ),
    documentation: 'assets/docs/image.md',
    buildProvider: _provider<ImageConfigBloc>((b) => b as ImageConfigBloc),
  ),
  WidgetEntry(
    name: 'TextField',
    description: 'A Material Design text field widget for text input.',
    category: WidgetCategory.input,
    routeName: 'text-field',
    icon: Icons.edit,
    createBloc: () => TextFieldConfigBloc(),
    buildPreview: () => const TextFieldPreview(),
    buildProperties: () => const TextFieldProperties(),
    generateCode: (bloc) => TextFieldCodeGenerator.generate(
      (bloc as TextFieldConfigBloc).state,
    ),
    documentation: 'assets/docs/text_field.md',
    buildProvider: _provider<TextFieldConfigBloc>((b) => b as TextFieldConfigBloc),
  ),
];
