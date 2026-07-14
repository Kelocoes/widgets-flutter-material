import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/widget_categories.dart';
import '../../core/models/widget_entry.dart';

// Original Imports
import '../snack_bar_docs/bloc/snack_bar_bloc.dart';
import '../snack_bar_docs/snack_bar_preview.dart';
import '../snack_bar_docs/snack_bar_properties.dart';
import '../snack_bar_docs/snack_bar_code.dart';
import '../alert_dialog_docs/bloc/alert_dialog_bloc.dart';
import '../alert_dialog_docs/alert_dialog_preview.dart';
import '../alert_dialog_docs/alert_dialog_properties.dart';
import '../alert_dialog_docs/alert_dialog_code.dart';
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
import '../image_docs/bloc/image_bloc.dart';
import '../image_docs/image_preview.dart';
import '../image_docs/image_properties.dart';
import '../image_docs/image_code.dart';
import '../checkbox_docs/bloc/checkbox_bloc.dart';
import '../checkbox_docs/checkbox_preview.dart';
import '../checkbox_docs/checkbox_properties.dart';
import '../checkbox_docs/checkbox_code.dart';
import '../text_field_docs/bloc/text_field_bloc.dart';
import '../text_field_docs/text_field_preview.dart';
import '../text_field_docs/text_field_properties.dart';
import '../text_field_docs/text_field_code.dart';
import '../navigation_bar_docs/bloc/navigation_bar_bloc.dart';
import '../navigation_bar_docs/navigation_bar_preview.dart';
import '../navigation_bar_docs/navigation_bar_properties.dart';
import '../navigation_bar_docs/navigation_bar_code.dart';
import '../navigation_rail_docs/bloc/navigation_rail_bloc.dart';
import '../navigation_rail_docs/navigation_rail_preview.dart';
import '../navigation_rail_docs/navigation_rail_properties.dart';
import '../navigation_rail_docs/navigation_rail_code.dart';
import '../floating_action_button_docs/bloc/floating_action_button_bloc.dart';
import '../floating_action_button_docs/floating_action_button_preview.dart';
import '../floating_action_button_docs/floating_action_button_properties.dart';
import '../floating_action_button_docs/floating_action_button_code.dart';
import '../segmented_button_docs/bloc/segmented_button_bloc.dart';
import '../segmented_button_docs/segmented_button_preview.dart';
import '../segmented_button_docs/segmented_button_properties.dart';
import '../segmented_button_docs/segmented_button_code.dart';
import '../chip_docs/bloc/chip_bloc.dart';
import '../chip_docs/chip_preview.dart';
import '../chip_docs/chip_properties.dart';
import '../chip_docs/chip_code.dart';
import '../badge_docs/bloc/badge_bloc.dart';
import '../badge_docs/badge_preview.dart';
import '../badge_docs/badge_properties.dart';
import '../badge_docs/badge_code.dart';
import '../drawer_docs/bloc/drawer_bloc.dart';
import '../drawer_docs/drawer_preview.dart';
import '../drawer_docs/drawer_properties.dart';
import '../drawer_docs/drawer_code.dart';
import '../list_tile_docs/bloc/list_tile_bloc.dart';
import '../list_tile_docs/list_tile_preview.dart';
import '../list_tile_docs/list_tile_properties.dart';
import '../list_tile_docs/list_tile_code.dart';
import '../circle_avatar_docs/bloc/circle_avatar_bloc.dart';
import '../circle_avatar_docs/circle_avatar_preview.dart';
import '../circle_avatar_docs/circle_avatar_properties.dart';
import '../circle_avatar_docs/circle_avatar_code.dart';
import '../tooltip_docs/bloc/tooltip_bloc.dart';
import '../tooltip_docs/tooltip_preview.dart';
import '../tooltip_docs/tooltip_properties.dart';
import '../tooltip_docs/tooltip_code.dart';
import '../column_docs/bloc/column_bloc.dart';
import '../column_docs/column_preview.dart';
import '../column_docs/column_properties.dart';
import '../column_docs/column_code.dart';
import '../stack_docs/bloc/stack_bloc.dart';
import '../stack_docs/stack_preview.dart';
import '../stack_docs/stack_properties.dart';
import '../stack_docs/stack_code.dart';
import '../circular_progress_indicator_docs/bloc/circular_progress_indicator_bloc.dart';
import '../circular_progress_indicator_docs/circular_progress_indicator_preview.dart';
import '../circular_progress_indicator_docs/circular_progress_indicator_properties.dart';
import '../circular_progress_indicator_docs/circular_progress_indicator_code.dart';
import '../tab_bar_docs/bloc/tab_bar_bloc.dart';
import '../tab_bar_docs/tab_bar_preview.dart';
import '../tab_bar_docs/tab_bar_properties.dart';
import '../tab_bar_docs/tab_bar_code.dart';
import '../dropdown_button_docs/bloc/dropdown_button_bloc.dart';
import '../dropdown_button_docs/dropdown_button_preview.dart';
import '../dropdown_button_docs/dropdown_button_properties.dart';
import '../dropdown_button_docs/dropdown_button_code.dart';
import '../radio_docs/bloc/radio_bloc.dart';
import '../radio_docs/radio_preview.dart';
import '../radio_docs/radio_properties.dart';
import '../radio_docs/radio_code.dart';
import '../data_table_docs/bloc/data_table_bloc.dart';
import '../data_table_docs/data_table_preview.dart';
import '../data_table_docs/data_table_properties.dart';
import '../data_table_docs/data_table_code.dart';
import '../date_picker_docs/bloc/date_picker_bloc.dart';
import '../date_picker_docs/date_picker_preview.dart';
import '../date_picker_docs/date_picker_properties.dart';
import '../date_picker_docs/date_picker_code.dart';

