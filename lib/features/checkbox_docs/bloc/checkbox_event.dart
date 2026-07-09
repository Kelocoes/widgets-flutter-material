import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class CheckboxConfigEvent extends Equatable {
  const CheckboxConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateValue extends CheckboxConfigEvent {
  final bool? value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveColor extends CheckboxConfigEvent {
  final Color? value;
  const UpdateActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCheckColor extends CheckboxConfigEvent {
  final Color? value;
  const UpdateCheckColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTristate extends CheckboxConfigEvent {
  final bool value;
  const UpdateTristate(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAutofocus extends CheckboxConfigEvent {
  final bool value;
  const UpdateAutofocus(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetCheckboxConfig extends CheckboxConfigEvent {
  const ResetCheckboxConfig();
}
