import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SwitchConfigEvent extends Equatable {
  const SwitchConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateValue extends SwitchConfigEvent {
  final bool value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsEnabled extends SwitchConfigEvent {
  final bool value;
  const UpdateIsEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveColor extends SwitchConfigEvent {
  final Color? value;
  const UpdateActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveTrackColor extends SwitchConfigEvent {
  final Color? value;
  const UpdateActiveTrackColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateInactiveThumbColor extends SwitchConfigEvent {
  final Color? value;
  const UpdateInactiveThumbColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateInactiveTrackColor extends SwitchConfigEvent {
  final Color? value;
  const UpdateInactiveTrackColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetSwitchConfig extends SwitchConfigEvent {
  const ResetSwitchConfig();
}
