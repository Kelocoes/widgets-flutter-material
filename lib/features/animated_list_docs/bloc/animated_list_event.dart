import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class AnimatedListConfigEvent extends Equatable {
  const AnimatedListConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateScrollDirection extends AnimatedListConfigEvent {
  final Axis scrollDirection;
  const UpdateScrollDirection(this.scrollDirection);

  @override
  List<Object?> get props => [scrollDirection];
}

class UpdateReverse extends AnimatedListConfigEvent {
  final bool reverse;
  const UpdateReverse(this.reverse);

  @override
  List<Object?> get props => [reverse];
}

class UpdateAnimationDuration extends AnimatedListConfigEvent {
  final int animationDurationMs;
  const UpdateAnimationDuration(this.animationDurationMs);

  @override
  List<Object?> get props => [animationDurationMs];
}

class ResetAnimatedListConfig extends AnimatedListConfigEvent {
  const ResetAnimatedListConfig();
}
