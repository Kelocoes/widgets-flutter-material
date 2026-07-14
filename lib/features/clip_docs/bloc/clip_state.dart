import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum ClipType { rrect, oval }

class ClipConfigState extends Equatable {
  final ClipType clipType;
  final double borderRadius;
  final Clip clipBehavior;

  const ClipConfigState({
    this.clipType = ClipType.rrect,
    this.borderRadius = 16.0,
    this.clipBehavior = Clip.antiAlias,
  });

  ClipConfigState copyWith({
    ClipType? clipType,
    double? borderRadius,
    Clip? clipBehavior,
  }) {
    return ClipConfigState(
      clipType: clipType ?? this.clipType,
      borderRadius: borderRadius ?? this.borderRadius,
      clipBehavior: clipBehavior ?? this.clipBehavior,
    );
  }

  @override
  List<Object?> get props => [clipType, borderRadius, clipBehavior];
}
