import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NavigationDrawerConfigState extends Equatable {
  final int selectedIndex;
  final double elevation;
  final Color? backgroundColor;
  final Color? shadowColor;
  final Color? surfaceTintColor;
  final Clip clipBehavior;
  final bool showDrawer;

  const NavigationDrawerConfigState({
    this.selectedIndex = 0,
    this.elevation = 1.0,
    this.backgroundColor,
    this.shadowColor,
    this.surfaceTintColor,
    this.clipBehavior = Clip.none,
    this.showDrawer = true,
  });

  NavigationDrawerConfigState copyWith({
    int? selectedIndex,
    double? elevation,
    Color? backgroundColor,
    Color? shadowColor,
    Color? surfaceTintColor,
    Clip? clipBehavior,
    bool? showDrawer,
    bool nullBackgroundColor = false,
    bool nullShadowColor = false,
    bool nullSurfaceTintColor = false,
  }) {
    return NavigationDrawerConfigState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      elevation: elevation ?? this.elevation,
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      shadowColor: nullShadowColor ? null : (shadowColor ?? this.shadowColor),
      surfaceTintColor: nullSurfaceTintColor ? null : (surfaceTintColor ?? this.surfaceTintColor),
      clipBehavior: clipBehavior ?? this.clipBehavior,
      showDrawer: showDrawer ?? this.showDrawer,
    );
  }

  @override
  List<Object?> get props => [
        selectedIndex,
        elevation,
        backgroundColor,
        shadowColor,
        surfaceTintColor,
        clipBehavior,
        showDrawer,
      ];
}
