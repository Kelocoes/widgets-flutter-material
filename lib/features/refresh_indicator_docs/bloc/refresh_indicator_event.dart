import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class RefreshIndicatorConfigEvent extends Equatable {
  const RefreshIndicatorConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateColor extends RefreshIndicatorConfigEvent {
  final Color? color;
  const UpdateColor(this.color);

  @override
  List<Object?> get props => [color];
}

class UpdateBackgroundColor extends RefreshIndicatorConfigEvent {
  final Color? backgroundColor;
  const UpdateBackgroundColor(this.backgroundColor);

  @override
  List<Object?> get props => [backgroundColor];
}

class UpdateStrokeWidth extends RefreshIndicatorConfigEvent {
  final double strokeWidth;
  const UpdateStrokeWidth(this.strokeWidth);

  @override
  List<Object?> get props => [strokeWidth];
}

class UpdateDisplacement extends RefreshIndicatorConfigEvent {
  final double displacement;
  const UpdateDisplacement(this.displacement);

  @override
  List<Object?> get props => [displacement];
}

class UpdateEdgeOffset extends RefreshIndicatorConfigEvent {
  final double edgeOffset;
  const UpdateEdgeOffset(this.edgeOffset);

  @override
  List<Object?> get props => [edgeOffset];
}

class UpdateTriggerMode extends RefreshIndicatorConfigEvent {
  final RefreshIndicatorTriggerMode triggerMode;
  const UpdateTriggerMode(this.triggerMode);

  @override
  List<Object?> get props => [triggerMode];
}

class ResetRefreshIndicatorConfig extends RefreshIndicatorConfigEvent {
  const ResetRefreshIndicatorConfig();
}
