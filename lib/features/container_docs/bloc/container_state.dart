import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ContainerConfigState extends Equatable {
  final double width;
  final double height;
  final Color color;
  final double borderRadius;
  final double paddingAll;
  final double marginAll;
  final Alignment alignment;
  final bool showChild;
  final bool showDebugBorders;

  const ContainerConfigState({
    this.width = 200,
    this.height = 200,
    this.color = Colors.blue,
    this.borderRadius = 0,
    this.paddingAll = 0,
    this.marginAll = 0,
    this.alignment = Alignment.center,
    this.showChild = true,
    this.showDebugBorders = false,
  });

  ContainerConfigState copyWith({
    double? width,
    double? height,
    Color? color,
    double? borderRadius,
    double? paddingAll,
    double? marginAll,
    Alignment? alignment,
    bool? showChild,
    bool? showDebugBorders,
  }) {
    return ContainerConfigState(
      width: width ?? this.width,
      height: height ?? this.height,
      color: color ?? this.color,
      borderRadius: borderRadius ?? this.borderRadius,
      paddingAll: paddingAll ?? this.paddingAll,
      marginAll: marginAll ?? this.marginAll,
      alignment: alignment ?? this.alignment,
      showChild: showChild ?? this.showChild,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        width,
        height,
        color,
        borderRadius,
        paddingAll,
        marginAll,
        alignment,
        showChild,
        showDebugBorders,
      ];
}
