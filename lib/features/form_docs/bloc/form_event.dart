import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class FormConfigEvent extends Equatable {
  const FormConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateAutovalidateMode extends FormConfigEvent {
  final AutovalidateMode autovalidateMode;
  const UpdateAutovalidateMode(this.autovalidateMode);

  @override
  List<Object?> get props => [autovalidateMode];
}

class UpdateObscureText extends FormConfigEvent {
  final bool obscureText;
  const UpdateObscureText(this.obscureText);

  @override
  List<Object?> get props => [obscureText];
}

class UpdateMaxLength extends FormConfigEvent {
  final int? maxLength;
  const UpdateMaxLength(this.maxLength);

  @override
  List<Object?> get props => [maxLength];
}

class UpdateFilled extends FormConfigEvent {
  final bool filled;
  const UpdateFilled(this.filled);

  @override
  List<Object?> get props => [filled];
}

class UpdateOutlineBorder extends FormConfigEvent {
  final bool outlineBorder;
  const UpdateOutlineBorder(this.outlineBorder);

  @override
  List<Object?> get props => [outlineBorder];
}

class ResetFormConfig extends FormConfigEvent {
  const ResetFormConfig();
}
