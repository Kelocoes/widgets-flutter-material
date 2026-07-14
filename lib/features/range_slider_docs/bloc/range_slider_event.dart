import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class RangeSliderConfigEvent extends Equatable {
  const RangeSliderConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateStartValue extends RangeSliderConfigEvent {
  final double value;
  const UpdateStartValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEndValue extends RangeSliderConfigEvent {
  final double value;
  const UpdateEndValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMin extends RangeSliderConfigEvent {
  final double value;
  const UpdateMin(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMax extends RangeSliderConfigEvent {
  final double value;
  const UpdateMax(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDivisions extends RangeSliderConfigEvent {
  final int? value;
  const UpdateDivisions(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsEnabled extends RangeSliderConfigEvent {
  final bool value;
  const UpdateIsEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateUseLabels extends RangeSliderConfigEvent {
  final bool value;
  const UpdateUseLabels(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHasActiveColor extends RangeSliderConfigEvent {
  final bool value;
  const UpdateHasActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveColor extends RangeSliderConfigEvent {
  final Color value;
  const UpdateActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHasInactiveColor extends RangeSliderConfigEvent {
  final bool value;
  const UpdateHasInactiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateInactiveColor extends RangeSliderConfigEvent {
  final Color value;
  const UpdateInactiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetRangeSliderConfig extends RangeSliderConfigEvent {
  const ResetRangeSliderConfig();
}
