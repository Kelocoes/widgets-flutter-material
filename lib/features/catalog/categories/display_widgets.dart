import 'package:flutter/material.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../catalog_helper.dart';

import '../../text_docs/bloc/text_bloc.dart';
import '../../text_docs/text_preview.dart';
import '../../text_docs/text_properties.dart';
import '../../text_docs/text_code.dart';

import '../../icon_docs/bloc/icon_bloc.dart';
import '../../icon_docs/icon_preview.dart';
import '../../icon_docs/icon_properties.dart';
import '../../icon_docs/icon_code.dart';

import '../../card_docs/bloc/card_bloc.dart';
import '../../card_docs/card_preview.dart';
import '../../card_docs/card_properties.dart';
import '../../card_docs/card_code.dart';

import '../../image_docs/bloc/image_bloc.dart';
import '../../image_docs/image_preview.dart';
import '../../image_docs/image_properties.dart';
import '../../image_docs/image_code.dart';

import '../../list_tile_docs/bloc/list_tile_bloc.dart';
import '../../list_tile_docs/list_tile_preview.dart';
import '../../list_tile_docs/list_tile_properties.dart';
import '../../list_tile_docs/list_tile_code.dart';

import '../../chip_docs/bloc/chip_bloc.dart';
import '../../chip_docs/chip_preview.dart';
import '../../chip_docs/chip_properties.dart';
import '../../chip_docs/chip_code.dart';

import '../../badge_docs/bloc/badge_bloc.dart';
import '../../badge_docs/badge_preview.dart';
import '../../badge_docs/badge_properties.dart';
import '../../badge_docs/badge_code.dart';

import '../../circle_avatar_docs/bloc/circle_avatar_bloc.dart';
import '../../circle_avatar_docs/circle_avatar_preview.dart';
import '../../circle_avatar_docs/circle_avatar_properties.dart';
import '../../circle_avatar_docs/circle_avatar_code.dart';

import '../../data_table_docs/bloc/data_table_bloc.dart';
import '../../data_table_docs/data_table_preview.dart';
import '../../data_table_docs/data_table_properties.dart';
import '../../data_table_docs/data_table_code.dart';

import '../../expansion_tile_docs/bloc/expansion_tile_bloc.dart';
import '../../expansion_tile_docs/expansion_tile_preview.dart';
import '../../expansion_tile_docs/expansion_tile_properties.dart';
import '../../expansion_tile_docs/expansion_tile_code.dart';

import '../../divider_docs/bloc/divider_bloc.dart';
import '../../divider_docs/divider_preview.dart';
import '../../divider_docs/divider_properties.dart';
import '../../divider_docs/divider_code.dart';

import '../../selectable_text_docs/bloc/selectable_text_bloc.dart';
import '../../selectable_text_docs/selectable_text_preview.dart';
import '../../selectable_text_docs/selectable_text_properties.dart';
import '../../selectable_text_docs/selectable_text_code.dart';

import '../../table_docs/bloc/table_bloc.dart';
import '../../table_docs/table_preview.dart';
import '../../table_docs/table_properties.dart';
import '../../table_docs/table_code.dart';

import '../../animated_container_docs/bloc/animated_container_bloc.dart';
import '../../animated_container_docs/animated_container_preview.dart';
import '../../animated_container_docs/animated_container_properties.dart';
import '../../animated_container_docs/animated_container_code.dart';

import '../../clip_docs/bloc/clip_bloc.dart';
import '../../clip_docs/clip_preview.dart';
import '../../clip_docs/clip_properties.dart';
import '../../clip_docs/clip_code.dart';

import '../../box_decoration_docs/bloc/box_decoration_bloc.dart';
import '../../box_decoration_docs/box_decoration_preview.dart';
import '../../box_decoration_docs/box_decoration_properties.dart';
import '../../box_decoration_docs/box_decoration_code.dart';

final List<WidgetEntry> displayWidgets = [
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
    buildProvider: provider<TextConfigBloc>((b) => b as TextConfigBloc),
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
    buildProvider: provider<IconConfigBloc>((b) => b as IconConfigBloc),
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
    buildProvider: provider<CardConfigBloc>((b) => b as CardConfigBloc),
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
    buildProvider: provider<ImageConfigBloc>((b) => b as ImageConfigBloc),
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
    buildProvider: provider<ListTileConfigBloc>((b) => b as ListTileConfigBloc),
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
    buildProvider: provider<ChipConfigBloc>((b) => b as ChipConfigBloc),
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
    buildProvider: provider<BadgeConfigBloc>((b) => b as BadgeConfigBloc),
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
    buildProvider: provider<CircleAvatarConfigBloc>((b) => b as CircleAvatarConfigBloc),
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
    buildProvider: provider<DataTableConfigBloc>((b) => b as DataTableConfigBloc),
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
    buildProvider: provider<ExpansionTileConfigBloc>((b) => b as ExpansionTileConfigBloc),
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
    buildProvider: provider<DividerConfigBloc>((b) => b as DividerConfigBloc),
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
    buildProvider: provider<SelectableTextConfigBloc>((b) => b as SelectableTextConfigBloc),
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
    buildProvider: provider<TableConfigBloc>((b) => b as TableConfigBloc),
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
    buildProvider: provider<AnimatedContainerConfigBloc>((b) => b as AnimatedContainerConfigBloc),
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
    buildProvider: provider<ClipConfigBloc>((b) => b as ClipConfigBloc),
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
    buildProvider: provider<BoxDecorationConfigBloc>((b) => b as BoxDecorationConfigBloc),
  ),
];
