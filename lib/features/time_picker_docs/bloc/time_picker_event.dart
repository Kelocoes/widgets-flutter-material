import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class TimePickerConfigEvent extends Equatable {
  const TimePickerConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateHour extends TimePickerConfigEvent {
  final int value;
  const UpdateHour(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMinute extends TimePickerConfigEvent {
  final int value;
  const UpdateMinute(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEntryMode extends TimePickerConfigEvent {
  final TimePickerEntryMode value;
  const UpdateEntryMode(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHelpText extends TimePickerConfigEvent {
  final String value;
  const UpdateHelpText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCancelText extends TimePickerConfigEvent {
  final String value;
  const UpdateCancelText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateConfirmText extends TimePickerConfigEvent {
  final String value;
  const UpdateConfirmText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateOrientation extends TimePickerConfigEvent {
  final Orientation? value;
  const UpdateOrientation(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetTimePickerConfig extends TimePickerConfigEvent {
  const ResetTimePickerConfig();
}