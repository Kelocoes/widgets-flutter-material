import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'draggable_state.dart';

sealed class DraggableConfigEvent extends Equatable {
  const DraggableConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateAxis extends DraggableConfigEvent {
  final Axis? axis;
  const UpdateAxis(this.axis);

  @override
  List<Object?> get props => [axis];
}

class UpdateMaxSimultaneousDrags extends DraggableConfigEvent {
  final int maxSimultaneousDrags;
  const UpdateMaxSimultaneousDrags(this.maxSimultaneousDrags);

  @override
  List<Object?> get props => [maxSimultaneousDrags];
}

class UpdateFeedbackOpacity extends DraggableConfigEvent {
  final double feedbackOpacity;
  const UpdateFeedbackOpacity(this.feedbackOpacity);

  @override
  List<Object?> get props => [feedbackOpacity];
}

class UpdateDragAnchorStrategy extends DraggableConfigEvent {
  final DragAnchorStrategyType dragAnchorStrategy;
  const UpdateDragAnchorStrategy(this.dragAnchorStrategy);

  @override
  List<Object?> get props => [dragAnchorStrategy];
}

class ResetDraggableConfig extends DraggableConfigEvent {
  const ResetDraggableConfig();
}
