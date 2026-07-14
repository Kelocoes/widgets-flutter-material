import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ChipConfigState extends Equatable {
  final String label;
  final bool showAvatar;
  final Color avatarColor;
  final bool showDeleteIcon;
  final Color deleteIconColor;
  final Color backgroundColor;
  final double elevation;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;
  final double fontSize;
  final Color fontColor;

  const ChipConfigState({
    this.label = 'Flutter Docs',
    this.showAvatar = true,
    this.avatarColor = Colors.blue,
    this.showDeleteIcon = false,
    this.deleteIconColor = Colors.red,
    this.backgroundColor = const Color(0xFFE0E0E0),
    this.elevation = 0.0,
    this.borderRadius = 8.0,
    this.borderWidth = 1.0,
    this.borderColor = Colors.grey,
    this.fontSize = 14.0,
    this.fontColor = Colors.black87,
  });

  ChipConfigState copyWith({
    String? label,
    bool? showAvatar,
    Color? avatarColor,
    bool? showDeleteIcon,
    Color? deleteIconColor,
    Color? backgroundColor,
    double? elevation,
    double? borderRadius,
    double? borderWidth,
    Color? borderColor,
    double? fontSize,
    Color? fontColor,
  }) {
    return ChipConfigState(
      label: label ?? this.label,
      showAvatar: showAvatar ?? this.showAvatar,
      avatarColor: avatarColor ?? this.avatarColor,
      showDeleteIcon: showDeleteIcon ?? this.showDeleteIcon,
      deleteIconColor: deleteIconColor ?? this.deleteIconColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      elevation: elevation ?? this.elevation,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      fontSize: fontSize ?? this.fontSize,
      fontColor: fontColor ?? this.fontColor,
    );
  }

  @override
  List<Object?> get props => [
        label,
        showAvatar,
        avatarColor,
        showDeleteIcon,
        deleteIconColor,
        backgroundColor,
        elevation,
        borderRadius,
        borderWidth,
        borderColor,
        fontSize,
        fontColor,
      ];
}
