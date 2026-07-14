import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AnimatedListConfigState extends Equatable {
  final Axis scrollDirection;
  final bool reverse;
  final int animationDurationMs;

  const AnimatedListConfigState({
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.animationDurationMs = 300,
  });

  AnimatedListConfigState copyWith({
    Axis? scrollDirection,
    bool? reverse,
    int? animationDurationMs,
  }) {
    return AnimatedListConfigState(
      scrollDirection: scrollDirection ?? this.scrollDirection,
      reverse: reverse ?? this.reverse,
      animationDurationMs: animationDurationMs ?? this.animationDurationMs,
    );
  }

  @override
  List<Object?> get props => [
        scrollDirection,
        reverse,
        animationDurationMs,
      ];
}
