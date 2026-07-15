import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/layout_config_bloc.dart';
import '../bloc/layout_config_event.dart';
import '../models/layout_node.dart';
import '../../../core/localization/app_localizations.dart';

class LayoutPalette extends StatelessWidget {
  const LayoutPalette({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bloc = context.watch<LayoutConfigBloc>();
    final selectedId = bloc.state.selectedNodeId;

    return Container(
      color: theme.cardColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'widget palette'.tr(context),
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                _buildCategory(
                  context,
                  'layout'.tr(context),
                  [
                    _PaletteItem(LayoutWidgetType.column, Icons.view_column_outlined),
                    _PaletteItem(LayoutWidgetType.row, Icons.view_stream_outlined),
                    _PaletteItem(LayoutWidgetType.stack, Icons.layers_outlined),
                    _PaletteItem(LayoutWidgetType.container, Icons.crop_square_outlined),
                    _PaletteItem(LayoutWidgetType.padding, Icons.space_bar),
                    _PaletteItem(LayoutWidgetType.sizedBox, Icons.aspect_ratio),
                    _PaletteItem(LayoutWidgetType.center, Icons.center_focus_strong),
                  ],
                  selectedId,
                ),
                const SizedBox(height: 16),
                _buildCategory(
                  context,
                  'display'.tr(context),
                  [
                    _PaletteItem(LayoutWidgetType.text, Icons.text_fields),
                    _PaletteItem(LayoutWidgetType.card, Icons.card_membership),
                    _PaletteItem(LayoutWidgetType.icon, Icons.insert_emoticon),
                    _PaletteItem(LayoutWidgetType.circleAvatar, Icons.account_circle),
                  ],
                  selectedId,
                ),
                const SizedBox(height: 16),
                _buildCategory(
                  context,
                  'input'.tr(context),
                  [
                    _PaletteItem(LayoutWidgetType.elevatedButton, Icons.smart_button),
                  ],
                  selectedId,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    String title,
    List<_PaletteItem> items,
    String? selectedId,
  ) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
          child: Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((item) {
            final label = item.type.name;
            return Draggable<LayoutWidgetType>(
              data: item.type,
              feedback: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(8),
                child: Chip(
                  avatar: Icon(item.icon, size: 16),
                  label: Text(label),
                ),
              ),
              child: ActionChip(
                avatar: Icon(item.icon, size: 16),
                label: Text(label),
                onPressed: () {
                  final bloc = context.read<LayoutConfigBloc>();
                  final selectedNode = selectedId != null
                      ? bloc.state.findNode(selectedId)
                      : null;
                  final String validParentId = (selectedNode != null &&
                          selectedNode.type.canAcceptChild(selectedNode.children))
                      ? selectedId!
                      : 'root';
                  bloc.add(
                    AddNode(
                      parentId: validParentId,
                      type: item.type,
                    ),
                  );
                },
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _PaletteItem {
  final LayoutWidgetType type;
  final IconData icon;

  const _PaletteItem(this.type, this.icon);
}
