import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class BottomAppBarConfigEvent extends Equatable {
  const BottomAppBarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateColor extends BottomAppBarConfigEvent {
  final Color? value;
  const UpdateColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends BottomAppBarConfigEvent {
  final double value;
  const UpdateElevation(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends BottomAppBarConfigEvent {
  final double value;
  const UpdateHeight(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends BottomAppBarConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateHasNotch extends BottomAppBarConfigEvent {
  final bool value;
  const UpdateHasNotch(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateNotchMargin extends BottomAppBarConfigEvent {
  final double value;
  const UpdateNotchMargin(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShowFab extends BottomAppBarConfigEvent {
  final bool value;
  const UpdateShowFab(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetBottomAppBarConfig extends BottomAppBarConfigEvent {
  const ResetBottomAppBarConfig();
}
