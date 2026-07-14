import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class PopupMenuButtonConfigEvent extends Equatable {
  const PopupMenuButtonConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateEnabled extends PopupMenuButtonConfigEvent {
  final bool value;
  const UpdateEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTooltip extends PopupMenuButtonConfigEvent {
  final String value;
  const UpdateTooltip(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends PopupMenuButtonConfigEvent {
  final double? value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePosition extends PopupMenuButtonConfigEvent {
  final PopupMenuPosition value;
  const UpdatePosition(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends PopupMenuButtonConfigEvent {
  final Color? value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconType extends PopupMenuButtonConfigEvent {
  final String value;
  const UpdateIconType(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetPopupMenuButtonConfig extends PopupMenuButtonConfigEvent {
  const ResetPopupMenuButtonConfig();
}