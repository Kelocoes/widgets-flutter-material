import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class CardConfigEvent extends Equatable {
  const CardConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateElevation extends CardConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShadowColor extends CardConfigEvent {
  final Color value;
  const UpdateShadowColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends CardConfigEvent {
  final Color value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends CardConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMarginAll extends CardConfigEvent {
  final double value;
  const UpdateMarginAll(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends CardConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetCardConfig extends CardConfigEvent {
  const ResetCardConfig();
}
