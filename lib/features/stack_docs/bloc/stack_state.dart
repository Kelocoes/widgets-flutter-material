import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class StackConfigState extends Equatable {
  final Alignment alignment;
  final StackFit fit;
  final Clip clipBehavior;
  final double positionedTop;
  final double positionedLeft;
  final double positionedWidth;
  final double positionedHeight;
  final bool showDebugBorders;

  const StackConfigState({
    this.alignment = Alignment.topLeft,
    this.fit = StackFit.loose,
    this.clipBehavior = Clip.hardEdge,
    this.positionedTop = 20.0,
    this.positionedLeft = 20.0,
    this.positionedWidth = 80.0,
    this.positionedHeight = 80.0,
    this.showDebugBorders = true,
  });

  StackConfigState copyWith({
    Alignment? alignment,
    StackFit? fit,
    Clip? clipBehavior,
    double? positionedTop,
    double? positionedLeft,
    double? positionedWidth,
    double? positionedHeight,
    bool? showDebugBorders,
  }) {
    return StackConfigState(
      alignment: alignment ?? this.alignment,
      fit: fit ?? this.fit,
      clipBehavior: clipBehavior ?? this.clipBehavior,
      positionedTop: positionedTop ?? this.positionedTop,
      positionedLeft: positionedLeft ?? this.positionedLeft,
      positionedWidth: positionedWidth ?? this.positionedWidth,
      positionedHeight: positionedHeight ?? this.positionedHeight,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        alignment,
        fit,
        clipBehavior,
        positionedTop,
        positionedLeft,
        positionedWidth,
        positionedHeight,
        showDebugBorders,
      ];
}
