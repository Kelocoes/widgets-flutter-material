import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class GridViewConfigState extends Equatable {
  final int crossAxisCount;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final double childAspectRatio;
  final Axis scrollDirection;
  final bool reverse;
  final bool showDebugBorders;

  const GridViewConfigState({
    this.crossAxisCount = 2,
    this.mainAxisSpacing = 8.0,
    this.crossAxisSpacing = 8.0,
    this.childAspectRatio = 1.0,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.showDebugBorders = false,
  });

  GridViewConfigState copyWith({
    int? crossAxisCount,
    double? mainAxisSpacing,
    double? crossAxisSpacing,
    double? childAspectRatio,
    Axis? scrollDirection,
    bool? reverse,
    bool? showDebugBorders,
  }) {
    return GridViewConfigState(
      crossAxisCount: crossAxisCount ?? this.crossAxisCount,
      mainAxisSpacing: mainAxisSpacing ?? this.mainAxisSpacing,
      crossAxisSpacing: crossAxisSpacing ?? this.crossAxisSpacing,
      childAspectRatio: childAspectRatio ?? this.childAspectRatio,
      scrollDirection: scrollDirection ?? this.scrollDirection,
      reverse: reverse ?? this.reverse,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        crossAxisCount,
        mainAxisSpacing,
        crossAxisSpacing,
        childAspectRatio,
        scrollDirection,
        reverse,
        showDebugBorders,
      ];
}
