import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class TextConfigEvent extends Equatable {
  const TextConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateText extends TextConfigEvent {
  final String value;
  const UpdateText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFontSize extends TextConfigEvent {
  final double value;
  const UpdateFontSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFontWeight extends TextConfigEvent {
  final FontWeight value;
  const UpdateFontWeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends TextConfigEvent {
  final Color value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleItalic extends TextConfigEvent {
  const ToggleItalic();
}

class UpdateTextAlign extends TextConfigEvent {
  final TextAlign value;
  const UpdateTextAlign(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateOverflow extends TextConfigEvent {
  final TextOverflow value;
  const UpdateOverflow(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMaxLines extends TextConfigEvent {
  final int value;
  const UpdateMaxLines(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHasMaxLines extends TextConfigEvent {
  const ToggleHasMaxLines();
}

class UpdateLetterSpacing extends TextConfigEvent {
  final double value;
  const UpdateLetterSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDecoration extends TextConfigEvent {
  final TextDecoration value;
  const UpdateDecoration(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetTextConfig extends TextConfigEvent {
  const ResetTextConfig();
}
