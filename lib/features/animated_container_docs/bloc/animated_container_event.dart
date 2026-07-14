import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class AnimatedContainerConfigEvent extends Equatable {
  const AnimatedContainerConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateDurationMs extends AnimatedContainerConfigEvent {
  final int value;
  const UpdateDurationMs(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateCurveName extends AnimatedContainerConfigEvent {
  final String value;
  const UpdateCurveName(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateWidth extends AnimatedContainerConfigEvent {
  final double value;
  const UpdateWidth(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends AnimatedContainerConfigEvent {
  final double value;
  const UpdateHeight(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateColor extends AnimatedContainerConfigEvent {
  final Color value;
  const UpdateColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends AnimatedContainerConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderWidth extends AnimatedContainerConfigEvent {
  final double value;
  const UpdateBorderWidth(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderColor extends AnimatedContainerConfigEvent {
  final Color value;
  const UpdateBorderColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateAlignment extends AnimatedContainerConfigEvent {
  final Alignment value;
  const UpdateAlignment(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdatePadding extends AnimatedContainerConfigEvent {
  final double value;
  const UpdatePadding(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetAnimatedContainerConfig extends AnimatedContainerConfigEvent {
  const ResetAnimatedContainerConfig();
}
