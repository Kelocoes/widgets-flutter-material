import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppBarConfigState extends Equatable {
  final String title;
  final bool centerTitle;
  final double elevation;
  final double toolbarHeight;
  final double titleSpacing;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color shadowColor;
  final bool showLeading;
  final bool showActions;

  const AppBarConfigState({
    this.title = 'App Bar',
    this.centerTitle = false,
    this.elevation = 0.0,
    this.toolbarHeight = 56.0,
    this.titleSpacing = 16.0,
    this.backgroundColor = Colors.blue,
    this.foregroundColor = Colors.white,
    this.shadowColor = Colors.transparent,
    this.showLeading = true,
    this.showActions = true,
  });

  AppBarConfigState copyWith({
    String? title,
    bool? centerTitle,
    double? elevation,
    double? toolbarHeight,
    double? titleSpacing,
    Color? backgroundColor,
    Color? foregroundColor,
    Color? shadowColor,
    bool? showLeading,
    bool? showActions,
  }) {
    return AppBarConfigState(
      title: title ?? this.title,
      centerTitle: centerTitle ?? this.centerTitle,
      elevation: elevation ?? this.elevation,
      toolbarHeight: toolbarHeight ?? this.toolbarHeight,
      titleSpacing: titleSpacing ?? this.titleSpacing,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      shadowColor: shadowColor ?? this.shadowColor,
      showLeading: showLeading ?? this.showLeading,
      showActions: showActions ?? this.showActions,
    );
  }

  @override
  List<Object?> get props => [
        title,
        centerTitle,
        elevation,
        toolbarHeight,
        titleSpacing,
        backgroundColor,
        foregroundColor,
        shadowColor,
        showLeading,
        showActions,
      ];
}