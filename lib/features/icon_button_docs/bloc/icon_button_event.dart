import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class IconButtonConfigEvent extends Equatable {
  const IconButtonConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateSelectedIcon extends IconButtonConfigEvent {
  final String value;
  const UpdateSelectedIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconSize extends IconButtonConfigEvent {
  final double value;
  const UpdateIconSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHasCustomColor extends IconButtonConfigEvent {
  final bool value;
  const UpdateHasCustomColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconColor extends IconButtonConfigEvent {
  final Color value;
  const UpdateIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsEnabled extends IconButtonConfigEvent {
  final bool value;
  const UpdateIsEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTooltip extends IconButtonConfigEvent {
  final String value;
  const UpdateTooltip(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateButtonType extends IconButtonConfigEvent {
  final String value;
  const UpdateButtonType(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetIconButtonConfig extends IconButtonConfigEvent {
  const ResetIconButtonConfig();
}
