import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class AlertDialogConfigEvent extends Equatable {
  const AlertDialogConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateTitle extends AlertDialogConfigEvent {
  final String value;
  const UpdateTitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateContent extends AlertDialogConfigEvent {
  final String value;
  const UpdateContent(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends AlertDialogConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends AlertDialogConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateScrollable extends AlertDialogConfigEvent {
  final bool value;
  const UpdateScrollable(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowIcon extends AlertDialogConfigEvent {
  final bool value;
  const UpdateShowIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconColor extends AlertDialogConfigEvent {
  final Color? value;
  const UpdateIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetAlertDialogConfig extends AlertDialogConfigEvent {
  const ResetAlertDialogConfig();
}
