import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class LinearProgressIndicatorConfigState extends Equatable {
  final bool isIndeterminate;
  final double value;
  final double minHeight;
  final double borderRadius;
  final Color? valueColor;
  final Color? backgroundColor;

  const LinearProgressIndicatorConfigState({
    this.isIndeterminate = true,
    this.value = 0.5,
    this.minHeight = 4.0,
    this.borderRadius = 0.0,
    this.valueColor,
    this.backgroundColor,
  });

  LinearProgressIndicatorConfigState copyWith({
    bool? isIndeterminate,
    double? value,
    double? minHeight,
    double? borderRadius,
    Color? valueColor,
    Color? backgroundColor,
    bool nullValueColor = false,
    bool nullBackgroundColor = false,
  }) {
    return LinearProgressIndicatorConfigState(
      isIndeterminate: isIndeterminate ?? this.isIndeterminate,
      value: value ?? this.value,
      minHeight: minHeight ?? this.minHeight,
      borderRadius: borderRadius ?? this.borderRadius,
      valueColor: nullValueColor ? null : (valueColor ?? this.valueColor),
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
    );
  }

  @override
  List<Object?> get props => [
        isIndeterminate,
        value,
        minHeight,
        borderRadius,
        valueColor,
        backgroundColor,
      ];
}