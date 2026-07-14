import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum DragAnchorStrategyType {
  child,
  pointer,
}

class DraggableConfigState extends Equatable {
  final Axis? axis;
  final int maxSimultaneousDrags;
  final double feedbackOpacity;
  final DragAnchorStrategyType dragAnchorStrategy;

  const DraggableConfigState({
    this.axis,
    this.maxSimultaneousDrags = 1,
    this.feedbackOpacity = 0.7,
    this.dragAnchorStrategy = DragAnchorStrategyType.child,
  });

  DraggableConfigState copyWith({
    Axis? axis,
    bool nullAxis = false,
    int? maxSimultaneousDrags,
    double? feedbackOpacity,
    DragAnchorStrategyType? dragAnchorStrategy,
  }) {
    return DraggableConfigState(
      axis: nullAxis ? null : (axis ?? this.axis),
      maxSimultaneousDrags: maxSimultaneousDrags ?? this.maxSimultaneousDrags,
      feedbackOpacity: feedbackOpacity ?? this.feedbackOpacity,
      dragAnchorStrategy: dragAnchorStrategy ?? this.dragAnchorStrategy,
    );
  }

  @override
  List<Object?> get props => [
        axis,
        maxSimultaneousDrags,
        feedbackOpacity,
        dragAnchorStrategy,
      ];
}
