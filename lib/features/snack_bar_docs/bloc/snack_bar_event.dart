import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SnackBarConfigEvent extends Equatable {
  const SnackBarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateMessage extends SnackBarConfigEvent {
  final String value;
  const UpdateMessage(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActionLabel extends SnackBarConfigEvent {
  final String value;
  const UpdateActionLabel(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBehavior extends SnackBarConfigEvent {
  final SnackBarBehavior value;
  const UpdateBehavior(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends SnackBarConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowCloseIcon extends SnackBarConfigEvent {
  final bool value;
  const UpdateShowCloseIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCloseIconColor extends SnackBarConfigEvent {
  final Color? value;
  const UpdateCloseIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDurationSeconds extends SnackBarConfigEvent {
  final double value;
  const UpdateDurationSeconds(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetSnackBarConfig extends SnackBarConfigEvent {
  const ResetSnackBarConfig();
}
