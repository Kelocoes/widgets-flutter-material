import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class DividerConfigEvent extends Equatable {
  const DividerConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateHeight extends DividerConfigEvent {
  final double? value;
  const UpdateHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateThickness extends DividerConfigEvent {
  final double? value;
  const UpdateThickness(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIndent extends DividerConfigEvent {
  final double? value;
  const UpdateIndent(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEndIndent extends DividerConfigEvent {
  final double? value;
  const UpdateEndIndent(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends DividerConfigEvent {
  final Color? value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetDividerConfig extends DividerConfigEvent {
  const ResetDividerConfig();
}
