import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CardConfigState extends Equatable {
  final double elevation;
  final Color shadowColor;
  final Color color;
  final Clip clipBehavior;
  final double marginAll;
  final double borderRadius;

  const CardConfigState({
    this.elevation = 4.0,
    this.shadowColor = Colors.black,
    this.color = Colors.white,
    this.clipBehavior = Clip.none,
    this.marginAll = 16.0,
    this.borderRadius = 12.0,
  });

  CardConfigState copyWith({
    double? elevation,
    Color? shadowColor,
    Color? color,
    Clip? clipBehavior,
    double? marginAll,
    double? borderRadius,
  }) {
    return CardConfigState(
      elevation: elevation ?? this.elevation,
      shadowColor: shadowColor ?? this.shadowColor,
      color: color ?? this.color,
      clipBehavior: clipBehavior ?? this.clipBehavior,
      marginAll: marginAll ?? this.marginAll,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  List<Object?> get props => [
        elevation,
        shadowColor,
        color,
        clipBehavior,
        marginAll,
        borderRadius,
      ];
}
