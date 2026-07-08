import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class RowConfigState extends Equatable {
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final double spacing;
  final double item1Height;
  final double item2Height;
  final double item3Height;
  final bool showDebugBorders;

  const RowConfigState({
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.spacing = 8.0,
    this.item1Height = 60.0,
    this.item2Height = 100.0,
    this.item3Height = 80.0,
    this.showDebugBorders = true,
  });

  RowConfigState copyWith({
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisSize? mainAxisSize,
    double? spacing,
    double? item1Height,
    double? item2Height,
    double? item3Height,
    bool? showDebugBorders,
  }) {
    return RowConfigState(
      mainAxisAlignment: mainAxisAlignment ?? this.mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment ?? this.crossAxisAlignment,
      mainAxisSize: mainAxisSize ?? this.mainAxisSize,
      spacing: spacing ?? this.spacing,
      item1Height: item1Height ?? this.item1Height,
      item2Height: item2Height ?? this.item2Height,
      item3Height: item3Height ?? this.item3Height,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        mainAxisAlignment,
        crossAxisAlignment,
        mainAxisSize,
        spacing,
        item1Height,
        item2Height,
        item3Height,
        showDebugBorders,
      ];
}
