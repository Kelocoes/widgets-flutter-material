import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AlertDialogConfigState extends Equatable {
  final String title;
  final String content;
  final Color? backgroundColor;
  final double elevation;
  final bool scrollable;
  final bool showIcon;
  final Color? iconColor;

  const AlertDialogConfigState({
    this.title = 'Discard draft?',
    this.content = 'Are you sure you want to discard your draft? This cannot be undone.',
    this.backgroundColor,
    this.elevation = 6.0,
    this.scrollable = false,
    this.showIcon = false,
    this.iconColor,
  });

  AlertDialogConfigState copyWith({
    String? title,
    String? content,
    Color? backgroundColor,
    bool nullBackgroundColor = false,
    double? elevation,
    bool? scrollable,
    bool? showIcon,
    Color? iconColor,
    bool nullIconColor = false,
  }) {
    return AlertDialogConfigState(
      title: title ?? this.title,
      content: content ?? this.content,
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      elevation: elevation ?? this.elevation,
      scrollable: scrollable ?? this.scrollable,
      showIcon: showIcon ?? this.showIcon,
      iconColor: nullIconColor ? null : (iconColor ?? this.iconColor),
    );
  }

  @override
  List<Object?> get props => [
        title,
        content,
        backgroundColor,
        elevation,
        scrollable,
        showIcon,
        iconColor,
      ];
}
