import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ColumnConfigState extends Equatable {
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final double spacing;
  final double item1Width;
  final double item2Width;
  final double item3Width;
  final bool showDebugBorders;

  const ColumnConfigState({
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.spacing = 8.0,
    this.item1Width = 60.0,
    this.item2Width = 100.0,
    this.item3Width = 80.0,
    this.showDebugBorders = true,
  });

  ColumnConfigState copyWith({
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisSize? mainAxisSize,
    double? spacing,
    double? item1Width,
    double? item2Width,
    double? item3Width,
    bool? showDebugBorders,
  }) {
    return ColumnConfigState(
      mainAxisAlignment: mainAxisAlignment ?? this.mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment ?? this.crossAxisAlignment,
      mainAxisSize: mainAxisSize ?? this.mainAxisSize,
      spacing: spacing ?? this.spacing,
      item1Width: item1Width ?? this.item1Width,
      item2Width: item2Width ?? this.item2Width,
      item3Width: item3Width ?? this.item3Width,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        mainAxisAlignment,
        crossAxisAlignment,
        mainAxisSize,
        spacing,
        item1Width,
        item2Width,
        item3Width,
        showDebugBorders,
      ];
}
