import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NavigationBarConfigState extends Equatable {
  final int selectedIndex;
  final NavigationDestinationLabelBehavior labelBehavior;
  final double? height;
  final double? elevation;
  final Color? backgroundColor;
  final Color? indicatorColor;

  const NavigationBarConfigState({
    this.selectedIndex = 0,
    this.labelBehavior = NavigationDestinationLabelBehavior.alwaysShow,
    this.height,
    this.elevation,
    this.backgroundColor,
    this.indicatorColor,
  });

  NavigationBarConfigState copyWith({
    int? selectedIndex,
    NavigationDestinationLabelBehavior? labelBehavior,
    double? height,
    double? elevation,
    Color? backgroundColor,
    Color? indicatorColor,
    bool nullHeight = false,
    bool nullElevation = false,
    bool nullBackgroundColor = false,
    bool nullIndicatorColor = false,
  }) {
    return NavigationBarConfigState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      labelBehavior: labelBehavior ?? this.labelBehavior,
      height: nullHeight ? null : (height ?? this.height),
      elevation: nullElevation ? null : (elevation ?? this.elevation),
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      indicatorColor: nullIndicatorColor ? null : (indicatorColor ?? this.indicatorColor),
    );
  }

  @override
  List<Object?> get props => [
        selectedIndex,
        labelBehavior,
        height,
        elevation,
        backgroundColor,
        indicatorColor,
      ];
}
