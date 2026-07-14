import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class BottomSheetConfigState extends Equatable {
  final bool enableDrag;
  final bool isDismissible;
  final bool showDragHandle;
  final bool useSafeArea;
  final Color? backgroundColor;
  final double elevation;

  const BottomSheetConfigState({
    this.enableDrag = true,
    this.isDismissible = true,
    this.showDragHandle = true,
    this.useSafeArea = false,
    this.backgroundColor,
    this.elevation = 1.0,
  });

  BottomSheetConfigState copyWith({
    bool? enableDrag,
    bool? isDismissible,
    bool? showDragHandle,
    bool? useSafeArea,
    Color? backgroundColor,
    bool nullBackgroundColor = false,
    double? elevation,
  }) {
    return BottomSheetConfigState(
      enableDrag: enableDrag ?? this.enableDrag,
      isDismissible: isDismissible ?? this.isDismissible,
      showDragHandle: showDragHandle ?? this.showDragHandle,
      useSafeArea: useSafeArea ?? this.useSafeArea,
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      elevation: elevation ?? this.elevation,
    );
  }

  @override
  List<Object?> get props => [
        enableDrag,
        isDismissible,
        showDragHandle,
        useSafeArea,
        backgroundColor,
        elevation,
      ];
}
