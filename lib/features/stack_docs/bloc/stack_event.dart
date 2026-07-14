import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class StackConfigEvent extends Equatable {
  const StackConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateAlignment extends StackConfigEvent {
  final Alignment value;
  const UpdateAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFit extends StackConfigEvent {
  final StackFit value;
  const UpdateFit(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends StackConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePositionedTop extends StackConfigEvent {
  final double value;
  const UpdatePositionedTop(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePositionedLeft extends StackConfigEvent {
  final double value;
  const UpdatePositionedLeft(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePositionedWidth extends StackConfigEvent {
  final double value;
  const UpdatePositionedWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePositionedHeight extends StackConfigEvent {
  final double value;
  const UpdatePositionedHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleDebugBorders extends StackConfigEvent {
  const ToggleDebugBorders();
}

class ResetStackConfig extends StackConfigEvent {
  const ResetStackConfig();
}
