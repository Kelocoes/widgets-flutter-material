import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class DrawerConfigState extends Equatable {
  final double elevation;
  final Color backgroundColor;
  final Color shadowColor;
  final Color surfaceTintColor;
  final double width;
  final double borderRadius;
  final Clip clipBehavior;
  final bool showDrawer;

  const DrawerConfigState({
    this.elevation = 1.0,
    this.backgroundColor = Colors.white,
    this.shadowColor = Colors.transparent,
    this.surfaceTintColor = Colors.transparent,
    this.width = 304.0,
    this.borderRadius = 16.0,
    this.clipBehavior = Clip.none,
    this.showDrawer = true,
  });

  DrawerConfigState copyWith({
    double? elevation,
    Color? backgroundColor,
    Color? shadowColor,
    Color? surfaceTintColor,
    double? width,
    double? borderRadius,
    Clip? clipBehavior,
    bool? showDrawer,
  }) {
    return DrawerConfigState(
      elevation: elevation ?? this.elevation,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      shadowColor: shadowColor ?? this.shadowColor,
      surfaceTintColor: surfaceTintColor ?? this.surfaceTintColor,
      width: width ?? this.width,
      borderRadius: borderRadius ?? this.borderRadius,
      clipBehavior: clipBehavior ?? this.clipBehavior,
      showDrawer: showDrawer ?? this.showDrawer,
    );
  }

  @override
  List<Object?> get props => [
        elevation,
        backgroundColor,
        shadowColor,
        surfaceTintColor,
        width,
        borderRadius,
        clipBehavior,
        showDrawer,
      ];
}
