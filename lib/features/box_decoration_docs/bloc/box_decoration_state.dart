import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class BoxDecorationConfigState extends Equatable {
  final Color color;
  final BoxShape shape;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;
  final BorderStyle borderStyle;
  final bool boxShadowEnabled;
  final double boxShadowBlurRadius;
  final double boxShadowSpreadRadius;
  final Color boxShadowColor;
  final double boxShadowOffsetX;
  final double boxShadowOffsetY;

  const BoxDecorationConfigState({
    this.color = Colors.blue,
    this.shape = BoxShape.rectangle,
    this.borderRadius = 16.0,
    this.borderWidth = 2.0,
    this.borderColor = Colors.white,
    this.borderStyle = BorderStyle.solid,
    this.boxShadowEnabled = false,
    this.boxShadowBlurRadius = 8.0,
    this.boxShadowSpreadRadius = 0.0,
    this.boxShadowColor = Colors.black54,
    this.boxShadowOffsetX = 0.0,
    this.boxShadowOffsetY = 4.0,
  });

  BoxDecorationConfigState copyWith({
    Color? color,
    BoxShape? shape,
    double? borderRadius,
    double? borderWidth,
    Color? borderColor,
    BorderStyle? borderStyle,
    bool? boxShadowEnabled,
    double? boxShadowBlurRadius,
    double? boxShadowSpreadRadius,
    Color? boxShadowColor,
    double? boxShadowOffsetX,
    double? boxShadowOffsetY,
  }) {
    return BoxDecorationConfigState(
      color: color ?? this.color,
      shape: shape ?? this.shape,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      borderStyle: borderStyle ?? this.borderStyle,
      boxShadowEnabled: boxShadowEnabled ?? this.boxShadowEnabled,
      boxShadowBlurRadius: boxShadowBlurRadius ?? this.boxShadowBlurRadius,
      boxShadowSpreadRadius: boxShadowSpreadRadius ?? this.boxShadowSpreadRadius,
      boxShadowColor: boxShadowColor ?? this.boxShadowColor,
      boxShadowOffsetX: boxShadowOffsetX ?? this.boxShadowOffsetX,
      boxShadowOffsetY: boxShadowOffsetY ?? this.boxShadowOffsetY,
    );
  }

  @override
  List<Object?> get props => [
        color,
        shape,
        borderRadius,
        borderWidth,
        borderColor,
        borderStyle,
        boxShadowEnabled,
        boxShadowBlurRadius,
        boxShadowSpreadRadius,
        boxShadowColor,
        boxShadowOffsetX,
        boxShadowOffsetY,
      ];
}
