import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ContainerConfigEvent extends Equatable {
  const ContainerConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateWidth extends ContainerConfigEvent {
  final double value;
  const UpdateWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends ContainerConfigEvent {
  final double value;
  const UpdateHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends ContainerConfigEvent {
  final Color value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends ContainerConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingAll extends ContainerConfigEvent {
  final double value;
  const UpdatePaddingAll(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMarginAll extends ContainerConfigEvent {
  final double value;
  const UpdateMarginAll(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAlignment extends ContainerConfigEvent {
  final Alignment value;
  const UpdateAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleShowChild extends ContainerConfigEvent {
  const ToggleShowChild();
}

class ResetContainerConfig extends ContainerConfigEvent {
  const ResetContainerConfig();
}

class ToggleDebugBorders extends ContainerConfigEvent {
  const ToggleDebugBorders();
}
