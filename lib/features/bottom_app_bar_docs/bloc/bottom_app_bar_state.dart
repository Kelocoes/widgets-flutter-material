import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class BottomAppBarConfigState extends Equatable {
  final Color? color;
  final double elevation;
  final double height;
  final Clip clipBehavior;
  final bool hasNotch;
  final double notchMargin;
  final bool showFab;

  const BottomAppBarConfigState({
    this.color,
    this.elevation = 3.0,
    this.height = 80.0,
    this.clipBehavior = Clip.none,
    this.hasNotch = true,
    this.notchMargin = 4.0,
    this.showFab = true,
  });

  BottomAppBarConfigState copyWith({
    Color? color,
    double? elevation,
    double? height,
    Clip? clipBehavior,
    bool? hasNotch,
    double? notchMargin,
    bool? showFab,
    bool nullColor = false,
  }) {
    return BottomAppBarConfigState(
      color: nullColor ? null : (color ?? this.color),
      elevation: elevation ?? this.elevation,
      height: height ?? this.height,
      clipBehavior: clipBehavior ?? this.clipBehavior,
      hasNotch: hasNotch ?? this.hasNotch,
      notchMargin: notchMargin ?? this.notchMargin,
      showFab: showFab ?? this.showFab,
    );
  }

  @override
  List<Object?> get props => [
        color,
        elevation,
        height,
        clipBehavior,
        hasNotch,
        notchMargin,
        showFab,
      ];
}
