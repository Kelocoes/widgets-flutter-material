import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TooltipConfigState extends Equatable {
  final String message;
  final bool preferBelow;
  final double verticalOffset;
  final double height;
  final TooltipTriggerMode triggerMode;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final double fontSize;

  const TooltipConfigState({
    this.message = 'This is a tooltip',
    this.preferBelow = true,
    this.verticalOffset = 24.0,
    this.height = 32.0,
    this.triggerMode = TooltipTriggerMode.longPress,
    this.backgroundColor = const Color(0xFF212121), // Colors.grey.shade900
    this.textColor = Colors.white,
    this.borderRadius = 4.0,
    this.fontSize = 14.0,
  });

  TooltipConfigState copyWith({
    String? message,
    bool? preferBelow,
    double? verticalOffset,
    double? height,
    TooltipTriggerMode? triggerMode,
    Color? backgroundColor,
    Color? textColor,
    double? borderRadius,
    double? fontSize,
  }) {
    return TooltipConfigState(
      message: message ?? this.message,
      preferBelow: preferBelow ?? this.preferBelow,
      verticalOffset: verticalOffset ?? this.verticalOffset,
      height: height ?? this.height,
      triggerMode: triggerMode ?? this.triggerMode,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      borderRadius: borderRadius ?? this.borderRadius,
      fontSize: fontSize ?? this.fontSize,
    );
  }

  @override
  List<Object?> get props => [
        message,
        preferBelow,
        verticalOffset,
        height,
        triggerMode,
        backgroundColor,
        textColor,
        borderRadius,
        fontSize,
      ];
}
