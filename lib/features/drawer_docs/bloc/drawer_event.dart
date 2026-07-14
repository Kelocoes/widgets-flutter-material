import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class DrawerConfigEvent extends Equatable {
  const DrawerConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateElevation extends DrawerConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends DrawerConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShadowColor extends DrawerConfigEvent {
  final Color value;
  const UpdateShadowColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSurfaceTintColor extends DrawerConfigEvent {
  final Color value;
  const UpdateSurfaceTintColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateWidth extends DrawerConfigEvent {
  final double value;
  const UpdateWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends DrawerConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends DrawerConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetDrawerConfig extends DrawerConfigEvent {
  const ResetDrawerConfig();
}

class ToggleDrawerOpen extends DrawerConfigEvent {
  const ToggleDrawerOpen();
}
