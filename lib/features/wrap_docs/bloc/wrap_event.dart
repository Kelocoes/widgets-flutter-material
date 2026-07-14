import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class WrapConfigEvent extends Equatable {
  const WrapConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateDirection extends WrapConfigEvent {
  final Axis value;
  const UpdateDirection(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAlignment extends WrapConfigEvent {
  final WrapAlignment value;
  const UpdateAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSpacing extends WrapConfigEvent {
  final double value;
  const UpdateSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateRunAlignment extends WrapConfigEvent {
  final WrapAlignment value;
  const UpdateRunAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateRunSpacing extends WrapConfigEvent {
  final double value;
  const UpdateRunSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCrossAxisAlignment extends WrapConfigEvent {
  final WrapCrossAlignment value;
  const UpdateCrossAxisAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildCount extends WrapConfigEvent {
  final int value;
  const UpdateChildCount(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetWrapConfig extends WrapConfigEvent {
  const ResetWrapConfig();
}