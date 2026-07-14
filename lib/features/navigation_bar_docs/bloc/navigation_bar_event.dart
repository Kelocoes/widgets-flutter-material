import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class NavigationBarConfigEvent extends Equatable {
  const NavigationBarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateSelectedIndex extends NavigationBarConfigEvent {
  final int value;
  const UpdateSelectedIndex(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLabelBehavior extends NavigationBarConfigEvent {
  final NavigationDestinationLabelBehavior value;
  const UpdateLabelBehavior(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends NavigationBarConfigEvent {
  final double? value;
  const UpdateHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends NavigationBarConfigEvent {
  final double? value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends NavigationBarConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIndicatorColor extends NavigationBarConfigEvent {
  final Color? value;
  const UpdateIndicatorColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetNavigationBarConfig extends NavigationBarConfigEvent {
  const ResetNavigationBarConfig();
}
