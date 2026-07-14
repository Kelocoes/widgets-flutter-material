import 'package:flutter/material.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../catalog_helper.dart';

import '../../container_docs/bloc/container_bloc.dart';
import '../../container_docs/container_preview.dart';
import '../../container_docs/container_properties.dart';
import '../../container_docs/container_code.dart';

import '../../padding_docs/bloc/padding_bloc.dart';
import '../../padding_docs/padding_preview.dart';
import '../../padding_docs/padding_properties.dart';
import '../../padding_docs/padding_code.dart';

import '../../row_docs/bloc/row_bloc.dart';
import '../../row_docs/row_preview.dart';
import '../../row_docs/row_properties.dart';
import '../../row_docs/row_code.dart';

import '../../column_docs/bloc/column_bloc.dart';
import '../../column_docs/column_preview.dart';
import '../../column_docs/column_properties.dart';
import '../../column_docs/column_code.dart';

import '../../stack_docs/bloc/stack_bloc.dart';
import '../../stack_docs/stack_preview.dart';
import '../../stack_docs/stack_properties.dart';
import '../../stack_docs/stack_code.dart';

import '../../grid_view_docs/bloc/grid_view_bloc.dart';
import '../../grid_view_docs/grid_view_preview.dart';
import '../../grid_view_docs/grid_view_properties.dart';
import '../../grid_view_docs/grid_view_code.dart';

import '../../wrap_docs/bloc/wrap_bloc.dart';
import '../../wrap_docs/wrap_preview.dart';
import '../../wrap_docs/wrap_properties.dart';
import '../../wrap_docs/wrap_code.dart';

import '../../sized_box_docs/bloc/sized_box_bloc.dart';
import '../../sized_box_docs/sized_box_preview.dart';
import '../../sized_box_docs/sized_box_properties.dart';
import '../../sized_box_docs/sized_box_code.dart';

import '../../expanded_docs/bloc/expanded_bloc.dart';
import '../../expanded_docs/expanded_preview.dart';
import '../../expanded_docs/expanded_properties.dart';
import '../../expanded_docs/expanded_code.dart';

import '../../list_view_docs/bloc/list_view_bloc.dart';
import '../../list_view_docs/list_view_preview.dart';
import '../../list_view_docs/list_view_properties.dart';
import '../../list_view_docs/list_view_code.dart';

import '../../animated_list_docs/bloc/animated_list_bloc.dart';
import '../../animated_list_docs/animated_list_preview.dart';
import '../../animated_list_docs/animated_list_properties.dart';
import '../../animated_list_docs/animated_list_code.dart';

final List<WidgetEntry> layoutWidgets = [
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
    buildProvider: provider<ContainerConfigBloc>((b) => b as ContainerConfigBloc),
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
    buildProvider: provider<PaddingConfigBloc>((b) => b as PaddingConfigBloc),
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
    buildProvider: provider<RowConfigBloc>((b) => b as RowConfigBloc),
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
    buildProvider: provider<ColumnConfigBloc>((b) => b as ColumnConfigBloc),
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
    buildProvider: provider<StackConfigBloc>((b) => b as StackConfigBloc),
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
    buildProvider: provider<GridViewConfigBloc>((b) => b as GridViewConfigBloc),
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
    buildProvider: provider<WrapConfigBloc>((b) => b as WrapConfigBloc),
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
    buildProvider: provider<SizedBoxConfigBloc>((b) => b as SizedBoxConfigBloc),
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
    buildProvider: provider<ExpandedConfigBloc>((b) => b as ExpandedConfigBloc),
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
    buildProvider: provider<ListViewConfigBloc>((b) => b as ListViewConfigBloc),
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
    buildProvider: provider<AnimatedListConfigBloc>((b) => b as AnimatedListConfigBloc),
  ),
];
