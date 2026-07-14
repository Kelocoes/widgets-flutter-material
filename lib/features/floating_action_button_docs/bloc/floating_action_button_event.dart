import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'floating_action_button_state.dart';

sealed class FloatingActionButtonConfigEvent extends Equatable {
  const FloatingActionButtonConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateFabType extends FloatingActionButtonConfigEvent {
  final FabType value;
  const UpdateFabType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTooltip extends FloatingActionButtonConfigEvent {
  final String value;
  const UpdateTooltip(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHasIcon extends FloatingActionButtonConfigEvent {
  const ToggleHasIcon();
}

class UpdateSelectedIcon extends FloatingActionButtonConfigEvent {
  final int value;
  const UpdateSelectedIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLabelText extends FloatingActionButtonConfigEvent {
  final String value;
  const UpdateLabelText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends FloatingActionButtonConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateForegroundColor extends FloatingActionButtonConfigEvent {
  final Color value;
  const UpdateForegroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends FloatingActionButtonConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShapeType extends FloatingActionButtonConfigEvent {
  final FabShapeType value;
  const UpdateShapeType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends FloatingActionButtonConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleIsEnabled extends FloatingActionButtonConfigEvent {
  const ToggleIsEnabled();
}

class ResetFloatingActionButtonConfig extends FloatingActionButtonConfigEvent {
  const ResetFloatingActionButtonConfig();
}
