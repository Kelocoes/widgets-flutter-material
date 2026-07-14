import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class FormConfigState extends Equatable {
  final AutovalidateMode autovalidateMode;
  final bool obscureText;
  final int? maxLength;
  final bool filled;
  final bool outlineBorder;

  const FormConfigState({
    this.autovalidateMode = AutovalidateMode.disabled,
    this.obscureText = false,
    this.maxLength,
    this.filled = true,
    this.outlineBorder = true,
  });

  FormConfigState copyWith({
    AutovalidateMode? autovalidateMode,
    bool? obscureText,
    int? maxLength,
    bool nullMaxLength = false,
    bool? filled,
    bool? outlineBorder,
  }) {
    return FormConfigState(
      autovalidateMode: autovalidateMode ?? this.autovalidateMode,
      obscureText: obscureText ?? this.obscureText,
      maxLength: nullMaxLength ? null : (maxLength ?? this.maxLength),
      filled: filled ?? this.filled,
      outlineBorder: outlineBorder ?? this.outlineBorder,
    );
  }

  @override
  List<Object?> get props => [
        autovalidateMode,
        obscureText,
        maxLength,
        filled,
        outlineBorder,
      ];
}
