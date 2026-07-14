import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CardConfigState extends Equatable {
  final double elevation;
  final Color shadowColor;
  final Color color;
  final Clip clipBehavior;
  final double marginAll;
  final double borderRadius;
  final bool showActions;
  final String action1Label;
  final String action2Label;

  const CardConfigState({
    this.elevation = 4.0,
    this.shadowColor = Colors.black,
    this.color = Colors.white,
    this.clipBehavior = Clip.none,
    this.marginAll = 16.0,
    this.borderRadius = 12.0,
    this.showActions = true,
    this.action1Label = 'Action 1',
    this.action2Label = 'Action 2',
  });

  CardConfigState copyWith({
    double? elevation,
    Color? shadowColor,
    Color? color,
    Clip? clipBehavior,
    double? marginAll,
    double? borderRadius,
    bool? showActions,
    String? action1Label,
    String? action2Label,
  }) {
    return CardConfigState(
      elevation: elevation ?? this.elevation,
      shadowColor: shadowColor ?? this.shadowColor,
      color: color ?? this.color,
      clipBehavior: clipBehavior ?? this.clipBehavior,
      marginAll: marginAll ?? this.marginAll,
      borderRadius: borderRadius ?? this.borderRadius,
      showActions: showActions ?? this.showActions,
      action1Label: action1Label ?? this.action1Label,
      action2Label: action2Label ?? this.action2Label,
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
        showActions,
        action1Label,
        action2Label,
      ];
}
