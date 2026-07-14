import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ExpansionTileConfigState extends Equatable {
  final String title;
  final String subtitle;
  final bool initiallyExpanded;
  final double childrenPadding;
  final double tilePadding;
  final ListTileControlAffinity controlAffinity;
  final Color backgroundColor;
  final Color collapsedBackgroundColor;
  final Color? textColor;
  final Color? collapsedTextColor;
  final Color? iconColor;
  final Color? collapsedIconColor;
  final bool showDebugBorders;

  const ExpansionTileConfigState({
    this.title = 'Expansion Tile',
    this.subtitle = 'Tap to expand or collapse',
    this.initiallyExpanded = false,
    this.childrenPadding = 16.0,
    this.tilePadding = 16.0,
    this.controlAffinity = ListTileControlAffinity.trailing,
    this.backgroundColor = Colors.transparent,
    this.collapsedBackgroundColor = Colors.transparent,
    this.textColor,
    this.collapsedTextColor,
    this.iconColor,
    this.collapsedIconColor,
    this.showDebugBorders = false,
  });

  ExpansionTileConfigState copyWith({
    String? title,
    String? subtitle,
    bool? initiallyExpanded,
    double? childrenPadding,
    double? tilePadding,
    ListTileControlAffinity? controlAffinity,
    Color? backgroundColor,
    Color? collapsedBackgroundColor,
    Color? textColor,
    bool clearTextColor = false,
    Color? collapsedTextColor,
    bool clearCollapsedTextColor = false,
    Color? iconColor,
    bool clearIconColor = false,
    Color? collapsedIconColor,
    bool clearCollapsedIconColor = false,
    bool? showDebugBorders,
  }) {
    return ExpansionTileConfigState(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      initiallyExpanded: initiallyExpanded ?? this.initiallyExpanded,
      childrenPadding: childrenPadding ?? this.childrenPadding,
      tilePadding: tilePadding ?? this.tilePadding,
      controlAffinity: controlAffinity ?? this.controlAffinity,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      collapsedBackgroundColor: collapsedBackgroundColor ?? this.collapsedBackgroundColor,
      textColor: clearTextColor ? null : (textColor ?? this.textColor),
      collapsedTextColor: clearCollapsedTextColor ? null : (collapsedTextColor ?? this.collapsedTextColor),
      iconColor: clearIconColor ? null : (iconColor ?? this.iconColor),
      collapsedIconColor: clearCollapsedIconColor ? null : (collapsedIconColor ?? this.collapsedIconColor),
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        title,
        subtitle,
        initiallyExpanded,
        childrenPadding,
        tilePadding,
        controlAffinity,
        backgroundColor,
        collapsedBackgroundColor,
        textColor,
        collapsedTextColor,
        iconColor,
        collapsedIconColor,
        showDebugBorders,
      ];
}