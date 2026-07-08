import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'button_state.dart';

sealed class ButtonConfigEvent extends Equatable {
  const ButtonConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateButtonType extends ButtonConfigEvent {
  final ButtonType value;
  const UpdateButtonType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLabelText extends ButtonConfigEvent {
  final String value;
  const UpdateLabelText(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleEnabled extends ButtonConfigEvent {
  const ToggleEnabled();
}

class UpdateBackgroundColor extends ButtonConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateForegroundColor extends ButtonConfigEvent {
  final Color value;
  const UpdateForegroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends ButtonConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends ButtonConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHasIcon extends ButtonConfigEvent {
  const ToggleHasIcon();
}

class UpdateSelectedIcon extends ButtonConfigEvent {
  final int value;
  const UpdateSelectedIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetButtonConfig extends ButtonConfigEvent {
  const ResetButtonConfig();
}
