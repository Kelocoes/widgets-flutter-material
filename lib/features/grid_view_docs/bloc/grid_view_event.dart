import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class GridViewConfigEvent extends Equatable {
  const GridViewConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateCrossAxisCount extends GridViewConfigEvent {
  final int value;
  const UpdateCrossAxisCount(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMainAxisSpacing extends GridViewConfigEvent {
  final double value;
  const UpdateMainAxisSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCrossAxisSpacing extends GridViewConfigEvent {
  final double value;
  const UpdateCrossAxisSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildAspectRatio extends GridViewConfigEvent {
  final double value;
  const UpdateChildAspectRatio(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateScrollDirection extends GridViewConfigEvent {
  final Axis value;
  const UpdateScrollDirection(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateReverse extends GridViewConfigEvent {
  final bool value;
  const UpdateReverse(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDebugBorders extends GridViewConfigEvent {
  final bool value;
  const UpdateShowDebugBorders(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetGridViewConfig extends GridViewConfigEvent {
  const ResetGridViewConfig();
}
