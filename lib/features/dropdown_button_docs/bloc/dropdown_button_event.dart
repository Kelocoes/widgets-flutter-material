import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class DropdownButtonConfigEvent extends Equatable {
  const DropdownButtonConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateValue extends DropdownButtonConfigEvent {
  final String value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsEnabled extends DropdownButtonConfigEvent {
  final bool value;
  const UpdateIsEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsExpanded extends DropdownButtonConfigEvent {
  final bool value;
  const UpdateIsExpanded(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsDense extends DropdownButtonConfigEvent {
  final bool value;
  const UpdateIsDense(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends DropdownButtonConfigEvent {
  final int value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconSize extends DropdownButtonConfigEvent {
  final double value;
  const UpdateIconSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconColor extends DropdownButtonConfigEvent {
  final Color? value;
  const UpdateIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDropdownColor extends DropdownButtonConfigEvent {
  final Color? value;
  const UpdateDropdownColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends DropdownButtonConfigEvent {
  final double? value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetDropdownButtonConfig extends DropdownButtonConfigEvent {
  const ResetDropdownButtonConfig();
}
