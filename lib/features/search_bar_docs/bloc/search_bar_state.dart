import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SearchBarConfigState extends Equatable {
  final String hintText;
  final double elevation;
  final Color? backgroundColor;
  final bool showLeading;
  final bool showTrailing;
  final double paddingDouble;
  final String text;

  const SearchBarConfigState({
    this.hintText = 'Search...',
    this.elevation = 1.0,
    this.backgroundColor,
    this.showLeading = true,
    this.showTrailing = true,
    this.paddingDouble = 16.0,
    this.text = '',
  });

  SearchBarConfigState copyWith({
    String? hintText,
    double? elevation,
    Color? backgroundColor,
    bool nullBackgroundColor = false,
    bool? showLeading,
    bool? showTrailing,
    double? paddingDouble,
    String? text,
  }) {
    return SearchBarConfigState(
      hintText: hintText ?? this.hintText,
      elevation: elevation ?? this.elevation,
      backgroundColor: nullBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      showLeading: showLeading ?? this.showLeading,
      showTrailing: showTrailing ?? this.showTrailing,
      paddingDouble: paddingDouble ?? this.paddingDouble,
      text: text ?? this.text,
    );
  }

  @override
  List<Object?> get props => [
        hintText,
        elevation,
        backgroundColor,
        showLeading,
        showTrailing,
        paddingDouble,
        text,
      ];
}
