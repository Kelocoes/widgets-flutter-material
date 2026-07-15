import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

enum LayoutWidgetType {
  column,
  row,
  stack,
  container,
  padding,
  sizedBox,
  center,
  text,
  elevatedButton,
  card,
  icon,
  circleAvatar,
}

class LayoutNode extends Equatable {
  final String id;
  final LayoutWidgetType type;
  final List<LayoutNode> children;

  final String? textContent;
  final Color? containerColor;
  final double? padding;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? iconColor;
  final IconData? iconData;
  final double? fontSize;
  final double? spacing;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;

  const LayoutNode({
    required this.id,
    required this.type,
    this.children = const [],
    this.textContent,
    this.containerColor,
    this.padding,
    this.width,
    this.height,
    this.borderRadius,
    this.iconColor,
    this.iconData,
    this.fontSize,
    this.spacing,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
  });

  LayoutNode copyWith({
    String? id,
    LayoutWidgetType? type,
    List<LayoutNode>? children,
    String? textContent,
    Color? containerColor,
    double? padding,
    double? width,
    double? height,
    double? borderRadius,
    Color? iconColor,
    IconData? iconData,
    double? fontSize,
    double? spacing,
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
  }) {
    return LayoutNode(
      id: id ?? this.id,
      type: type ?? this.type,
      children: children ?? this.children,
      textContent: textContent ?? this.textContent,
      containerColor: containerColor ?? this.containerColor,
      padding: padding ?? this.padding,
      width: width ?? this.width,
      height: height ?? this.height,
      borderRadius: borderRadius ?? this.borderRadius,
      iconColor: iconColor ?? this.iconColor,
      iconData: iconData ?? this.iconData,
      fontSize: fontSize ?? this.fontSize,
      spacing: spacing ?? this.spacing,
      mainAxisAlignment: mainAxisAlignment ?? this.mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment ?? this.crossAxisAlignment,
    );
  }

  // Helper copyWithNull allowing us to explicitly null out properties if needed
  LayoutNode copyWithNull({
    bool textContent = false,
    bool containerColor = false,
    bool padding = false,
    bool width = false,
    bool height = false,
    bool borderRadius = false,
    bool iconColor = false,
    bool iconData = false,
    bool fontSize = false,
    bool spacing = false,
    bool mainAxisAlignment = false,
    bool crossAxisAlignment = false,
  }) {
    return LayoutNode(
      id: id,
      type: type,
      children: children,
      textContent: textContent ? null : this.textContent,
      containerColor: containerColor ? null : this.containerColor,
      padding: padding ? null : this.padding,
      width: width ? null : this.width,
      height: height ? null : this.height,
      borderRadius: borderRadius ? null : this.borderRadius,
      iconColor: iconColor ? null : this.iconColor,
      iconData: iconData ? null : this.iconData,
      fontSize: fontSize ? null : this.fontSize,
      spacing: spacing ? null : this.spacing,
      mainAxisAlignment: mainAxisAlignment ? null : this.mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment ? null : this.crossAxisAlignment,
    );
  }

  @override
  List<Object?> get props => [
        id,
        type,
        children,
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
      ];
}

extension LayoutWidgetTypeCapacity on LayoutWidgetType {
  /// True if this widget can accept any number of children (Column, Row, Stack).
  bool get isMultiChild =>
      this == LayoutWidgetType.column ||
      this == LayoutWidgetType.row ||
      this == LayoutWidgetType.stack;

  /// True if this widget accepts exactly one child.
  bool get isSingleChild =>
      this == LayoutWidgetType.container ||
      this == LayoutWidgetType.padding ||
      this == LayoutWidgetType.sizedBox ||
      this == LayoutWidgetType.center ||
      this == LayoutWidgetType.card ||
      this == LayoutWidgetType.elevatedButton ||
      this == LayoutWidgetType.circleAvatar;

  /// True if this widget is a leaf (no children accepted).
  bool get isLeaf =>
      this == LayoutWidgetType.text || this == LayoutWidgetType.icon;

  /// True if a node of this type can accept one more child.
  bool canAcceptChild(List<LayoutNode> currentChildren) {
    if (isLeaf) return false;
    if (isSingleChild) return currentChildren.isEmpty;
    return true; // multi-child
  }
}
