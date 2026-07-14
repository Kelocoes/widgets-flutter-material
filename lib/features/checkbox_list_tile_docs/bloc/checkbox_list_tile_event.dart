import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class CheckboxListTileConfigEvent extends Equatable {
  const CheckboxListTileConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateValue extends CheckboxListTileConfigEvent {
  final bool? value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTristate extends CheckboxListTileConfigEvent {
  final bool value;
  const UpdateTristate(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTitle extends CheckboxListTileConfigEvent {
  final String value;
  const UpdateTitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSubtitle extends CheckboxListTileConfigEvent {
  final String value;
  const UpdateSubtitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveColor extends CheckboxListTileConfigEvent {
  final Color? value;
  const UpdateActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCheckColor extends CheckboxListTileConfigEvent {
  final Color? value;
  const UpdateCheckColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTileColor extends CheckboxListTileConfigEvent {
  final Color? value;
  const UpdateTileColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelectedTileColor extends CheckboxListTileConfigEvent {
  final Color? value;
  const UpdateSelectedTileColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelected extends CheckboxListTileConfigEvent {
  final bool value;
  const UpdateSelected(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEnabled extends CheckboxListTileConfigEvent {
  final bool value;
  const UpdateEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateControlAffinity extends CheckboxListTileConfigEvent {
  final ListTileControlAffinity value;
  const UpdateControlAffinity(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAutofocus extends CheckboxListTileConfigEvent {
  final bool value;
  const UpdateAutofocus(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetCheckboxListTileConfig extends CheckboxListTileConfigEvent {
  const ResetCheckboxListTileConfig();
}
