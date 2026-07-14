import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class NavigationRailConfigEvent extends Equatable {
  const NavigationRailConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateSelectedIndex extends NavigationRailConfigEvent {
  final int value;
  const UpdateSelectedIndex(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLabelType extends NavigationRailConfigEvent {
  final NavigationRailLabelType value;
  const UpdateLabelType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateExtended extends NavigationRailConfigEvent {
  final bool value;
  const UpdateExtended(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends NavigationRailConfigEvent {
  final double? value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends NavigationRailConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIndicatorColor extends NavigationRailConfigEvent {
  final Color? value;
  const UpdateIndicatorColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateGroupAlignment extends NavigationRailConfigEvent {
  final double value;
  const UpdateGroupAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMinWidth extends NavigationRailConfigEvent {
  final double? value;
  const UpdateMinWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMinExtendedWidth extends NavigationRailConfigEvent {
  final double? value;
  const UpdateMinExtendedWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetNavigationRailConfig extends NavigationRailConfigEvent {
  const ResetNavigationRailConfig();
}
