import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class BoxDecorationConfigEvent extends Equatable {
  const BoxDecorationConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateColor extends BoxDecorationConfigEvent {
  final Color value;
  const UpdateColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShape extends BoxDecorationConfigEvent {
  final BoxShape value;
  const UpdateShape(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends BoxDecorationConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderWidth extends BoxDecorationConfigEvent {
  final double value;
  const UpdateBorderWidth(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderColor extends BoxDecorationConfigEvent {
  final Color value;
  const UpdateBorderColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderStyle extends BoxDecorationConfigEvent {
  final BorderStyle value;
  const UpdateBorderStyle(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBoxShadowEnabled extends BoxDecorationConfigEvent {
  final bool value;
  const UpdateBoxShadowEnabled(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBoxShadowBlurRadius extends BoxDecorationConfigEvent {
  final double value;
  const UpdateBoxShadowBlurRadius(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBoxShadowSpreadRadius extends BoxDecorationConfigEvent {
  final double value;
  const UpdateBoxShadowSpreadRadius(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBoxShadowColor extends BoxDecorationConfigEvent {
  final Color value;
  const UpdateBoxShadowColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBoxShadowOffsetX extends BoxDecorationConfigEvent {
  final double value;
  const UpdateBoxShadowOffsetX(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBoxShadowOffsetY extends BoxDecorationConfigEvent {
  final double value;
  const UpdateBoxShadowOffsetY(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetBoxDecorationConfig extends BoxDecorationConfigEvent {
  const ResetBoxDecorationConfig();
}
