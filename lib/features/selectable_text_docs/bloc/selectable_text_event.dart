import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SelectableTextConfigEvent extends Equatable {
  const SelectableTextConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateText extends SelectableTextConfigEvent {
  final String value;
  const UpdateText(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShowCursor extends SelectableTextConfigEvent {
  final bool value;
  const UpdateShowCursor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateCursorWidth extends SelectableTextConfigEvent {
  final double value;
  const UpdateCursorWidth(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateCursorHeight extends SelectableTextConfigEvent {
  final double? value;
  const UpdateCursorHeight(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateCursorColor extends SelectableTextConfigEvent {
  final Color? value;
  const UpdateCursorColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateFontSize extends SelectableTextConfigEvent {
  final double value;
  const UpdateFontSize(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateFontWeight extends SelectableTextConfigEvent {
  final FontWeight value;
  const UpdateFontWeight(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateFontStyle extends SelectableTextConfigEvent {
  final FontStyle value;
  const UpdateFontStyle(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateTextColor extends SelectableTextConfigEvent {
  final Color? value;
  const UpdateTextColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateTextAlign extends SelectableTextConfigEvent {
  final TextAlign value;
  const UpdateTextAlign(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateMaxLines extends SelectableTextConfigEvent {
  final int? value;
  const UpdateMaxLines(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetSelectableTextConfig extends SelectableTextConfigEvent {
  const ResetSelectableTextConfig();
}
