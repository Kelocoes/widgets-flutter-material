import 'package:flutter/material.dart';
import '../models/layout_node.dart';

class CanvasRenderer {
  const CanvasRenderer();

  Widget buildWidget(LayoutNode node) {
    final children = node.children.map(buildWidget).toList();
    final firstChild = children.isNotEmpty ? children.first : null;

    switch (node.type) {
      case LayoutWidgetType.column:
        return Column(
          mainAxisAlignment: node.mainAxisAlignment ?? MainAxisAlignment.start,
          crossAxisAlignment: node.crossAxisAlignment ?? CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: _applySpacing(children, node.spacing, isVertical: true),
        );

      case LayoutWidgetType.row:
        return Row(
          mainAxisAlignment: node.mainAxisAlignment ?? MainAxisAlignment.start,
          crossAxisAlignment: node.crossAxisAlignment ?? CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: _applySpacing(children, node.spacing, isVertical: false),
        );

      case LayoutWidgetType.stack:
        return Stack(
          alignment: Alignment.center,
          children: children,
        );

      case LayoutWidgetType.container:
        return Container(
          width: node.width,
          height: node.height,
          decoration: BoxDecoration(
            color: node.containerColor,
            borderRadius: node.borderRadius != null
                ? BorderRadius.circular(node.borderRadius!)
                : null,
          ),
          padding: node.padding != null ? EdgeInsets.all(node.padding!) : null,
          child: firstChild,
        );

      case LayoutWidgetType.padding:
        return Padding(
          padding: EdgeInsets.all(node.padding ?? 8.0),
          child: firstChild ?? const SizedBox.shrink(),
        );

      case LayoutWidgetType.sizedBox:
        return SizedBox(
          width: node.width,
          height: node.height,
          child: firstChild,
        );

      case LayoutWidgetType.center:
        return Center(
          child: firstChild,
        );

      case LayoutWidgetType.text:
        return Text(
          node.textContent ?? 'Text',
          style: TextStyle(
            fontSize: node.fontSize,
          ),
        );

      case LayoutWidgetType.elevatedButton:
        return ElevatedButton(
          onPressed: () {},
          child: firstChild ?? Text(node.textContent ?? 'Button'),
        );

      case LayoutWidgetType.card:
        return Card(
          shape: node.borderRadius != null
              ? RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(node.borderRadius!),
                )
              : null,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: firstChild ?? const SizedBox.shrink(),
          ),
        );

      case LayoutWidgetType.icon:
        return Icon(
          node.iconData ?? Icons.favorite,
          color: node.iconColor,
          size: node.fontSize ?? 24.0,
        );

      case LayoutWidgetType.circleAvatar:
        return CircleAvatar(
          backgroundColor: node.containerColor,
          radius: node.width != null ? node.width! / 2 : null,
          child: firstChild ??
              (node.textContent != null
                  ? Text(node.textContent!)
                  : (node.iconData != null
                      ? Icon(node.iconData, color: node.iconColor)
                      : null)),
        );
    }
  }

  List<Widget> _applySpacing(List<Widget> children, double? spacing, {required bool isVertical}) {
    if (spacing == null || spacing <= 0 || children.length <= 1) {
      return children;
    }
    final List<Widget> spaced = [];
    for (int i = 0; i < children.length; i++) {
      spaced.add(children[i]);
      if (i < children.length - 1) {
        spaced.add(
          isVertical ? SizedBox(height: spacing) : SizedBox(width: spacing),
        );
      }
    }
    return spaced;
  }
}
