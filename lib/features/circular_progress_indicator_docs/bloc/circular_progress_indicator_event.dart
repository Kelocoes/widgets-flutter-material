import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class CircularProgressIndicatorConfigEvent extends Equatable {
  const CircularProgressIndicatorConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateIsIndeterminate extends CircularProgressIndicatorConfigEvent {
  final bool value;
  const UpdateIsIndeterminate(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateValue extends CircularProgressIndicatorConfigEvent {
  final double value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStrokeWidth extends CircularProgressIndicatorConfigEvent {
  final double value;
  const UpdateStrokeWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStrokeAlign extends CircularProgressIndicatorConfigEvent {
  final double value;
  const UpdateStrokeAlign(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStrokeCap extends CircularProgressIndicatorConfigEvent {
  final StrokeCap value;
  const UpdateStrokeCap(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateValueColor extends CircularProgressIndicatorConfigEvent {
  final Color? value;
  const UpdateValueColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends CircularProgressIndicatorConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetCircularProgressIndicatorConfig extends CircularProgressIndicatorConfigEvent {
  const ResetCircularProgressIndicatorConfig();
}
