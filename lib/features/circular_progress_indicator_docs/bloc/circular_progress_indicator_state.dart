import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CircularProgressIndicatorConfigState extends Equatable {
  final bool isIndeterminate;
  final double value;
  final double strokeWidth;
  final double strokeAlign;
  final StrokeCap strokeCap;
  final Color? valueColor;
  final Color? backgroundColor;

  const CircularProgressIndicatorConfigState({
    this.isIndeterminate = true,
    this.value = 0.5,
    this.strokeWidth = 4.0,
    this.strokeAlign = 0.0,
    this.strokeCap = StrokeCap.butt,
    this.valueColor,
    this.backgroundColor,
  });

  CircularProgressIndicatorConfigState copyWith({
    bool? isIndeterminate,
    double? value,
    double? strokeWidth,
    double? strokeAlign,
    StrokeCap? strokeCap,
    Color? valueColor,
    Color? backgroundColor,
    bool nullValueColor = false,
    bool nullBackgroundColor = false,
  }) {
    return CircularProgressIndicatorConfigState(
      isIndeterminate: isIndeterminate ?? this.isIndeterminate,
      value: value ?? this.value,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      strokeAlign: strokeAlign ?? this.strokeAlign,
      strokeCap: strokeCap ?? this.strokeCap,
      valueColor: nullValueColor ? null : (valueColor ?? this.valueColor),
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
    );
  }

  @override
  List<Object?> get props => [
        isIndeterminate,
        value,
        strokeWidth,
        strokeAlign,
        strokeCap,
        valueColor,
        backgroundColor,
      ];
}
