import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SliderConfigState extends Equatable {
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final Color? activeColor;
  final Color? inactiveColor;
  final String? label;
  final bool isEnabled;

  const SliderConfigState({
    this.value = 50.0,
    this.min = 0.0,
    this.max = 100.0,
    this.divisions,
    this.activeColor,
    this.inactiveColor,
    this.label,
    this.isEnabled = true,
  });

  SliderConfigState copyWith({
    double? value,
    double? min,
    double? max,
    int? divisions,
    Color? activeColor,
    Color? inactiveColor,
    String? label,
    bool? isEnabled,
    bool nullDivisions = false,
    bool nullActiveColor = false,
    bool nullInactiveColor = false,
    bool nullLabel = false,
  }) {
    final resolvedMin = min ?? this.min;
    final resolvedMax = max ?? this.max;
    // Keep value within boundaries
    final resolvedValue = (value ?? this.value).clamp(resolvedMin, resolvedMax);

    return SliderConfigState(
      value: resolvedValue,
      min: resolvedMin,
      max: resolvedMax,
      divisions: nullDivisions ? null : (divisions ?? this.divisions),
      activeColor: nullActiveColor ? null : (activeColor ?? this.activeColor),
      inactiveColor: nullInactiveColor ? null : (inactiveColor ?? this.inactiveColor),
      label: nullLabel ? null : (label ?? this.label),
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  List<Object?> get props => [
        value,
        min,
        max,
        divisions,
        activeColor,
        inactiveColor,
        label,
        isEnabled,
      ];
}
