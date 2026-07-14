import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SimpleDialogConfigEvent extends Equatable {
  const SimpleDialogConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateTitle extends SimpleDialogConfigEvent {
  final String value;
  const UpdateTitle(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends SimpleDialogConfigEvent {
  final double value;
  const UpdateElevation(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends SimpleDialogConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShadowColor extends SimpleDialogConfigEvent {
  final Color? value;
  const UpdateShadowColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateSurfaceTintColor extends SimpleDialogConfigEvent {
  final Color? value;
  const UpdateSurfaceTintColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends SimpleDialogConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBarrierDismissible extends SimpleDialogConfigEvent {
  final bool value;
  const UpdateBarrierDismissible(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateSelectedOption extends SimpleDialogConfigEvent {
  final String value;
  const UpdateSelectedOption(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetSimpleDialogConfig extends SimpleDialogConfigEvent {
  const ResetSimpleDialogConfig();
}
