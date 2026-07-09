import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class TextFieldConfigEvent extends Equatable {
  const TextFieldConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateLabelText extends TextFieldConfigEvent {
  final String value;
  const UpdateLabelText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHelperText extends TextFieldConfigEvent {
  final String value;
  const UpdateHelperText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHintText extends TextFieldConfigEvent {
  final String value;
  const UpdateHintText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderType extends TextFieldConfigEvent {
  final String value;
  const UpdateBorderType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateObscureText extends TextFieldConfigEvent {
  final bool value;
  const UpdateObscureText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateKeyboardType extends TextFieldConfigEvent {
  final String value;
  const UpdateKeyboardType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMaxLines extends TextFieldConfigEvent {
  final int value;
  const UpdateMaxLines(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEnabled extends TextFieldConfigEvent {
  final bool value;
  const UpdateEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFilled extends TextFieldConfigEvent {
  final bool value;
  const UpdateFilled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFillColor extends TextFieldConfigEvent {
  final Color? value;
  const UpdateFillColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetTextFieldConfig extends TextFieldConfigEvent {
  const ResetTextFieldConfig();
}