// New Imports (Batch 1, 2, 3)
import '../app_bar_docs/bloc/app_bar_bloc.dart';
import '../app_bar_docs/app_bar_preview.dart';
import '../app_bar_docs/app_bar_properties.dart';
import '../app_bar_docs/app_bar_code.dart';
import '../linear_progress_indicator_docs/bloc/linear_progress_indicator_bloc.dart';
import '../linear_progress_indicator_docs/linear_progress_indicator_preview.dart';
import '../linear_progress_indicator_docs/linear_progress_indicator_properties.dart';
import '../linear_progress_indicator_docs/linear_progress_indicator_code.dart';
import '../expansion_tile_docs/bloc/expansion_tile_bloc.dart';
import '../expansion_tile_docs/expansion_tile_preview.dart';
import '../expansion_tile_docs/expansion_tile_properties.dart';
import '../expansion_tile_docs/expansion_tile_code.dart';
import '../bottom_sheet_docs/bloc/bottom_sheet_bloc.dart';
import '../bottom_sheet_docs/bottom_sheet_preview.dart';
import '../bottom_sheet_docs/bottom_sheet_properties.dart';
import '../bottom_sheet_docs/bottom_sheet_code.dart';
import '../grid_view_docs/bloc/grid_view_bloc.dart';
import '../grid_view_docs/grid_view_preview.dart';
import '../grid_view_docs/grid_view_properties.dart';
import '../grid_view_docs/grid_view_code.dart';
import '../search_bar_docs/bloc/search_bar_bloc.dart';
import '../search_bar_docs/search_bar_preview.dart';
import '../search_bar_docs/search_bar_properties.dart';
import '../search_bar_docs/search_bar_code.dart';
import '../popup_menu_button_docs/bloc/popup_menu_button_bloc.dart';
import '../popup_menu_button_docs/popup_menu_button_preview.dart';
import '../popup_menu_button_docs/popup_menu_button_properties.dart';
import '../popup_menu_button_docs/popup_menu_button_code.dart';
import '../stepper_docs/bloc/stepper_bloc.dart';
import '../stepper_docs/stepper_preview.dart';
import '../stepper_docs/stepper_properties.dart';
import '../stepper_docs/stepper_code.dart';
import '../time_picker_docs/bloc/time_picker_bloc.dart';
import '../time_picker_docs/time_picker_preview.dart';
import '../time_picker_docs/time_picker_properties.dart';
import '../time_picker_docs/time_picker_code.dart';
import '../wrap_docs/bloc/wrap_bloc.dart';
import '../wrap_docs/wrap_preview.dart';
import '../wrap_docs/wrap_properties.dart';
import '../wrap_docs/wrap_code.dart';

// New Imports (Batch 1: SizedBox, Expanded, ListView, IconButton, RangeSlider)
import '../sized_box_docs/bloc/sized_box_bloc.dart';
import '../sized_box_docs/sized_box_preview.dart';
import '../sized_box_docs/sized_box_properties.dart';
import '../sized_box_docs/sized_box_code.dart';
import '../expanded_docs/bloc/expanded_bloc.dart';
import '../expanded_docs/expanded_preview.dart';
import '../expanded_docs/expanded_properties.dart';
import '../expanded_docs/expanded_code.dart';
import '../list_view_docs/bloc/list_view_bloc.dart';
import '../list_view_docs/list_view_preview.dart';
import '../list_view_docs/list_view_properties.dart';
import '../list_view_docs/list_view_code.dart';
import '../icon_button_docs/bloc/icon_button_bloc.dart';
import '../icon_button_docs/icon_button_preview.dart';
import '../icon_button_docs/icon_button_properties.dart';
import '../icon_button_docs/icon_button_code.dart';
import '../range_slider_docs/bloc/range_slider_bloc.dart';
import '../range_slider_docs/range_slider_preview.dart';
import '../range_slider_docs/range_slider_properties.dart';
import '../range_slider_docs/range_slider_code.dart';

// New Imports (Batch 2: CheckboxListTile, Divider, SelectableText, Table, AnimatedContainer)
import '../checkbox_list_tile_docs/bloc/checkbox_list_tile_bloc.dart';
import '../checkbox_list_tile_docs/checkbox_list_tile_preview.dart';
import '../checkbox_list_tile_docs/checkbox_list_tile_properties.dart';
import '../checkbox_list_tile_docs/checkbox_list_tile_code.dart';
import '../divider_docs/bloc/divider_bloc.dart';
import '../divider_docs/divider_preview.dart';
import '../divider_docs/divider_properties.dart';
import '../divider_docs/divider_code.dart';
import '../selectable_text_docs/bloc/selectable_text_bloc.dart';
import '../selectable_text_docs/selectable_text_preview.dart';
import '../selectable_text_docs/selectable_text_properties.dart';
import '../selectable_text_docs/selectable_text_code.dart';
import '../table_docs/bloc/table_bloc.dart';
import '../table_docs/table_preview.dart';
import '../table_docs/table_properties.dart';
import '../table_docs/table_code.dart';
import '../animated_container_docs/bloc/animated_container_bloc.dart';
import '../animated_container_docs/animated_container_preview.dart';
import '../animated_container_docs/animated_container_properties.dart';
import '../animated_container_docs/animated_container_code.dart';

