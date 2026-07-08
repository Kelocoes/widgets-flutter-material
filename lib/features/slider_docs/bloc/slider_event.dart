import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SliderConfigEvent extends Equatable {
  const SliderConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateValue extends SliderConfigEvent {
  final double value;
  const UpdateValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMin extends SliderConfigEvent {
  final double value;
  const UpdateMin(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMax extends SliderConfigEvent {
  final double value;
  const UpdateMax(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDivisions extends SliderConfigEvent {
  final int? value;
  const UpdateDivisions(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveColor extends SliderConfigEvent {
  final Color? value;
  const UpdateActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateInactiveColor extends SliderConfigEvent {
  final Color? value;
  const UpdateInactiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLabel extends SliderConfigEvent {
  final String? value;
  const UpdateLabel(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsEnabled extends SliderConfigEvent {
  final bool value;
  const UpdateIsEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetSliderConfig extends SliderConfigEvent {
  const ResetSliderConfig();
}
