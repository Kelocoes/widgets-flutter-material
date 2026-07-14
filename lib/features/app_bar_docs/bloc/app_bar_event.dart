import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class AppBarConfigEvent extends Equatable {
  const AppBarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateTitle extends AppBarConfigEvent {
  final String value;
  const UpdateTitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCenterTitle extends AppBarConfigEvent {
  final bool value;
  const UpdateCenterTitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends AppBarConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateToolbarHeight extends AppBarConfigEvent {
  final double value;
  const UpdateToolbarHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTitleSpacing extends AppBarConfigEvent {
  final double value;
  const UpdateTitleSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends AppBarConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateForegroundColor extends AppBarConfigEvent {
  final Color value;
  const UpdateForegroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShadowColor extends AppBarConfigEvent {
  final Color value;
  const UpdateShadowColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowLeading extends AppBarConfigEvent {
  final bool value;
  const UpdateShowLeading(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowActions extends AppBarConfigEvent {
  final bool value;
  const UpdateShowActions(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetAppBarConfig extends AppBarConfigEvent {
  const ResetAppBarConfig();
}