import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class TooltipConfigEvent extends Equatable {
  const TooltipConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateMessage extends TooltipConfigEvent {
  final String value;
  const UpdateMessage(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePreferBelow extends TooltipConfigEvent {
  final bool value;
  const UpdatePreferBelow(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateVerticalOffset extends TooltipConfigEvent {
  final double value;
  const UpdateVerticalOffset(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends TooltipConfigEvent {
  final double value;
  const UpdateHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTriggerMode extends TooltipConfigEvent {
  final TooltipTriggerMode value;
  const UpdateTriggerMode(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends TooltipConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTextColor extends TooltipConfigEvent {
  final Color value;
  const UpdateTextColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends TooltipConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFontSize extends TooltipConfigEvent {
  final double value;
  const UpdateFontSize(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetTooltipConfig extends TooltipConfigEvent {
  const ResetTooltipConfig();
}
