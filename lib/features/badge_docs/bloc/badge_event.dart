import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class BadgeConfigEvent extends Equatable {
  const BadgeConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateLabel extends BadgeConfigEvent {
  final String value;
  const UpdateLabel(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsLabelVisible extends BadgeConfigEvent {
  final bool value;
  const UpdateIsLabelVisible(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends BadgeConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTextColor extends BadgeConfigEvent {
  final Color value;
  const UpdateTextColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLargeSize extends BadgeConfigEvent {
  final double value;
  const UpdateLargeSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSmallSize extends BadgeConfigEvent {
  final double value;
  const UpdateSmallSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAlignment extends BadgeConfigEvent {
  final Alignment value;
  const UpdateAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateOffsetX extends BadgeConfigEvent {
  final double value;
  const UpdateOffsetX(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateOffsetY extends BadgeConfigEvent {
  final double value;
  const UpdateOffsetY(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildIcon extends BadgeConfigEvent {
  final IconData value;
  const UpdateChildIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildIconSize extends BadgeConfigEvent {
  final double value;
  const UpdateChildIconSize(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetBadgeConfig extends BadgeConfigEvent {
  const ResetBadgeConfig();
}
