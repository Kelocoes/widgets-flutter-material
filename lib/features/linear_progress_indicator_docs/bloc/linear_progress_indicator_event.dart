import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class LinearProgressIndicatorConfigEvent extends Equatable {
  const LinearProgressIndicatorConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateIsIndeterminate extends LinearProgressIndicatorConfigEvent {
  final bool value;
  const UpdateIsIndeterminate(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateValue extends LinearProgressIndicatorConfigEvent {
  final double value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMinHeight extends LinearProgressIndicatorConfigEvent {
  final double value;
  const UpdateMinHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends LinearProgressIndicatorConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateValueColor extends LinearProgressIndicatorConfigEvent {
  final Color? value;
  const UpdateValueColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends LinearProgressIndicatorConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetLinearProgressIndicatorConfig extends LinearProgressIndicatorConfigEvent {
  const ResetLinearProgressIndicatorConfig();
}