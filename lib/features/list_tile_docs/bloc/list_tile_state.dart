import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ListTileConfigState extends Equatable {
  final bool isThreeLine;
  final bool dense;
  final bool enabled;
  final bool selected;
  final Color tileColor;
  final Color selectedTileColor;
  final Color textColor;
  final Color iconColor;
  final Color selectedColor;
  final double horizontalTitleGap;
  final double minVerticalPadding;
  final double minLeadingWidth;
  final ListTileTitleAlignment titleAlignment;
  final double borderRadius;
  final bool showDebugBorders;

  const ListTileConfigState({
    this.isThreeLine = false,
    this.dense = false,
    this.enabled = true,
    this.selected = false,
    this.tileColor = Colors.transparent,
    this.selectedTileColor = Colors.transparent,
    this.textColor = Colors.black87,
    this.iconColor = Colors.grey,
    this.selectedColor = Colors.blue,
    this.horizontalTitleGap = 16.0,
    this.minVerticalPadding = 4.0,
    this.minLeadingWidth = 40.0,
    this.titleAlignment = ListTileTitleAlignment.threeLine,
    this.borderRadius = 0.0,
    this.showDebugBorders = false,
  });

  ListTileConfigState copyWith({
    bool? isThreeLine,
    bool? dense,
    bool? enabled,
    bool? selected,
    Color? tileColor,
    Color? selectedTileColor,
    Color? textColor,
    Color? iconColor,
    Color? selectedColor,
    double? horizontalTitleGap,
    double? minVerticalPadding,
    double? minLeadingWidth,
    ListTileTitleAlignment? titleAlignment,
    double? borderRadius,
    bool? showDebugBorders,
  }) {
    return ListTileConfigState(
      isThreeLine: isThreeLine ?? this.isThreeLine,
      dense: dense ?? this.dense,
      enabled: enabled ?? this.enabled,
      selected: selected ?? this.selected,
      tileColor: tileColor ?? this.tileColor,
      selectedTileColor: selectedTileColor ?? this.selectedTileColor,
      textColor: textColor ?? this.textColor,
      iconColor: iconColor ?? this.iconColor,
      selectedColor: selectedColor ?? this.selectedColor,
      horizontalTitleGap: horizontalTitleGap ?? this.horizontalTitleGap,
      minVerticalPadding: minVerticalPadding ?? this.minVerticalPadding,
      minLeadingWidth: minLeadingWidth ?? this.minLeadingWidth,
      titleAlignment: titleAlignment ?? this.titleAlignment,
      borderRadius: borderRadius ?? this.borderRadius,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        isThreeLine,
        dense,
        enabled,
        selected,
        tileColor,
        selectedTileColor,
        textColor,
        iconColor,
        selectedColor,
        horizontalTitleGap,
        minVerticalPadding,
        minLeadingWidth,
        titleAlignment,
        borderRadius,
        showDebugBorders,
      ];
}
