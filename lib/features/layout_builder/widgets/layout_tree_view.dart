import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/layout_config_bloc.dart';
import '../bloc/layout_config_event.dart';
import '../models/layout_node.dart';
import '../../../core/localization/app_localizations.dart';

class LayoutTreeView extends StatelessWidget {
  const LayoutTreeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bloc = context.watch<LayoutConfigBloc>();
    final root = bloc.state.rootNode;
    final selectedId = bloc.state.selectedNodeId;

    return Container(
      color: theme.scaffoldBackgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'widget tree'.tr(context),
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  '(drag and drop to nest/move)'.tr(context),
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(8.0),
              children: _buildTreeNodes(context, root, 0, selectedId),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTreeNodes(
    BuildContext context,
    LayoutNode node,
    int depth,
    String? selectedId,
  ) {
    final List<Widget> list = [];
    list.add(_buildNodeRow(context, node, depth, selectedId));
    for (final child in node.children) {
      list.addAll(_buildTreeNodes(context, child, depth + 1, selectedId));
    }
    return list;
  }

  Widget _buildNodeRow(
    BuildContext context,
    LayoutNode node,
    int depth,
    String? selectedId,
  ) {
    final bloc = context.read<LayoutConfigBloc>();
    final isSelected = selectedId == node.id;
    final depthColor = _depthColor(depth);

    Widget rowContent = Container(
      margin: EdgeInsets.only(left: depth * 20.0, top: 4.0, bottom: 4.0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: depthColor.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? depthColor : depthColor.withAlpha(80),
          width: isSelected ? 2.0 : 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.drag_indicator,
            size: 16,
            color: depthColor.withAlpha(150),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => bloc.add(SelectNode(node.id)),
                child: Text(
                  _nodeLabel(node),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                ),
              ),
            ),
          ),
          if (node.id != 'root')
            IconButton(
              icon: const Icon(Icons.close, size: 14),
              tooltip: 'delete node'.tr(context),
              onPressed: () => bloc.add(DeleteNode(node.id)),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          if (_canHaveChildren(node.type)) ...[
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.add, size: 14),
              tooltip: 'add child'.tr(context),
              onPressed: () => _showAddChildMenu(context, node.id),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ],
      ),
    );

    // Make the row draggable (to move it)
    if (node.id != 'root') {
      rowContent = Draggable<String>(
        data: node.id,
        feedback: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.all(8),
            color: depthColor,
            child: Text(
              _nodeLabel(node),
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.4,
          child: rowContent,
        ),
        child: rowContent,
      );
    }

    // Make the row a DragTarget (to accept additions or moves)
    return DragTarget<Object>(
      onWillAcceptWithDetails: (details) {
        // Can't drop a node on itself or on one of its children
        if (details.data is String) {
          final draggedId = details.data as String;
          if (draggedId == node.id) return false;
          // Simple check: does node have draggedId as ancestor? No, but check if draggedId is ancestor of node
          if (_isDescendant(context, draggedId, node.id)) return false;
        }
        return _canHaveChildren(node.type);
      },
      onAcceptWithDetails: (details) {
        final data = details.data;
        if (data is LayoutWidgetType) {
          bloc.add(AddNode(parentId: node.id, type: data));
        } else if (data is String) {
          bloc.add(
            MoveNode(
              nodeId: data,
              newParentId: node.id,
              newIndex: node.children.length,
            ),
          );
        }
      },
      builder: (context, candidateData, rejectedData) {
        final isHovered = candidateData.isNotEmpty;
        return Container(
          decoration: BoxDecoration(
            color: isHovered ? depthColor.withAlpha(40) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: rowContent,
        );
      },
    );
  }

  bool _isDescendant(BuildContext context, String ancestorId, String descId) {
    final state = context.read<LayoutConfigBloc>().state;
    final ancestor = state.findNode(ancestorId);
    if (ancestor == null) return false;
    
    bool search(LayoutNode current) {
      if (current.id == descId) return true;
      for (final child in current.children) {
        if (search(child)) return true;
      }
      return false;
    }
    
    for (final child in ancestor.children) {
      if (search(child)) return true;
    }
    return false;
  }

  Color _depthColor(int depth) {
    const colors = [
      Color(0xFF94A3B8), // 0 - neutral gray
      Color(0xFF38BDF8), // 1 - primary blue
      Color(0xFF818CF8), // 2 - purple
      Color(0xFF4ADE80), // 3 - green
      Color(0xFFFBBF24), // 4 - yellow
      Color(0xFFF87171), // 5 - red
    ];
    return colors[depth % colors.length];
  }

  String _nodeLabel(LayoutNode node) {
    switch (node.type) {
      case LayoutWidgetType.text:
        return 'Text("${node.textContent ?? ''}")';
      case LayoutWidgetType.container:
        return 'Container';
      case LayoutWidgetType.column:
        return 'Column';
      case LayoutWidgetType.row:
        return 'Row';
      case LayoutWidgetType.stack:
        return 'Stack';
      case LayoutWidgetType.padding:
        return 'Padding';
      case LayoutWidgetType.sizedBox:
        return 'SizedBox';
      case LayoutWidgetType.center:
        return 'Center';
      case LayoutWidgetType.elevatedButton:
        return 'ElevatedButton';
      case LayoutWidgetType.card:
        return 'Card';
      case LayoutWidgetType.icon:
        return 'Icon';
      case LayoutWidgetType.circleAvatar:
        return 'CircleAvatar';
    }
  }

  bool _canHaveChildren(LayoutWidgetType type) {
    return type == LayoutWidgetType.column ||
        type == LayoutWidgetType.row ||
        type == LayoutWidgetType.stack ||
        type == LayoutWidgetType.container ||
        type == LayoutWidgetType.padding ||
        type == LayoutWidgetType.sizedBox ||
        type == LayoutWidgetType.center ||
        type == LayoutWidgetType.card;
  }

  void _showAddChildMenu(BuildContext context, String parentId) {
    final bloc = context.read<LayoutConfigBloc>();
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'add child'.tr(context),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  children: LayoutWidgetType.values.map((type) {
                    return ListTile(
                      title: Text(type.name),
                      onTap: () {
                        bloc.add(AddNode(parentId: parentId, type: type));
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
