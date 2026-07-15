import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import '../models/layout_node.dart';

class LayoutConfigState extends Equatable {
  final LayoutNode rootNode;
  final String? selectedNodeId;

  const LayoutConfigState({
    required this.rootNode,
    this.selectedNodeId,
  });

  factory LayoutConfigState.initial() => LayoutConfigState(
        rootNode: _buildInitialTree(),
        selectedNodeId: null,
      );

  LayoutConfigState copyWith({
    LayoutNode? rootNode,
    String? selectedNodeId,
  }) {
    return LayoutConfigState(
      rootNode: rootNode ?? this.rootNode,
      selectedNodeId: selectedNodeId ?? this.selectedNodeId,
    );
  }

  LayoutNode? findNode(String id) {
    return _findNodeInTree(rootNode, id);
  }

  LayoutNode? _findNodeInTree(LayoutNode node, String id) {
    if (node.id == id) return node;
    for (final child in node.children) {
      final found = _findNodeInTree(child, id);
      if (found != null) return found;
    }
    return null;
  }

  static LayoutNode _buildInitialTree() {
    return const LayoutNode(
      id: 'root',
      type: LayoutWidgetType.column,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LayoutNode(
          id: 'container-1',
          type: LayoutWidgetType.container,
          containerColor: Color(0xFF1E293B),
          padding: 16.0,
          borderRadius: 12.0,
          children: [
            LayoutNode(
              id: 'text-1',
              type: LayoutWidgetType.text,
              textContent: 'Hello, Flutter!',
              fontSize: 20.0,
            ),
          ],
        ),
      ],
    );
  }

  @override
  List<Object?> get props => [rootNode, selectedNodeId];
}
