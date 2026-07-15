import '../models/layout_node.dart';

abstract class LayoutConfigEvent {
  const LayoutConfigEvent();
}

class AddNode extends LayoutConfigEvent {
  final String parentId;
  final LayoutWidgetType type;

  const AddNode({required this.parentId, required this.type});
}

class DeleteNode extends LayoutConfigEvent {
  final String nodeId;

  const DeleteNode(this.nodeId);
}

class SelectNode extends LayoutConfigEvent {
  final String? nodeId;

  const SelectNode(this.nodeId);
}

class UpdateNodeProperty extends LayoutConfigEvent {
  final String nodeId;
  final LayoutNodeProperty property;
  final dynamic value;

  const UpdateNodeProperty({
    required this.nodeId,
    required this.property,
    required this.value,
  });
}

enum LayoutNodeProperty {
  textContent,
  containerColor,
  padding,
  width,
  height,
  borderRadius,
  iconColor,
  iconData,
  fontSize,
  spacing,
  mainAxisAlignment,
  crossAxisAlignment,
}

class MoveNode extends LayoutConfigEvent {
  final String nodeId;
  final String newParentId;
  final int newIndex;

  const MoveNode({
    required this.nodeId,
    required this.newParentId,
    required this.newIndex,
  });
}

class ResetLayout extends LayoutConfigEvent {
  const ResetLayout();
}
