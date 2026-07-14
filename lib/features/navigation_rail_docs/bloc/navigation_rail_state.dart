import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NavigationRailConfigState extends Equatable {
  final int selectedIndex;
  final NavigationRailLabelType labelType;
  final bool extended;
  final double? elevation;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final double groupAlignment;
  final double? minWidth;
  final double? minExtendedWidth;

  const NavigationRailConfigState({
    this.selectedIndex = 0,
    this.labelType = NavigationRailLabelType.all,
    this.extended = false,
    this.elevation,
    this.backgroundColor,
    this.indicatorColor,
    this.groupAlignment = -1.0, // Top aligned by default
    this.minWidth,
    this.minExtendedWidth,
  });

  NavigationRailConfigState copyWith({
    int? selectedIndex,
    NavigationRailLabelType? labelType,
    bool? extended,
    double? elevation,
    Color? backgroundColor,
    Color? indicatorColor,
    double? groupAlignment,
    double? minWidth,
    double? minExtendedWidth,
    bool nullElevation = false,
    bool nullBackgroundColor = false,
    bool nullIndicatorColor = false,
    bool nullMinWidth = false,
    bool nullMinExtendedWidth = false,
  }) {
    return NavigationRailConfigState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      labelType: labelType ?? this.labelType,
      extended: extended ?? this.extended,
      elevation: nullElevation ? null : (elevation ?? this.elevation),
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      indicatorColor: nullIndicatorColor ? null : (indicatorColor ?? this.indicatorColor),
      groupAlignment: groupAlignment ?? this.groupAlignment,
      minWidth: nullMinWidth ? null : (minWidth ?? this.minWidth),
      minExtendedWidth: nullMinExtendedWidth ? null : (minExtendedWidth ?? this.minExtendedWidth),
    );
  }

  @override
  List<Object?> get props => [
        selectedIndex,
        labelType,
        extended,
        elevation,
        backgroundColor,
        indicatorColor,
        groupAlignment,
        minWidth,
        minExtendedWidth,
      ];
}
