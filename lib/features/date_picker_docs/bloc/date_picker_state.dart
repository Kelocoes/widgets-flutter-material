import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class DatePickerConfigState extends Equatable {
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final DatePickerMode initialCalendarMode;
  final DateTime selectedDate;
  final DatePickerEntryMode entryMode;

  DatePickerConfigState({
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    this.initialCalendarMode = DatePickerMode.day,
    DateTime? selectedDate,
    this.entryMode = DatePickerEntryMode.calendar,
  })  : initialDate = initialDate ?? DateTime(2026, 7, 14),
        firstDate = firstDate ?? DateTime(2020, 1, 1),
        lastDate = lastDate ?? DateTime(2030, 12, 31),
        selectedDate = selectedDate ?? DateTime(2026, 7, 14);

  DatePickerConfigState copyWith({
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    DatePickerMode? initialCalendarMode,
    DateTime? selectedDate,
    DatePickerEntryMode? entryMode,
  }) {
    return DatePickerConfigState(
      initialDate: initialDate ?? this.initialDate,
      firstDate: firstDate ?? this.firstDate,
      lastDate: lastDate ?? this.lastDate,
      initialCalendarMode: initialCalendarMode ?? this.initialCalendarMode,
      selectedDate: selectedDate ?? this.selectedDate,
      entryMode: entryMode ?? this.entryMode,
    );
  }

  @override
  List<Object?> get props => [
        initialDate,
        firstDate,
        lastDate,
        initialCalendarMode,
        selectedDate,
        entryMode,
      ];
}
