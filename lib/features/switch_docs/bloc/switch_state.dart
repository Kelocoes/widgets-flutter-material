import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SwitchConfigState extends Equatable {
  final bool value;
  final bool isEnabled;
  final Color? activeColor;
  final Color? activeTrackColor;
  final Color? inactiveThumbColor;
  final Color? inactiveTrackColor;

  const SwitchConfigState({
    this.value = false,
    this.isEnabled = true,
    this.activeColor,
    this.activeTrackColor,
    this.inactiveThumbColor,
    this.inactiveTrackColor,
  });

  SwitchConfigState copyWith({
    bool? value,
    bool? isEnabled,
    Color? activeColor,
    Color? activeTrackColor,
    Color? inactiveThumbColor,
    Color? inactiveTrackColor,
    bool nullActiveColor = false,
    bool nullActiveTrackColor = false,
    bool nullInactiveThumbColor = false,
    bool nullInactiveTrackColor = false,
  }) {
    return SwitchConfigState(
      value: value ?? this.value,
      isEnabled: isEnabled ?? this.isEnabled,
      activeColor: nullActiveColor ? null : (activeColor ?? this.activeColor),
      activeTrackColor: nullActiveTrackColor ? null : (activeTrackColor ?? this.activeTrackColor),
      inactiveThumbColor: nullInactiveThumbColor ? null : (inactiveThumbColor ?? this.inactiveThumbColor),
      inactiveTrackColor: nullInactiveTrackColor ? null : (inactiveTrackColor ?? this.inactiveTrackColor),
    );
  }

  @override
  List<Object?> get props => [
        value,
        isEnabled,
        activeColor,
        activeTrackColor,
        inactiveThumbColor,
        inactiveTrackColor,
      ];
}
