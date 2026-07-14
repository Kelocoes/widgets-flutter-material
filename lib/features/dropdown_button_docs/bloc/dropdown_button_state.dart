import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class DropdownButtonConfigState extends Equatable {
  final String value;
  final bool isEnabled;
  final bool isExpanded;
  final bool isDense;
  final int elevation;
  final double iconSize;
  final Color? iconColor;
  final Color? dropdownColor;
  final double? borderRadius;

  const DropdownButtonConfigState({
    this.value = 'One',
    this.isEnabled = true,
    this.isExpanded = false,
    this.isDense = false,
    this.elevation = 8,
    this.iconSize = 24.0,
    this.iconColor,
    this.dropdownColor,
    this.borderRadius,
  });

  DropdownButtonConfigState copyWith({
    String? value,
    bool? isEnabled,
    bool? isExpanded,
    bool? isDense,
    int? elevation,
    double? iconSize,
    Color? iconColor,
    Color? dropdownColor,
    double? borderRadius,
    bool nullIconColor = false,
    bool nullDropdownColor = false,
    bool nullBorderRadius = false,
  }) {
    return DropdownButtonConfigState(
      value: value ?? this.value,
      isEnabled: isEnabled ?? this.isEnabled,
      isExpanded: isExpanded ?? this.isExpanded,
      isDense: isDense ?? this.isDense,
      elevation: elevation ?? this.elevation,
      iconSize: iconSize ?? this.iconSize,
      iconColor: nullIconColor ? null : (iconColor ?? this.iconColor),
      dropdownColor: nullDropdownColor ? null : (dropdownColor ?? this.dropdownColor),
      borderRadius: nullBorderRadius ? null : (borderRadius ?? this.borderRadius),
    );
  }

  @override
  List<Object?> get props => [
        value,
        isEnabled,
        isExpanded,
        isDense,
        elevation,
        iconSize,
        iconColor,
        dropdownColor,
        borderRadius,
      ];
}
