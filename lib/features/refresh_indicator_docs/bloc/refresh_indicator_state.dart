import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class RefreshIndicatorConfigState extends Equatable {
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final double displacement;
  final double edgeOffset;
  final RefreshIndicatorTriggerMode triggerMode;

  const RefreshIndicatorConfigState({
    this.color,
    this.backgroundColor,
    this.strokeWidth = 2.0,
    this.displacement = 40.0,
    this.edgeOffset = 0.0,
    this.triggerMode = RefreshIndicatorTriggerMode.onEdge,
  });

  RefreshIndicatorConfigState copyWith({
    Color? color,
    Color? backgroundColor,
    double? strokeWidth,
    double? displacement,
    double? edgeOffset,
    RefreshIndicatorTriggerMode? triggerMode,
    bool nullColor = false,
    bool nullBackgroundColor = false,
  }) {
    return RefreshIndicatorConfigState(
      color: nullColor ? null : (color ?? this.color),
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      strokeWidth: strokeWidth ?? this.strokeWidth,
      displacement: displacement ?? this.displacement,
      edgeOffset: edgeOffset ?? this.edgeOffset,
      triggerMode: triggerMode ?? this.triggerMode,
    );
  }

  @override
  List<Object?> get props => [
        color,
        backgroundColor,
        strokeWidth,
        displacement,
        edgeOffset,
        triggerMode,
      ];
}
