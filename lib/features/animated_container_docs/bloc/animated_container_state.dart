import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AnimatedContainerConfigState extends Equatable {
  final int durationMs;
  final String curveName;
  final double width;
  final double height;
  final Color color;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;
  final Alignment alignment;
  final double padding;

  const AnimatedContainerConfigState({
    this.durationMs = 500,
    this.curveName = 'linear',
    this.width = 150.0,
    this.height = 150.0,
    this.color = Colors.blue,
    this.borderRadius = 8.0,
    this.borderWidth = 0.0,
    this.borderColor = Colors.black,
    this.alignment = Alignment.center,
    this.padding = 0.0,
  });

  AnimatedContainerConfigState copyWith({
    int? durationMs,
    String? curveName,
    double? width,
    double? height,
    Color? color,
    double? borderRadius,
    double? borderWidth,
    Color? borderColor,
    Alignment? alignment,
    double? padding,
  }) {
    return AnimatedContainerConfigState(
      durationMs: durationMs ?? this.durationMs,
      curveName: curveName ?? this.curveName,
      width: width ?? this.width,
      height: height ?? this.height,
      color: color ?? this.color,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      alignment: alignment ?? this.alignment,
      padding: padding ?? this.padding,
    );
  }

  @override
  List<Object?> get props => [
        durationMs,
        curveName,
        width,
        height,
        color,
        borderRadius,
        borderWidth,
        borderColor,
        alignment,
        padding,
      ];
}
