import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CheckboxConfigState extends Equatable {
  final bool? value;
  final Color? activeColor;
  final Color? checkColor;
  final bool tristate;
  final bool autofocus;

  const CheckboxConfigState({
    this.value = false,
    this.activeColor,
    this.checkColor,
    this.tristate = false,
    this.autofocus = false,
  });

  CheckboxConfigState copyWith({
    bool? value,
    Color? activeColor,
    Color? checkColor,
    bool? tristate,
    bool? autofocus,
    bool nullValue = false,
    bool nullActiveColor = false,
    bool nullCheckColor = false,
  }) {
    final newTristate = tristate ?? this.tristate;
    final newRawValue = nullValue ? null : (value ?? this.value);
    final newValue = newTristate ? newRawValue : (newRawValue ?? false);

    return CheckboxConfigState(
      value: newValue,
      activeColor: nullActiveColor ? null : (activeColor ?? this.activeColor),
      checkColor: nullCheckColor ? null : (checkColor ?? this.checkColor),
      tristate: newTristate,
      autofocus: autofocus ?? this.autofocus,
    );
  }

  @override
  List<Object?> get props => [
        value,
        activeColor,
        checkColor,
        tristate,
        autofocus,
      ];
}
