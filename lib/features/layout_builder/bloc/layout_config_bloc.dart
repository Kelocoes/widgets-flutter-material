import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'layout_config_event.dart';
import 'layout_config_state.dart';
import '../models/layout_node.dart';

class LayoutConfigBloc extends Bloc<LayoutConfigEvent, LayoutConfigState> {
  LayoutConfigBloc() : super(LayoutConfigState.initial()) {
    on<AddNode>(_onAddNode);
    on<DeleteNode>(_onDeleteNode);
    on<SelectNode>(_onSelectNode);
    on<UpdateNodeProperty>(_onUpdateNodeProperty);
    on<MoveNode>(_onMoveNode);
    on<ResetLayout>(_onResetLayout);
  }

  void _onAddNode(AddNode event, Emitter<LayoutConfigState> emit) {
    final parent = state.findNode(event.parentId);
    if (parent == null) return;
    if (!parent.type.canAcceptChild(parent.children)) return;

    final String newId = _generateId(event.type);
    final LayoutNode newNode = _createDefaultNode(newId, event.type);

    final newRoot = _applyToNode(state.rootNode, event.parentId, (node) {
      return node.copyWith(
        children: [...node.children, newNode],
      );
    });

    emit(state.copyWith(rootNode: newRoot, selectedNodeId: newId));
  }

  void _onDeleteNode(DeleteNode event, Emitter<LayoutConfigState> emit) {
    if (event.nodeId == 'root') return; // Cannot delete root
    
    final newRoot = _removeNode(state.rootNode, event.nodeId);
    if (newRoot == null) return;

    String? nextSelected = state.selectedNodeId;
    if (nextSelected == event.nodeId) {
      nextSelected = null;
    }

    emit(state.copyWith(rootNode: newRoot, selectedNodeId: nextSelected));
  }

  void _onSelectNode(SelectNode event, Emitter<LayoutConfigState> emit) {
    emit(state.copyWith(selectedNodeId: event.nodeId));
  }

  void _onUpdateNodeProperty(UpdateNodeProperty event, Emitter<LayoutConfigState> emit) {
    final newRoot = _applyToNode(state.rootNode, event.nodeId, (node) {
      switch (event.property) {
        case LayoutNodeProperty.textContent:
          return node.copyWith(textContent: event.value as String?);
        case LayoutNodeProperty.containerColor:
          return node.copyWith(containerColor: event.value as Color?);
        case LayoutNodeProperty.padding:
          return node.copyWith(padding: event.value as double?);
        case LayoutNodeProperty.width:
          return node.copyWith(width: event.value as double?);
        case LayoutNodeProperty.height:
          return node.copyWith(height: event.value as double?);
        case LayoutNodeProperty.borderRadius:
          return node.copyWith(borderRadius: event.value as double?);
        case LayoutNodeProperty.iconColor:
          return node.copyWith(iconColor: event.value as Color?);
        case LayoutNodeProperty.iconData:
          return node.copyWith(iconData: event.value as IconData?);
        case LayoutNodeProperty.fontSize:
          return node.copyWith(fontSize: event.value as double?);
        case LayoutNodeProperty.spacing:
          return node.copyWith(spacing: event.value as double?);
        case LayoutNodeProperty.mainAxisAlignment:
          return node.copyWith(mainAxisAlignment: event.value as MainAxisAlignment?);
        case LayoutNodeProperty.crossAxisAlignment:
          return node.copyWith(crossAxisAlignment: event.value as CrossAxisAlignment?);
      }
    });

    emit(state.copyWith(rootNode: newRoot));
  }

  void _onMoveNode(MoveNode event, Emitter<LayoutConfigState> emit) {
    if (event.nodeId == 'root') return;
    
    final nodeToMove = state.findNode(event.nodeId);
    if (nodeToMove == null) return;

    // 1. Remove node from the tree
    final treeWithoutNode = _removeNode(state.rootNode, event.nodeId);
    if (treeWithoutNode == null) return;

    // 2. Insert node into the new parent at the index
    final newRoot = _applyToNode(treeWithoutNode, event.newParentId, (parent) {
      if (!parent.type.canAcceptChild(parent.children)) return parent;
      final List<LayoutNode> newChildren = List.from(parent.children);
      final int insertIndex = event.newIndex.clamp(0, newChildren.length);
      newChildren.insert(insertIndex, nodeToMove);
      return parent.copyWith(children: newChildren);
    });

    emit(state.copyWith(rootNode: newRoot));
  }

  void _onResetLayout(ResetLayout event, Emitter<LayoutConfigState> emit) {
    emit(LayoutConfigState.initial());
  }

  // Helpers
  String _generateId(LayoutWidgetType type) {
    final name = type.toString().split('.').last;
    final rand = Random().nextInt(1000000);
    return '$name-$rand';
  }

  LayoutNode _createDefaultNode(String id, LayoutWidgetType type) {
    switch (type) {
      case LayoutWidgetType.text:
        return LayoutNode(
          id: id,
          type: type,
          textContent: 'Text Widget',
          fontSize: 14.0,
        );
      case LayoutWidgetType.container:
        return LayoutNode(
          id: id,
          type: type,
          containerColor: const Color(0xFF38BDF8).withAlpha(40),
          padding: 12.0,
          borderRadius: 8.0,
        );
      case LayoutWidgetType.elevatedButton:
        return LayoutNode(
          id: id,
          type: type,
          textContent: 'Button',
        );
      case LayoutWidgetType.icon:
        return LayoutNode(
          id: id,
          type: type,
          iconData: Icons.favorite,
          iconColor: Colors.red,
        );
      case LayoutWidgetType.circleAvatar:
        return LayoutNode(
          id: id,
          type: type,
          iconColor: Colors.blue,
          textContent: 'A',
        );
      case LayoutWidgetType.column:
      case LayoutWidgetType.row:
        return LayoutNode(
          id: id,
          type: type,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8.0,
        );
      case LayoutWidgetType.sizedBox:
        return LayoutNode(
          id: id,
          type: type,
          width: 80.0,
          height: 80.0,
        );
      case LayoutWidgetType.padding:
        return LayoutNode(
          id: id,
          type: type,
          padding: 12.0,
        );
      default:
        return LayoutNode(id: id, type: type);
    }
  }

  LayoutNode _applyToNode(
    LayoutNode node,
    String targetId,
    LayoutNode Function(LayoutNode) mutate,
  ) {
    if (node.id == targetId) {
      return mutate(node);
    }
    return node.copyWith(
      children: node.children
          .map((c) => _applyToNode(c, targetId, mutate))
          .toList(),
    );
  }

  LayoutNode? _removeNode(LayoutNode node, String targetId) {
    if (node.id == targetId) return null;
    final newChildren = node.children
        .map((c) => _removeNode(c, targetId))
        .whereType<LayoutNode>()
        .toList();
    return node.copyWith(children: newChildren);
  }
}
