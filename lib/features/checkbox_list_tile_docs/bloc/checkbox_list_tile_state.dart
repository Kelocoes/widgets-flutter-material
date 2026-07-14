import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CheckboxListTileConfigState extends Equatable {
  final bool? value;
  final bool tristate;
  final String title;
  final String subtitle;
  final Color? activeColor;
  final Color? checkColor;
  final Color? tileColor;
  final Color? selectedTileColor;
  final bool selected;
  final bool enabled;
  final ListTileControlAffinity controlAffinity;
  final bool autofocus;

  const CheckboxListTileConfigState({
    this.value = false,
    this.tristate = false,
    this.title = 'Checkbox List Tile',
    this.subtitle = 'Tap to check/uncheck',
    this.activeColor,
    this.checkColor,
    this.tileColor,
    this.selectedTileColor,
    this.selected = false,
    this.enabled = true,
    this.controlAffinity = ListTileControlAffinity.platform,
    this.autofocus = false,
  });

  CheckboxListTileConfigState copyWith({
    bool? value,
    bool? tristate,
    String? title,
    String? subtitle,
    Color? activeColor,
    Color? checkColor,
    Color? tileColor,
    Color? selectedTileColor,
    bool? selected,
    bool? enabled,
    ListTileControlAffinity? controlAffinity,
    bool? autofocus,
    bool nullValue = false,
    bool nullActiveColor = false,
    bool nullCheckColor = false,
    bool nullTileColor = false,
    bool nullSelectedTileColor = false,
  }) {
    final newTristate = tristate ?? this.tristate;
    final newRawValue = nullValue ? null : (value ?? this.value);
    final newValue = newTristate ? newRawValue : (newRawValue ?? false);

    return CheckboxListTileConfigState(
      value: newValue,
      tristate: newTristate,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      activeColor: nullActiveColor ? null : (activeColor ?? this.activeColor),
      checkColor: nullCheckColor ? null : (checkColor ?? this.checkColor),
      tileColor: nullTileColor ? null : (tileColor ?? this.tileColor),
      selectedTileColor: nullSelectedTileColor ? null : (selectedTileColor ?? this.selectedTileColor),
      selected: selected ?? this.selected,
      enabled: enabled ?? this.enabled,
      controlAffinity: controlAffinity ?? this.controlAffinity,
      autofocus: autofocus ?? this.autofocus,
    );
  }

  @override
  List<Object?> get props => [
        value,
        tristate,
        title,
        subtitle,
        activeColor,
        checkColor,
        tileColor,
        selectedTileColor,
        selected,
        enabled,
        controlAffinity,
        autofocus,
      ];
}
