import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TimePickerConfigState extends Equatable {
  final int hour;
  final int minute;
  final TimePickerEntryMode entryMode;
  final String helpText;
  final String cancelText;
  final String confirmText;
  final Orientation? orientation;

  const TimePickerConfigState({
    this.hour = 12,
    this.minute = 0,
    this.entryMode = TimePickerEntryMode.dial,
    this.helpText = '',
    this.cancelText = '',
    this.confirmText = '',
    this.orientation,
  });

  TimeOfDay get selectedTime => TimeOfDay(hour: hour, minute: minute);

  TimePickerConfigState copyWith({
    int? hour,
    int? minute,
    TimePickerEntryMode? entryMode,
    String? helpText,
    String? cancelText,
    String? confirmText,
    Orientation? orientation,
    bool nullOrientation = false,
  }) {
    return TimePickerConfigState(
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      entryMode: entryMode ?? this.entryMode,
      helpText: helpText ?? this.helpText,
      cancelText: cancelText ?? this.cancelText,
      confirmText: confirmText ?? this.confirmText,
      orientation: nullOrientation ? null : (orientation ?? this.orientation),
    );
  }

  @override
  List<Object?> get props => [
        hour,
        minute,
        entryMode,
        helpText,
        cancelText,
        confirmText,
        orientation,
      ];
}