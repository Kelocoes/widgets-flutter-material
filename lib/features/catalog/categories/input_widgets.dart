import 'package:flutter/material.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../catalog_helper.dart';

import '../../checkbox_docs/bloc/checkbox_bloc.dart';
import '../../checkbox_docs/checkbox_preview.dart';
import '../../checkbox_docs/checkbox_properties.dart';
import '../../checkbox_docs/checkbox_code.dart';

import '../../button_docs/bloc/button_bloc.dart';
import '../../button_docs/button_preview.dart';
import '../../button_docs/button_properties.dart';
import '../../button_docs/button_code.dart';

import '../../switch_docs/bloc/switch_bloc.dart';
import '../../switch_docs/switch_preview.dart';
import '../../switch_docs/switch_properties.dart';
import '../../switch_docs/switch_code.dart';

import '../../slider_docs/bloc/slider_bloc.dart';
import '../../slider_docs/slider_preview.dart';
import '../../slider_docs/slider_properties.dart';
import '../../slider_docs/slider_code.dart';

import '../../text_field_docs/bloc/text_field_bloc.dart';
import '../../text_field_docs/text_field_preview.dart';
import '../../text_field_docs/text_field_properties.dart';
import '../../text_field_docs/text_field_code.dart';

import '../../floating_action_button_docs/bloc/floating_action_button_bloc.dart';
import '../../floating_action_button_docs/floating_action_button_preview.dart';
import '../../floating_action_button_docs/floating_action_button_properties.dart';
import '../../floating_action_button_docs/floating_action_button_code.dart';

import '../../segmented_button_docs/bloc/segmented_button_bloc.dart';
import '../../segmented_button_docs/segmented_button_preview.dart';
import '../../segmented_button_docs/segmented_button_properties.dart';
import '../../segmented_button_docs/segmented_button_code.dart';

import '../../dropdown_button_docs/bloc/dropdown_button_bloc.dart';
import '../../dropdown_button_docs/dropdown_button_preview.dart';
import '../../dropdown_button_docs/dropdown_button_properties.dart';
import '../../dropdown_button_docs/dropdown_button_code.dart';

import '../../radio_docs/bloc/radio_bloc.dart';
import '../../radio_docs/radio_preview.dart';
import '../../radio_docs/radio_properties.dart';
import '../../radio_docs/radio_code.dart';

import '../../date_picker_docs/bloc/date_picker_bloc.dart';
import '../../date_picker_docs/date_picker_preview.dart';
import '../../date_picker_docs/date_picker_properties.dart';
import '../../date_picker_docs/date_picker_code.dart';

import '../../search_bar_docs/bloc/search_bar_bloc.dart';
import '../../search_bar_docs/search_bar_preview.dart';
import '../../search_bar_docs/search_bar_properties.dart';
import '../../search_bar_docs/search_bar_code.dart';

import '../../time_picker_docs/bloc/time_picker_bloc.dart';
import '../../time_picker_docs/time_picker_preview.dart';
import '../../time_picker_docs/time_picker_properties.dart';
import '../../time_picker_docs/time_picker_code.dart';

import '../../icon_button_docs/bloc/icon_button_bloc.dart';
import '../../icon_button_docs/icon_button_preview.dart';
import '../../icon_button_docs/icon_button_properties.dart';
import '../../icon_button_docs/icon_button_code.dart';

import '../../range_slider_docs/bloc/range_slider_bloc.dart';
import '../../range_slider_docs/range_slider_preview.dart';
import '../../range_slider_docs/range_slider_properties.dart';
import '../../range_slider_docs/range_slider_code.dart';

import '../../checkbox_list_tile_docs/bloc/checkbox_list_tile_bloc.dart';
import '../../checkbox_list_tile_docs/checkbox_list_tile_preview.dart';
import '../../checkbox_list_tile_docs/checkbox_list_tile_properties.dart';
import '../../checkbox_list_tile_docs/checkbox_list_tile_code.dart';

import '../../form_docs/bloc/form_bloc.dart';
import '../../form_docs/form_preview.dart';
import '../../form_docs/form_properties.dart';
import '../../form_docs/form_code.dart';

