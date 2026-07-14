import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class RangeSliderConfigState extends Equatable {
  final double startValue;
  final double endValue;
  final double min;
  final double max;
  final int? divisions;
  final bool isEnabled;
  final bool useLabels;
  final bool hasActiveColor;
  final Color activeColor;
  final bool hasInactiveColor;
  final Color inactiveColor;

  const RangeSliderConfigState({
    this.startValue = 20.0,
    this.endValue = 80.0,
    this.min = 0.0,
    this.max = 100.0,
    this.divisions,
    this.isEnabled = true,
    this.useLabels = false,
    this.hasActiveColor = false,
    this.activeColor = Colors.blue,
    this.hasInactiveColor = false,
    this.inactiveColor = const Color(0x4D9E9E9E),
  });

  RangeSliderConfigState copyWith({
    double? startValue,
    double? endValue,
    double? min,
    double? max,
    int? Function()? divisions,
    bool? isEnabled,
    bool? useLabels,
    bool? hasActiveColor,
    Color? activeColor,
    bool? hasInactiveColor,
    Color? inactiveColor,
  }) {
    return RangeSliderConfigState(
      startValue: startValue ?? this.startValue,
      endValue: endValue ?? this.endValue,
      min: min ?? this.min,
      max: max ?? this.max,
      divisions: divisions != null ? divisions() : this.divisions,
      isEnabled: isEnabled ?? this.isEnabled,
      useLabels: useLabels ?? this.useLabels,
      hasActiveColor: hasActiveColor ?? this.hasActiveColor,
      activeColor: activeColor ?? this.activeColor,
      hasInactiveColor: hasInactiveColor ?? this.hasInactiveColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
    );
  }

  @override
  List<Object?> get props => [
        startValue,
        endValue,
        min,
        max,
        divisions,
        isEnabled,
        useLabels,
        hasActiveColor,
        activeColor,
        hasInactiveColor,
        inactiveColor,
      ];
}
