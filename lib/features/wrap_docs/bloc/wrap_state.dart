import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class WrapConfigState extends Equatable {
  final Axis direction;
  final WrapAlignment alignment;
  final double spacing;
  final WrapAlignment runAlignment;
  final double runSpacing;
  final WrapCrossAlignment crossAxisAlignment;
  final int childCount;

  const WrapConfigState({
    this.direction = Axis.horizontal,
    this.alignment = WrapAlignment.start,
    this.spacing = 8.0,
    this.runAlignment = WrapAlignment.start,
    this.runSpacing = 8.0,
    this.crossAxisAlignment = WrapCrossAlignment.start,
    this.childCount = 8,
  });

  WrapConfigState copyWith({
    Axis? direction,
    WrapAlignment? alignment,
    double? spacing,
    WrapAlignment? runAlignment,
    double? runSpacing,
    WrapCrossAlignment? crossAxisAlignment,
    int? childCount,
  }) {
    return WrapConfigState(
      direction: direction ?? this.direction,
      alignment: alignment ?? this.alignment,
      spacing: spacing ?? this.spacing,
      runAlignment: runAlignment ?? this.runAlignment,
      runSpacing: runSpacing ?? this.runSpacing,
      crossAxisAlignment: crossAxisAlignment ?? this.crossAxisAlignment,
      childCount: childCount ?? this.childCount,
    );
  }

  @override
  List<Object?> get props => [
        direction,
        alignment,
        spacing,
        runAlignment,
        runSpacing,
        crossAxisAlignment,
        childCount,
      ];
}