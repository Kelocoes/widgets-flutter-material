import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class BadgeConfigState extends Equatable {
  final String label;
  final bool isLabelVisible;
  final Color backgroundColor;
  final Color textColor;
  final double largeSize;
  final double smallSize;
  final Alignment alignment;
  final double offsetX;
  final double offsetY;
  final IconData childIcon;
  final double childIconSize;

  const BadgeConfigState({
    this.label = '3',
    this.isLabelVisible = true,
    this.backgroundColor = Colors.red,
    this.textColor = Colors.white,
    this.largeSize = 16.0,
    this.smallSize = 6.0,
    this.alignment = Alignment.topRight,
    this.offsetX = 0.0,
    this.offsetY = 0.0,
    this.childIcon = Icons.notifications,
    this.childIconSize = 40.0,
  });

  BadgeConfigState copyWith({
    String? label,
    bool? isLabelVisible,
    Color? backgroundColor,
    Color? textColor,
    double? largeSize,
    double? smallSize,
    Alignment? alignment,
    double? offsetX,
    double? offsetY,
    IconData? childIcon,
    double? childIconSize,
  }) {
    return BadgeConfigState(
      label: label ?? this.label,
      isLabelVisible: isLabelVisible ?? this.isLabelVisible,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      largeSize: largeSize ?? this.largeSize,
      smallSize: smallSize ?? this.smallSize,
      alignment: alignment ?? this.alignment,
      offsetX: offsetX ?? this.offsetX,
      offsetY: offsetY ?? this.offsetY,
      childIcon: childIcon ?? this.childIcon,
      childIconSize: childIconSize ?? this.childIconSize,
    );
  }

  @override
  List<Object?> get props => [
        label,
        isLabelVisible,
        backgroundColor,
        textColor,
        largeSize,
        smallSize,
        alignment,
        offsetX,
        offsetY,
        childIcon,
        childIconSize,
      ];
}
