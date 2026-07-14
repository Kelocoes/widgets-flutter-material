import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class RadioConfigEvent extends Equatable {
  const RadioConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateGroupValue extends RadioConfigEvent {
  final String value;
  const UpdateGroupValue(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsEnabled extends RadioConfigEvent {
  final bool value;
  const UpdateIsEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateActiveColor extends RadioConfigEvent {
  final Color? value;
  const UpdateActiveColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateToggleable extends RadioConfigEvent {
  final bool value;
  const UpdateToggleable(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMaterialTapTargetSize extends RadioConfigEvent {
  final MaterialTapTargetSize value;
  const UpdateMaterialTapTargetSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSplashRadius extends RadioConfigEvent {
  final double? value;
  const UpdateSplashRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFillColor extends RadioConfigEvent {
  final Color? value;
  const UpdateFillColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetRadioConfig extends RadioConfigEvent {
  const ResetRadioConfig();
}