final List<WidgetEntry> inputWidgets = [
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
    buildProvider: provider<CheckboxConfigBloc>((b) => b as CheckboxConfigBloc),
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
    buildProvider: provider<ButtonConfigBloc>((b) => b as ButtonConfigBloc),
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
    buildProvider: provider<SwitchConfigBloc>((b) => b as SwitchConfigBloc),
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
    buildProvider: provider<SliderConfigBloc>((b) => b as SliderConfigBloc),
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
    buildProvider: provider<TextFieldConfigBloc>((b) => b as TextFieldConfigBloc),
  ),
  WidgetEntry(
    name: 'FloatingActionButton',
    description: 'A Floating Action Button (FAB) represents the primary action of a screen.',
    category: WidgetCategory.input,
    routeName: 'floating-action-button',
    icon: Icons.add_circle,
    createBloc: () => FloatingActionButtonConfigBloc(),
    buildPreview: () => const FloatingActionButtonPreview(),
    buildProperties: () => const FloatingActionButtonProperties(),
    generateCode: (bloc) => FloatingActionButtonCodeGenerator.generate(
      (bloc as FloatingActionButtonConfigBloc).state,
    ),
    documentation: 'assets/docs/floating_action_button.md',
    buildProvider: provider<FloatingActionButtonConfigBloc>((b) => b as FloatingActionButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'SegmentedButton',
    description: 'A SegmentedButton allows users to select a value from a small set of options.',
    category: WidgetCategory.input,
    routeName: 'segmented-button',
    icon: Icons.splitscreen,
    createBloc: () => SegmentedButtonConfigBloc(),
    buildPreview: () => const SegmentedButtonPreview(),
    buildProperties: () => const SegmentedButtonProperties(),
    generateCode: (bloc) => SegmentedButtonCodeGenerator.generate(
      (bloc as SegmentedButtonConfigBloc).state,
    ),
    documentation: 'assets/docs/segmented_button.md',
    buildProvider: provider<SegmentedButtonConfigBloc>((b) => b as SegmentedButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'DropdownButton',
    description: 'A Material Design button for selecting from a list of items.',
    category: WidgetCategory.input,
    routeName: 'dropdown-button',
    icon: Icons.arrow_drop_down_circle,
    createBloc: () => DropdownButtonConfigBloc(),
    buildPreview: () => const DropdownButtonPreview(),
    buildProperties: () => const DropdownButtonProperties(),
    generateCode: (bloc) => DropdownButtonCodeGenerator.generate(
      (bloc as DropdownButtonConfigBloc).state,
    ),
    documentation: 'assets/docs/dropdown_button.md',
    buildProvider: provider<DropdownButtonConfigBloc>((b) => b as DropdownButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'Radio',
    description: 'A Material Design radio button for selecting one option from a set.',
    category: WidgetCategory.input,
    routeName: 'radio',
    icon: Icons.radio_button_checked,
    createBloc: () => RadioConfigBloc(),
    buildPreview: () => const RadioPreview(),
    buildProperties: () => const RadioProperties(),
    generateCode: (bloc) => RadioCodeGenerator.generate(
      (bloc as RadioConfigBloc).state,
    ),
    documentation: 'assets/docs/radio.md',
    buildProvider: provider<RadioConfigBloc>((b) => b as RadioConfigBloc),
  ),
  WidgetEntry(
    name: 'DatePicker',
    description: 'A Material Design date picker selector dialog or inline calendar widget.',
    category: WidgetCategory.input,
    routeName: 'date-picker',
    icon: Icons.calendar_today,
    createBloc: () => DatePickerConfigBloc(),
    buildPreview: () => const DatePickerPreview(),
    buildProperties: () => const DatePickerProperties(),
    generateCode: (bloc) => DatePickerCodeGenerator.generate(
      (bloc as DatePickerConfigBloc).state,
    ),
    documentation: 'assets/docs/date_picker.md',
    buildProvider: provider<DatePickerConfigBloc>((b) => b as DatePickerConfigBloc),
  ),
  WidgetEntry(
    name: 'SearchBar',
    description: 'A Material Design search bar that allows users to type queries and view suggestions.',
    category: WidgetCategory.input,
    routeName: 'search-bar',
    icon: Icons.search,
    createBloc: () => SearchBarConfigBloc(),
    buildPreview: () => const SearchBarPreview(),
    buildProperties: () => const SearchBarProperties(),
    generateCode: (bloc) => SearchBarCodeGenerator.generate(
      (bloc as SearchBarConfigBloc).state,
    ),
    documentation: 'assets/docs/search_bar.md',
    buildProvider: provider<SearchBarConfigBloc>((b) => b as SearchBarConfigBloc),
  ),
  WidgetEntry(
    name: 'TimePicker',
    description: 'A Material Design time picker selector dialog widget.',
    category: WidgetCategory.input,
    routeName: 'time-picker',
    icon: Icons.access_time,
    createBloc: () => TimePickerConfigBloc(),
    buildPreview: () => const TimePickerPreview(),
    buildProperties: () => const TimePickerProperties(),
    generateCode: (bloc) => TimePickerCodeGenerator.generate(
      (bloc as TimePickerConfigBloc).state,
    ),
    documentation: 'assets/docs/time_picker.md',
    buildProvider: provider<TimePickerConfigBloc>((b) => b as TimePickerConfigBloc),
  ),
  WidgetEntry(
    name: 'IconButton',
    description: 'A Material Design icon button.',
    category: WidgetCategory.input,
    routeName: 'icon-button',
    icon: Icons.crop_free,
    createBloc: () => IconButtonConfigBloc(),
    buildPreview: () => const IconButtonPreview(),
    buildProperties: () => const IconButtonProperties(),
    generateCode: (bloc) => IconButtonCodeGenerator.generate(
      (bloc as IconButtonConfigBloc).state,
    ),
    documentation: 'assets/docs/icon_button.md',
    buildProvider: provider<IconButtonConfigBloc>((b) => b as IconButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'RangeSlider',
    description: 'A Material Design slider for selecting a range of values.',
    category: WidgetCategory.input,
    routeName: 'range-slider',
    icon: Icons.linear_scale_sharp,
    createBloc: () => RangeSliderConfigBloc(),
    buildPreview: () => const RangeSliderPreview(),
    buildProperties: () => const RangeSliderProperties(),
    generateCode: (bloc) => RangeSliderCodeGenerator.generate(
      (bloc as RangeSliderConfigBloc).state,
    ),
    documentation: 'assets/docs/range_slider.md',
    buildProvider: provider<RangeSliderConfigBloc>((b) => b as RangeSliderConfigBloc),
  ),
  WidgetEntry(
    name: 'CheckboxListTile',
    description: 'A ListTile with a Checkbox.',
    category: WidgetCategory.input,
    routeName: 'checkbox-list-tile',
    icon: Icons.checklist,
    createBloc: () => CheckboxListTileConfigBloc(),
    buildPreview: () => const CheckboxListTilePreview(),
    buildProperties: () => const CheckboxListTileProperties(),
    generateCode: (bloc) => CheckboxListTileCodeGenerator.generate(
      (bloc as CheckboxListTileConfigBloc).state,
    ),
    documentation: 'assets/docs/checkbox_list_tile.md',
    buildProvider: provider<CheckboxListTileConfigBloc>((b) => b as CheckboxListTileConfigBloc),
  ),
  WidgetEntry(
    name: 'Form',
    description: 'A container widget for grouping together and validating multiple form field inputs.',
    category: WidgetCategory.input,
    routeName: 'form',
    icon: Icons.format_align_justify,
    createBloc: () => FormConfigBloc(),
    buildPreview: () => const FormPreview(),
    buildProperties: () => const FormProperties(),
    generateCode: (bloc) => FormCodeGenerator.generate(
      (bloc as FormConfigBloc).state,
    ),
    documentation: 'assets/docs/form.md',
    buildProvider: provider<FormConfigBloc>((b) => b as FormConfigBloc),
  ),
];
