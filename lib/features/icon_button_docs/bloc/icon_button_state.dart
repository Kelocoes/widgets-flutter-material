import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class IconButtonConfigState extends Equatable {
  final String selectedIcon;
  final double iconSize;
  final bool hasCustomColor;
  final Color iconColor;
  final bool isEnabled;
  final String tooltip;
  final String buttonType;

  const IconButtonConfigState({
    this.selectedIcon = 'favorite',
    this.iconSize = 24.0,
    this.hasCustomColor = false,
    this.iconColor = Colors.blue,
    this.isEnabled = true,
    this.tooltip = '',
    this.buttonType = 'Standard',
  });

  IconButtonConfigState copyWith({
    String? selectedIcon,
    double? iconSize,
    bool? hasCustomColor,
    Color? iconColor,
    bool? isEnabled,
    String? tooltip,
    String? buttonType,
  }) {
    return IconButtonConfigState(
      selectedIcon: selectedIcon ?? this.selectedIcon,
      iconSize: iconSize ?? this.iconSize,
      hasCustomColor: hasCustomColor ?? this.hasCustomColor,
      iconColor: iconColor ?? this.iconColor,
      isEnabled: isEnabled ?? this.isEnabled,
      tooltip: tooltip ?? this.tooltip,
      buttonType: buttonType ?? this.buttonType,
    );
  }

  @override
  List<Object?> get props => [
        selectedIcon,
        iconSize,
        hasCustomColor,
        iconColor,
        isEnabled,
        tooltip,
        buttonType,
      ];
}