// New Imports (Batch 3: Clip, BoxDecoration, BottomAppBar, NavigationDrawer, SimpleDialog)
import '../clip_docs/bloc/clip_bloc.dart';
import '../clip_docs/clip_preview.dart';
import '../clip_docs/clip_properties.dart';
import '../clip_docs/clip_code.dart';
import '../box_decoration_docs/bloc/box_decoration_bloc.dart';
import '../box_decoration_docs/box_decoration_preview.dart';
import '../box_decoration_docs/box_decoration_properties.dart';
import '../box_decoration_docs/box_decoration_code.dart';
import '../bottom_app_bar_docs/bloc/bottom_app_bar_bloc.dart';
import '../bottom_app_bar_docs/bottom_app_bar_preview.dart';
import '../bottom_app_bar_docs/bottom_app_bar_properties.dart';
import '../bottom_app_bar_docs/bottom_app_bar_code.dart';
import '../navigation_drawer_docs/bloc/navigation_drawer_bloc.dart';
import '../navigation_drawer_docs/navigation_drawer_preview.dart';
import '../navigation_drawer_docs/navigation_drawer_properties.dart';
import '../navigation_drawer_docs/navigation_drawer_code.dart';
import '../simple_dialog_docs/bloc/simple_dialog_bloc.dart';
import '../simple_dialog_docs/simple_dialog_preview.dart';
import '../simple_dialog_docs/simple_dialog_properties.dart';
import '../simple_dialog_docs/simple_dialog_code.dart';

