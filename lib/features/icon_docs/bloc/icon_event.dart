import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class IconConfigEvent extends Equatable {
  const IconConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateSize extends IconConfigEvent {
  final double value;
  const UpdateSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends IconConfigEvent {
  final Color value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelectedIcon extends IconConfigEvent {
  final IconData value;
  const UpdateSelectedIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetIconConfig extends IconConfigEvent {
  const ResetIconConfig();
}
