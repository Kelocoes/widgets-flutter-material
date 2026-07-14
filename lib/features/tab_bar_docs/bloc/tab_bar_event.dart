import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class TabBarConfigEvent extends Equatable {
  const TabBarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateIsScrollable extends TabBarConfigEvent {
  final bool value;
  const UpdateIsScrollable(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIndicatorWeight extends TabBarConfigEvent {
  final double value;
  const UpdateIndicatorWeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIndicatorSize extends TabBarConfigEvent {
  final TabBarIndicatorSize value;
  const UpdateIndicatorSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIndicatorColor extends TabBarConfigEvent {
  final Color? value;
  const UpdateIndicatorColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLabelColor extends TabBarConfigEvent {
  final Color? value;
  const UpdateLabelColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateUnselectedLabelColor extends TabBarConfigEvent {
  final Color? value;
  const UpdateUnselectedLabelColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDividerColor extends TabBarConfigEvent {
  final Color? value;
  const UpdateDividerColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDividerHeight extends TabBarConfigEvent {
  final double? value;
  const UpdateDividerHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTabAlignment extends TabBarConfigEvent {
  final TabAlignment? value;
  const UpdateTabAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetTabBarConfig extends TabBarConfigEvent {
  const ResetTabBarConfig();
}