// New Imports (Batch 4: RefreshIndicator, Draggable, AnimatedList, FutureBuilder, Form)
import '../refresh_indicator_docs/bloc/refresh_indicator_bloc.dart';
import '../refresh_indicator_docs/refresh_indicator_preview.dart';
import '../refresh_indicator_docs/refresh_indicator_properties.dart';
import '../refresh_indicator_docs/refresh_indicator_code.dart';
import '../draggable_docs/bloc/draggable_bloc.dart';
import '../draggable_docs/draggable_preview.dart';
import '../draggable_docs/draggable_properties.dart';
import '../draggable_docs/draggable_code.dart';
import '../animated_list_docs/bloc/animated_list_bloc.dart';
import '../animated_list_docs/animated_list_preview.dart';
import '../animated_list_docs/animated_list_properties.dart';
import '../animated_list_docs/animated_list_code.dart';
import '../future_builder_docs/bloc/future_builder_bloc.dart';
import '../future_builder_docs/future_builder_preview.dart';
import '../future_builder_docs/future_builder_properties.dart';
import '../future_builder_docs/future_builder_code.dart';
import '../form_docs/bloc/form_bloc.dart';
import '../form_docs/form_preview.dart';
import '../form_docs/form_properties.dart';
import '../form_docs/form_code.dart';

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
    buildProvider: _provider<FloatingActionButtonConfigBloc>((b) => b as FloatingActionButtonConfigBloc),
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
    buildProvider: _provider<SegmentedButtonConfigBloc>((b) => b as SegmentedButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'SnackBar',
    description: 'A temporary message that snackbars at the bottom of the screen.',
    category: WidgetCategory.feedback,
    routeName: 'snack-bar',
    icon: Icons.info_outline,
    createBloc: () => SnackBarConfigBloc(),
    buildPreview: () => const SnackBarPreview(),
    buildProperties: () => const SnackBarProperties(),
    generateCode: (bloc) => SnackBarCodeGenerator.generate(
      (bloc as SnackBarConfigBloc).state,
    ),
    documentation: 'assets/docs/snack_bar.md',
    buildProvider: _provider<SnackBarConfigBloc>((b) => b as SnackBarConfigBloc),
  ),
  WidgetEntry(
    name: 'AlertDialog',
    description: 'A dialog that alerts the user with an urgent message and actions.',
    category: WidgetCategory.feedback,
    routeName: 'alert-dialog',
    icon: Icons.warning_amber_outlined,
    createBloc: () => AlertDialogConfigBloc(),
    buildPreview: () => const AlertDialogPreview(),
    buildProperties: () => const AlertDialogProperties(),
    generateCode: (bloc) => AlertDialogCodeGenerator.generate(
      (bloc as AlertDialogConfigBloc).state,
    ),
    documentation: 'assets/docs/alert_dialog.md',
    buildProvider: _provider<AlertDialogConfigBloc>((b) => b as AlertDialogConfigBloc),
  ),
  WidgetEntry(
    name: 'Drawer',
    description: 'A Material Design panel that slides in horizontally from the edge of a Scaffold to show navigation links.',
    category: WidgetCategory.navigation,
    routeName: 'drawer',
    icon: Icons.menu,
    createBloc: () => DrawerConfigBloc(),
    buildPreview: () => const DrawerPreview(),
    buildProperties: () => const DrawerProperties(),
    generateCode: (bloc) => DrawerCodeGenerator.generate(
      (bloc as DrawerConfigBloc).state,
    ),
    documentation: 'assets/docs/drawer.md',
    buildProvider: _provider<DrawerConfigBloc>((b) => b as DrawerConfigBloc),
  ),
  WidgetEntry(
    name: 'ListTile',
    description: 'A single fixed-height row that typically contains some text as well as a leading or trailing icon.',
    category: WidgetCategory.display,
    routeName: 'list-tile',
    icon: Icons.list,
    createBloc: () => ListTileConfigBloc(),
    buildPreview: () => const ListTilePreview(),
    buildProperties: () => const ListTileProperties(),
    generateCode: (bloc) => ListTileCodeGenerator.generate(
      (bloc as ListTileConfigBloc).state,
    ),
    documentation: 'assets/docs/list_tile.md',
    buildProvider: _provider<ListTileConfigBloc>((b) => b as ListTileConfigBloc),
  ),
  WidgetEntry(
    name: 'NavigationBar',
    description: 'A Material Design 3 bottom navigation bar for switching between primary destinations.',
    category: WidgetCategory.navigation,
    routeName: 'navigation-bar',
    icon: Icons.space_bar,
    createBloc: () => NavigationBarConfigBloc(),
    buildPreview: () => const NavigationBarPreview(),
    buildProperties: () => const NavigationBarProperties(),
    generateCode: (bloc) => NavigationBarCodeGenerator.generate(
      (bloc as NavigationBarConfigBloc).state,
    ),
    documentation: 'assets/docs/navigation_bar.md',
    buildProvider: _provider<NavigationBarConfigBloc>((b) => b as NavigationBarConfigBloc),
  ),
  WidgetEntry(
    name: 'NavigationRail',
    description: 'A Material Design widget displayed on the side of an app for navigation.',
    category: WidgetCategory.navigation,
    routeName: 'navigation-rail',
    icon: Icons.menu_open,
    createBloc: () => NavigationRailConfigBloc(),
    buildPreview: () => const NavigationRailPreview(),
    buildProperties: () => const NavigationRailProperties(),
    generateCode: (bloc) => NavigationRailCodeGenerator.generate(
      (bloc as NavigationRailConfigBloc).state,
    ),
    documentation: 'assets/docs/navigation_rail.md',
    buildProvider: _provider<NavigationRailConfigBloc>((b) => b as NavigationRailConfigBloc),
  ),
  WidgetEntry(
    name: 'Chip',
    description: 'A compact Material Design element that represents an attribute, text, entity, or action.',
    category: WidgetCategory.display,
    routeName: 'chip',
    icon: Icons.label,
    createBloc: () => ChipConfigBloc(),
    buildPreview: () => const ChipPreview(),
    buildProperties: () => const ChipProperties(),
    generateCode: (bloc) => ChipCodeGenerator.generate(
      (bloc as ChipConfigBloc).state,
    ),
    documentation: 'assets/docs/chip.md',
    buildProvider: _provider<ChipConfigBloc>((b) => b as ChipConfigBloc),
  ),
  WidgetEntry(
    name: 'Badge',
    description: 'A Material Design badge widget used to decorate a child widget with a status indicator, count, or text.',
    category: WidgetCategory.display,
    routeName: 'badge',
    icon: Icons.badge,
    createBloc: () => BadgeConfigBloc(),
    buildPreview: () => const BadgePreview(),
    buildProperties: () => const BadgeProperties(),
    generateCode: (bloc) => BadgeCodeGenerator.generate(
      (bloc as BadgeConfigBloc).state,
    ),
    documentation: 'assets/docs/badge.md',
    buildProvider: _provider<BadgeConfigBloc>((b) => b as BadgeConfigBloc),
  ),
  WidgetEntry(
    name: 'CircleAvatar',
    description: 'A circular image or fallback text/icon container, typically used for user profile avatars.',
    category: WidgetCategory.display,
    routeName: 'circle-avatar',
    icon: Icons.account_circle,
    createBloc: () => CircleAvatarConfigBloc(),
    buildPreview: () => const CircleAvatarPreview(),
    buildProperties: () => const CircleAvatarProperties(),
    generateCode: (bloc) => CircleAvatarCodeGenerator.generate(
      (bloc as CircleAvatarConfigBloc).state,
    ),
    documentation: 'assets/docs/circle_avatar.md',
    buildProvider: _provider<CircleAvatarConfigBloc>((b) => b as CircleAvatarConfigBloc),
  ),
  WidgetEntry(
    name: 'Tooltip',
    description: 'A Material Design tooltip widget that displays informational text on hover, long-press, or tap.',
    category: WidgetCategory.feedback,
    routeName: 'tooltip',
    icon: Icons.info,
    createBloc: () => TooltipConfigBloc(),
    buildPreview: () => const TooltipPreview(),
    buildProperties: () => const TooltipProperties(),
    generateCode: (bloc) => TooltipCodeGenerator.generate(
      (bloc as TooltipConfigBloc).state,
    ),
    documentation: 'assets/docs/tooltip.md',
    buildProvider: _provider<TooltipConfigBloc>((b) => b as TooltipConfigBloc),
  ),
  WidgetEntry(
    name: 'Column',
    description: 'A layout widget that displays its children in a vertical array.',
    category: WidgetCategory.layout,
    routeName: 'column',
    icon: Icons.view_column,
    createBloc: () => ColumnConfigBloc(),
    buildPreview: () => const ColumnPreview(),
    buildProperties: () => const ColumnProperties(),
    generateCode: (bloc) => ColumnCodeGenerator.generate(
      (bloc as ColumnConfigBloc).state,
    ),
    documentation: 'assets/docs/column.md',
    buildProvider: _provider<ColumnConfigBloc>((b) => b as ColumnConfigBloc),
  ),
  WidgetEntry(
    name: 'Stack',
    description: 'A layout widget that positions children relative to the edges of its box, overlaying them.',
    category: WidgetCategory.layout,
    routeName: 'stack',
    icon: Icons.layers,
    createBloc: () => StackConfigBloc(),
    buildPreview: () => const StackPreview(),
    buildProperties: () => const StackProperties(),
    generateCode: (bloc) => StackCodeGenerator.generate(
      (bloc as StackConfigBloc).state,
    ),
    documentation: 'assets/docs/stack.md',
    buildProvider: _provider<StackConfigBloc>((b) => b as StackConfigBloc),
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
    buildProvider: _provider<DropdownButtonConfigBloc>((b) => b as DropdownButtonConfigBloc),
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
    buildProvider: _provider<RadioConfigBloc>((b) => b as RadioConfigBloc),
  ),
  WidgetEntry(
    name: 'CircularProgressIndicator',
    description: 'A Material Design circular progress indicator, which spins to indicate that the application is busy.',
    category: WidgetCategory.feedback,
    routeName: 'circular-progress-indicator',
    icon: Icons.refresh,
    createBloc: () => CircularProgressIndicatorConfigBloc(),
    buildPreview: () => const CircularProgressIndicatorPreview(),
    buildProperties: () => const CircularProgressIndicatorProperties(),
    generateCode: (bloc) => CircularProgressIndicatorCodeGenerator.generate(
      (bloc as CircularProgressIndicatorConfigBloc).state,
    ),
    documentation: 'assets/docs/circular_progress_indicator.md',
    buildProvider: _provider<CircularProgressIndicatorConfigBloc>((b) => b as CircularProgressIndicatorConfigBloc),
  ),
  WidgetEntry(
    name: 'TabBar',
    description: 'A Material Design tab bar that displays a horizontal row of tabs.',
    category: WidgetCategory.navigation,
    routeName: 'tab-bar',
    icon: Icons.tab,
    createBloc: () => TabBarConfigBloc(),
    buildPreview: () => const TabBarPreview(),
    buildProperties: () => const TabBarProperties(),
    generateCode: (bloc) => TabBarCodeGenerator.generate(
      (bloc as TabBarConfigBloc).state,
    ),
    documentation: 'assets/docs/tab_bar.md',
    buildProvider: _provider<TabBarConfigBloc>((b) => b as TabBarConfigBloc),
  ),
  WidgetEntry(
    name: 'DataTable',
    description: 'A Material Design data table that displays sets of data across rows and columns.',
    category: WidgetCategory.display,
    routeName: 'data-table',
    icon: Icons.table_chart,
    createBloc: () => DataTableConfigBloc(),
    buildPreview: () => const DataTablePreview(),
    buildProperties: () => const DataTableProperties(),
    generateCode: (bloc) => DataTableCodeGenerator.generate(
      (bloc as DataTableConfigBloc).state,
    ),
    documentation: 'assets/docs/data_table.md',
    buildProvider: _provider<DataTableConfigBloc>((b) => b as DataTableConfigBloc),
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
    buildProvider: _provider<DatePickerConfigBloc>((b) => b as DatePickerConfigBloc),
  ),

  // New Entries
  WidgetEntry(
    name: 'AppBar',
    description: 'A Material Design app bar that consists of a toolbar and potentially other widgets.',
    category: WidgetCategory.navigation,
    routeName: 'app-bar',
    icon: Icons.menu_open,
    createBloc: () => AppBarConfigBloc(),
    buildPreview: () => const AppBarPreview(),
    buildProperties: () => const AppBarProperties(),
    generateCode: (bloc) => AppBarCodeGenerator.generate(
      (bloc as AppBarConfigBloc).state,
    ),
    documentation: 'assets/docs/app_bar.md',
    buildProvider: _provider<AppBarConfigBloc>((b) => b as AppBarConfigBloc),
  ),
  WidgetEntry(
    name: 'LinearProgressIndicator',
    description: 'A Material Design linear progress indicator, also known as a progress bar.',
    category: WidgetCategory.feedback,
    routeName: 'linear-progress-indicator',
    icon: Icons.horizontal_rule,
    createBloc: () => LinearProgressIndicatorConfigBloc(),
    buildPreview: () => const LinearProgressIndicatorPreview(),
    buildProperties: () => const LinearProgressIndicatorProperties(),
    generateCode: (bloc) => LinearProgressIndicatorCodeGenerator.generate(
      (bloc as LinearProgressIndicatorConfigBloc).state,
    ),
    documentation: 'assets/docs/linear_progress_indicator.md',
    buildProvider: _provider<LinearProgressIndicatorConfigBloc>((b) => b as LinearProgressIndicatorConfigBloc),
  ),
  WidgetEntry(
    name: 'ExpansionTile',
    description: 'A single-line ListTile with an expansion arrow icon that expands or collapses the tile to reveal or hide the children.',
    category: WidgetCategory.display,
    routeName: 'expansion-tile',
    icon: Icons.expand_more,
    createBloc: () => ExpansionTileConfigBloc(),
    buildPreview: () => const ExpansionTilePreview(),
    buildProperties: () => const ExpansionTileProperties(),
    generateCode: (bloc) => ExpansionTileCodeGenerator.generate(
      (bloc as ExpansionTileConfigBloc).state,
    ),
    documentation: 'assets/docs/expansion_tile.md',
    buildProvider: _provider<ExpansionTileConfigBloc>((b) => b as ExpansionTileConfigBloc),
  ),
  WidgetEntry(
    name: 'BottomSheet',
    description: 'A Material Design bottom sheet that slides up from the bottom of the screen.',
    category: WidgetCategory.feedback,
    routeName: 'bottom-sheet',
    icon: Icons.call_to_action,
    createBloc: () => BottomSheetConfigBloc(),
    buildPreview: () => const BottomSheetPreview(),
    buildProperties: () => const BottomSheetProperties(),
    generateCode: (bloc) => BottomSheetCodeGenerator.generate(
      (bloc as BottomSheetConfigBloc).state,
    ),
    documentation: 'assets/docs/bottom_sheet.md',
    buildProvider: _provider<BottomSheetConfigBloc>((b) => b as BottomSheetConfigBloc),
  ),
  WidgetEntry(
    name: 'GridView',
    description: 'A scrollable grid of widgets that displays items in a two-dimensional arrangement.',
    category: WidgetCategory.layout,
    routeName: 'grid-view',
    icon: Icons.grid_on,
    createBloc: () => GridViewConfigBloc(),
    buildPreview: () => const GridViewPreview(),
    buildProperties: () => const GridViewProperties(),
    generateCode: (bloc) => GridViewCodeGenerator.generate(
      (bloc as GridViewConfigBloc).state,
    ),
    documentation: 'assets/docs/grid_view.md',
    buildProvider: _provider<GridViewConfigBloc>((b) => b as GridViewConfigBloc),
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
    buildProvider: _provider<SearchBarConfigBloc>((b) => b as SearchBarConfigBloc),
  ),
  WidgetEntry(
    name: 'PopupMenuButton',
    description: 'Displays a menu when pressed and calls select when the menu is dismissed because an item was selected.',
    category: WidgetCategory.navigation,
    routeName: 'popup-menu-button',
    icon: Icons.more_vert,
    createBloc: () => PopupMenuButtonConfigBloc(),
    buildPreview: () => const PopupMenuButtonPreview(),
    buildProperties: () => const PopupMenuButtonProperties(),
    generateCode: (bloc) => PopupMenuButtonCodeGenerator.generate(
      (bloc as PopupMenuButtonConfigBloc).state,
    ),
    documentation: 'assets/docs/popup_menu_button.md',
    buildProvider: _provider<PopupMenuButtonConfigBloc>((b) => b as PopupMenuButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'Stepper',
    description: 'A Material Design stepper widget that displays progress through a sequence of steps.',
    category: WidgetCategory.feedback,
    routeName: 'stepper',
    icon: Icons.format_list_numbered,
    createBloc: () => StepperConfigBloc(),
    buildPreview: () => const StepperPreview(),
    buildProperties: () => const StepperProperties(),
    generateCode: (bloc) => StepperCodeGenerator.generate(
      (bloc as StepperConfigBloc).state,
    ),
    documentation: 'assets/docs/stepper.md',
    buildProvider: _provider<StepperConfigBloc>((b) => b as StepperConfigBloc),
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
    buildProvider: _provider<TimePickerConfigBloc>((b) => b as TimePickerConfigBloc),
  ),
  WidgetEntry(
    name: 'Wrap',
    description: 'A widget that displays its children in multiple runs (flows) horizontally or vertically.',
    category: WidgetCategory.layout,
    routeName: 'wrap',
    icon: Icons.wrap_text,
    createBloc: () => WrapConfigBloc(),
    buildPreview: () => const WrapPreview(),
    buildProperties: () => const WrapProperties(),
    generateCode: (bloc) => WrapCodeGenerator.generate(
      (bloc as WrapConfigBloc).state,
    ),
    documentation: 'assets/docs/wrap.md',
    buildProvider: _provider<WrapConfigBloc>((b) => b as WrapConfigBloc),
  ),
  WidgetEntry(
    name: 'SizedBox',
    description: 'A box with a specified size.',
    category: WidgetCategory.layout,
    routeName: 'sized-box',
    icon: Icons.check_box_outline_blank_sharp,
    createBloc: () => SizedBoxConfigBloc(),
    buildPreview: () => const SizedBoxPreview(),
    buildProperties: () => const SizedBoxProperties(),
    generateCode: (bloc) => SizedBoxCodeGenerator.generate(
      (bloc as SizedBoxConfigBloc).state,
    ),
    documentation: 'assets/docs/sized_box.md',
    buildProvider: _provider<SizedBoxConfigBloc>((b) => b as SizedBoxConfigBloc),
  ),
  WidgetEntry(
    name: 'Expanded',
    description: 'A widget that expands a child of a Row, Column, or Flex.',
    category: WidgetCategory.layout,
    routeName: 'expanded',
    icon: Icons.expand,
    createBloc: () => ExpandedConfigBloc(),
    buildPreview: () => const ExpandedPreview(),
    buildProperties: () => const ExpandedProperties(),
    generateCode: (bloc) => ExpandedCodeGenerator.generate(
      (bloc as ExpandedConfigBloc).state,
    ),
    documentation: 'assets/docs/expanded.md',
    buildProvider: _provider<ExpandedConfigBloc>((b) => b as ExpandedConfigBloc),
  ),
  WidgetEntry(
    name: 'ListView',
    description: 'A scrollable, linear list of widgets.',
    category: WidgetCategory.layout,
    routeName: 'list-view',
    icon: Icons.view_list,
    createBloc: () => ListViewConfigBloc(),
    buildPreview: () => const ListViewPreview(),
    buildProperties: () => const ListViewProperties(),
    generateCode: (bloc) => ListViewCodeGenerator.generate(
      (bloc as ListViewConfigBloc).state,
    ),
    documentation: 'assets/docs/list_view.md',
    buildProvider: _provider<ListViewConfigBloc>((b) => b as ListViewConfigBloc),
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
    buildProvider: _provider<IconButtonConfigBloc>((b) => b as IconButtonConfigBloc),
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
    buildProvider: _provider<RangeSliderConfigBloc>((b) => b as RangeSliderConfigBloc),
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
    buildProvider: _provider<CheckboxListTileConfigBloc>((b) => b as CheckboxListTileConfigBloc),
  ),
  WidgetEntry(
    name: 'Divider',
    description: 'A thin horizontal line with padding on either side.',
    category: WidgetCategory.display,
    routeName: 'divider',
    icon: Icons.horizontal_rule_rounded,
    createBloc: () => DividerConfigBloc(),
    buildPreview: () => const DividerPreview(),
    buildProperties: () => const DividerProperties(),
    generateCode: (bloc) => DividerCodeGenerator.generate(
      (bloc as DividerConfigBloc).state,
    ),
    documentation: 'assets/docs/divider.md',
    buildProvider: _provider<DividerConfigBloc>((b) => b as DividerConfigBloc),
  ),
  WidgetEntry(
    name: 'SelectableText',
    description: 'A run of text that supports selection and copy-paste.',
    category: WidgetCategory.display,
    routeName: 'selectable-text',
    icon: Icons.text_fields_sharp,
    createBloc: () => SelectableTextConfigBloc(),
    buildPreview: () => const SelectableTextPreview(),
    buildProperties: () => const SelectableTextProperties(),
    generateCode: (bloc) => SelectableTextCodeGenerator.generate(
      (bloc as SelectableTextConfigBloc).state,
    ),
    documentation: 'assets/docs/selectable_text.md',
    buildProvider: _provider<SelectableTextConfigBloc>((b) => b as SelectableTextConfigBloc),
  ),
  WidgetEntry(
    name: 'Table',
    description: 'A widget that uses the table layout algorithm.',
    category: WidgetCategory.display,
    routeName: 'table',
    icon: Icons.grid_on_outlined,
    createBloc: () => TableConfigBloc(),
    buildPreview: () => const TablePreview(),
    buildProperties: () => const TableProperties(),
    generateCode: (bloc) => TableCodeGenerator.generate(
      (bloc as TableConfigBloc).state,
    ),
    documentation: 'assets/docs/table.md',
    buildProvider: _provider<TableConfigBloc>((b) => b as TableConfigBloc),
  ),
  WidgetEntry(
    name: 'AnimatedContainer',
    description: 'An animated version of Container.',
    category: WidgetCategory.display,
    routeName: 'animated-container',
    icon: Icons.gif_box,
    createBloc: () => AnimatedContainerConfigBloc(),
    buildPreview: () => const AnimatedContainerPreview(),
    buildProperties: () => const AnimatedContainerProperties(),
    generateCode: (bloc) => AnimatedContainerCodeGenerator.generate(
      (bloc as AnimatedContainerConfigBloc).state,
    ),
    documentation: 'assets/docs/animated_container.md',
    buildProvider: _provider<AnimatedContainerConfigBloc>((b) => b as AnimatedContainerConfigBloc),
  ),
  WidgetEntry(
    name: 'Clip',
    description: 'A wrapper entry demonstrating ClipRRect and ClipOval widgets.',
    category: WidgetCategory.display,
    routeName: 'clip',
    icon: Icons.rounded_corner,
    createBloc: () => ClipConfigBloc(),
    buildPreview: () => const ClipPreview(),
    buildProperties: () => const ClipProperties(),
    generateCode: (bloc) => ClipCodeGenerator.generate(
      (bloc as ClipConfigBloc).state,
    ),
    documentation: 'assets/docs/clip.md',
    buildProvider: _provider<ClipConfigBloc>((b) => b as ClipConfigBloc),
  ),
  WidgetEntry(
    name: 'BoxDecoration',
    description: 'An immutable description of how to paint a box.',
    category: WidgetCategory.display,
    routeName: 'box-decoration',
    icon: Icons.palette_outlined,
    createBloc: () => BoxDecorationConfigBloc(),
    buildPreview: () => const BoxDecorationPreview(),
    buildProperties: () => const BoxDecorationProperties(),
    generateCode: (bloc) => BoxDecorationCodeGenerator.generate(
      (bloc as BoxDecorationConfigBloc).state,
    ),
    documentation: 'assets/docs/box_decoration.md',
    buildProvider: _provider<BoxDecorationConfigBloc>((b) => b as BoxDecorationConfigBloc),
  ),
  WidgetEntry(
    name: 'BottomAppBar',
    description: 'A container that is typically positioned at the bottom of a Scaffold.',
    category: WidgetCategory.navigation,
    routeName: 'bottom-app-bar',
    icon: Icons.border_bottom,
    createBloc: () => BottomAppBarConfigBloc(),
    buildPreview: () => const BottomAppBarPreview(),
    buildProperties: () => const BottomAppBarProperties(),
    generateCode: (bloc) => BottomAppBarCodeGenerator.generate(
      (bloc as BottomAppBarConfigBloc).state,
    ),
    documentation: 'assets/docs/bottom_app_bar.md',
    buildProvider: _provider<BottomAppBarConfigBloc>((b) => b as BottomAppBarConfigBloc),
  ),
  WidgetEntry(
    name: 'NavigationDrawer',
    description: 'A Material Design navigation drawer widget.',
    category: WidgetCategory.navigation,
    routeName: 'navigation-drawer',
    icon: Icons.view_sidebar_rounded,
    createBloc: () => NavigationDrawerConfigBloc(),
    buildPreview: () => const NavigationDrawerPreview(),
    buildProperties: () => const NavigationDrawerProperties(),
    generateCode: (bloc) => NavigationDrawerCodeGenerator.generate(
      (bloc as NavigationDrawerConfigBloc).state,
    ),
    documentation: 'assets/docs/navigation_drawer.md',
    buildProvider: _provider<NavigationDrawerConfigBloc>((b) => b as NavigationDrawerConfigBloc),
  ),
  WidgetEntry(
    name: 'SimpleDialog',
    description: 'A simple Material Design dialog.',
    category: WidgetCategory.feedback,
    routeName: 'simple-dialog',
    icon: Icons.picture_in_picture_alt,
    createBloc: () => SimpleDialogConfigBloc(),
    buildPreview: () => const SimpleDialogPreview(),
    buildProperties: () => const SimpleDialogProperties(),
    generateCode: (bloc) => SimpleDialogCodeGenerator.generate(
      (bloc as SimpleDialogConfigBloc).state,
    ),
    documentation: 'assets/docs/simple_dialog.md',
    buildProvider: _provider<SimpleDialogConfigBloc>((b) => b as SimpleDialogConfigBloc),
  ),
  WidgetEntry(
    name: 'RefreshIndicator',
    description: 'A Material Design widget that supports "pull-to-refresh" interactions.',
    category: WidgetCategory.feedback,
    routeName: 'refresh-indicator',
    icon: Icons.refresh_sharp,
    createBloc: () => RefreshIndicatorConfigBloc(),
    buildPreview: () => const RefreshIndicatorPreview(),
    buildProperties: () => const RefreshIndicatorProperties(),
    generateCode: (bloc) => RefreshIndicatorCodeGenerator.generate(
      (bloc as RefreshIndicatorConfigBloc).state,
    ),
    documentation: 'assets/docs/refresh_indicator.md',
    buildProvider: _provider<RefreshIndicatorConfigBloc>((b) => b as RefreshIndicatorConfigBloc),
  ),
  WidgetEntry(
    name: 'Draggable',
    description: 'A widget that can be dragged from its original position.',
    category: WidgetCategory.feedback,
    routeName: 'draggable',
    icon: Icons.back_hand_sharp,
    createBloc: () => DraggableConfigBloc(),
    buildPreview: () => const DraggablePreview(),
    buildProperties: () => const DraggableProperties(),
    generateCode: (bloc) => DraggableCodeGenerator.generate(
      (bloc as DraggableConfigBloc).state,
    ),
    documentation: 'assets/docs/draggable.md',
    buildProvider: _provider<DraggableConfigBloc>((b) => b as DraggableConfigBloc),
  ),
  WidgetEntry(
    name: 'AnimatedList',
    description: 'A scrollable container widget that animates insertion and removal of items.',
    category: WidgetCategory.layout,
    routeName: 'animated-list',
    icon: Icons.dynamic_feed_sharp,
    createBloc: () => AnimatedListConfigBloc(),
    buildPreview: () => const AnimatedListPreview(),
    buildProperties: () => const AnimatedListProperties(),
    generateCode: (bloc) => AnimatedListCodeGenerator.generate(
      (bloc as AnimatedListConfigBloc).state,
    ),
    documentation: 'assets/docs/animated_list.md',
    buildProvider: _provider<AnimatedListConfigBloc>((b) => b as AnimatedListConfigBloc),
  ),
  WidgetEntry(
    name: 'FutureBuilder',
    description: 'A widget that builds itself based on the latest snapshot of interaction with a Future.',
    category: WidgetCategory.feedback,
    routeName: 'future-builder',
    icon: Icons.hourglass_empty_sharp,
    createBloc: () => FutureBuilderConfigBloc(),
    buildPreview: () => const FutureBuilderPreview(),
    buildProperties: () => const FutureBuilderProperties(),
    generateCode: (bloc) => FutureBuilderCodeGenerator.generate(
      (bloc as FutureBuilderConfigBloc).state,
    ),
    documentation: 'assets/docs/future_builder.md',
    buildProvider: _provider<FutureBuilderConfigBloc>((b) => b as FutureBuilderConfigBloc),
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
    buildProvider: _provider<FormConfigBloc>((b) => b as FormConfigBloc),
  ),
];
