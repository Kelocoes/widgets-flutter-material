import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class RadioConfigState extends Equatable {
  final String groupValue;
  final bool isEnabled;
  final Color? activeColor;
  final bool toggleable;
  final MaterialTapTargetSize materialTapTargetSize;
  final double? splashRadius;
  final Color? fillColor;

  const RadioConfigState({
    this.groupValue = 'A',
    this.isEnabled = true,
    this.activeColor,
    this.toggleable = false,
    this.materialTapTargetSize = MaterialTapTargetSize.padded,
    this.splashRadius,
    this.fillColor,
  });

  RadioConfigState copyWith({
    String? groupValue,
    bool? isEnabled,
    Color? activeColor,
    bool? toggleable,
    MaterialTapTargetSize? materialTapTargetSize,
    double? splashRadius,
    Color? fillColor,
    bool nullActiveColor = false,
    bool nullSplashRadius = false,
    bool nullFillColor = false,
  }) {
    return RadioConfigState(
      groupValue: groupValue ?? this.groupValue,
      isEnabled: isEnabled ?? this.isEnabled,
      activeColor: nullActiveColor ? null : (activeColor ?? this.activeColor),
      toggleable: toggleable ?? this.toggleable,
      materialTapTargetSize: materialTapTargetSize ?? this.materialTapTargetSize,
      splashRadius: nullSplashRadius ? null : (splashRadius ?? this.splashRadius),
      fillColor: nullFillColor ? null : (fillColor ?? this.fillColor),
    );
  }

  @override
  List<Object?> get props => [
        groupValue,
        isEnabled,
        activeColor,
        toggleable,
        materialTapTargetSize,
        splashRadius,
        fillColor,
      ];
}
