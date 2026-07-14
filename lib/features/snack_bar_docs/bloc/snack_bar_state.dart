import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SnackBarConfigState extends Equatable {
  final String message;
  final String actionLabel;
  final SnackBarBehavior behavior;
  final Color? backgroundColor;
  final bool showCloseIcon;
  final Color? closeIconColor;
  final double durationSeconds;

  const SnackBarConfigState({
    this.message = 'This is a SnackBar message',
    this.actionLabel = '',
    this.behavior = SnackBarBehavior.fixed,
    this.backgroundColor,
    this.showCloseIcon = false,
    this.closeIconColor,
    this.durationSeconds = 4.0,
  });

  SnackBarConfigState copyWith({
    String? message,
    String? actionLabel,
    SnackBarBehavior? behavior,
    Color? backgroundColor,
    bool nullBackgroundColor = false,
    bool? showCloseIcon,
    Color? closeIconColor,
    bool nullCloseIconColor = false,
    double? durationSeconds,
  }) {
    return SnackBarConfigState(
      message: message ?? this.message,
      actionLabel: actionLabel ?? this.actionLabel,
      behavior: behavior ?? this.behavior,
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      showCloseIcon: showCloseIcon ?? this.showCloseIcon,
      closeIconColor: nullCloseIconColor ? null : (closeIconColor ?? this.closeIconColor),
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }

  @override
  List<Object?> get props => [
        message,
        actionLabel,
        behavior,
        backgroundColor,
        showCloseIcon,
        closeIconColor,
        durationSeconds,
      ];
}
