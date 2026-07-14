import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class DatePickerConfigEvent extends Equatable {
  const DatePickerConfigEvent();
  @override
  List<Object?> get props => [];
}

class UpdateInitialCalendarMode extends DatePickerConfigEvent {
  final DatePickerMode value;
  const UpdateInitialCalendarMode(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateSelectedDate extends DatePickerConfigEvent {
  final DateTime value;
  const UpdateSelectedDate(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateEntryMode extends DatePickerConfigEvent {
  final DatePickerEntryMode value;
  const UpdateEntryMode(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetDatePickerConfig extends DatePickerConfigEvent {
  const ResetDatePickerConfig();
}
