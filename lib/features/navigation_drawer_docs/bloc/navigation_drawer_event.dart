import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class NavigationDrawerConfigEvent extends Equatable {
  const NavigationDrawerConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateSelectedIndex extends NavigationDrawerConfigEvent {
  final int value;
  const UpdateSelectedIndex(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends NavigationDrawerConfigEvent {
  final double value;
  const UpdateElevation(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends NavigationDrawerConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShadowColor extends NavigationDrawerConfigEvent {
  final Color? value;
  const UpdateShadowColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateSurfaceTintColor extends NavigationDrawerConfigEvent {
  final Color? value;
  const UpdateSurfaceTintColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends NavigationDrawerConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);
  @override
  List<Object?> get props => [value];
}

class ToggleShowDrawer extends NavigationDrawerConfigEvent {
  const ToggleShowDrawer();
}

class ResetNavigationDrawerConfig extends NavigationDrawerConfigEvent {
  const ResetNavigationDrawerConfig();
}
