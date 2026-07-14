import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SimpleDialogConfigState extends Equatable {
  final String title;
  final double elevation;
  final Color? backgroundColor;
  final Color? shadowColor;
  final Color? surfaceTintColor;
  final Clip clipBehavior;
  final bool barrierDismissible;
  final String selectedOption;

  const SimpleDialogConfigState({
    this.title = 'Select Account',
    this.elevation = 6.0,
    this.backgroundColor,
    this.shadowColor,
    this.surfaceTintColor,
    this.clipBehavior = Clip.none,
    this.barrierDismissible = true,
    this.selectedOption = '',
  });

  SimpleDialogConfigState copyWith({
    String? title,
    double? elevation,
    Color? backgroundColor,
    Color? shadowColor,
    Color? surfaceTintColor,
    Clip? clipBehavior,
    bool? barrierDismissible,
    String? selectedOption,
    bool nullBackgroundColor = false,
    bool nullShadowColor = false,
    bool nullSurfaceTintColor = false,
  }) {
    return SimpleDialogConfigState(
      title: title ?? this.title,
      elevation: elevation ?? this.elevation,
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      shadowColor: nullShadowColor ? null : (shadowColor ?? this.shadowColor),
      surfaceTintColor: nullSurfaceTintColor ? null : (surfaceTintColor ?? this.surfaceTintColor),
      clipBehavior: clipBehavior ?? this.clipBehavior,
      barrierDismissible: barrierDismissible ?? this.barrierDismissible,
      selectedOption: selectedOption ?? this.selectedOption,
    );
  }

  @override
  List<Object?> get props => [
        title,
        elevation,
        backgroundColor,
        shadowColor,
        surfaceTintColor,
        clipBehavior,
        barrierDismissible,
        selectedOption,
      ];
}
