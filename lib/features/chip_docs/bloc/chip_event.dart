import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ChipConfigEvent extends Equatable {
  const ChipConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateLabel extends ChipConfigEvent {
  final String value;
  const UpdateLabel(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowAvatar extends ChipConfigEvent {
  final bool value;
  const UpdateShowAvatar(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAvatarColor extends ChipConfigEvent {
  final Color value;
  const UpdateAvatarColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDeleteIcon extends ChipConfigEvent {
  final bool value;
  const UpdateShowDeleteIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDeleteIconColor extends ChipConfigEvent {
  final Color value;
  const UpdateDeleteIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends ChipConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends ChipConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends ChipConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderWidth extends ChipConfigEvent {
  final double value;
  const UpdateBorderWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderColor extends ChipConfigEvent {
  final Color value;
  const UpdateBorderColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFontSize extends ChipConfigEvent {
  final double value;
  const UpdateFontSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFontColor extends ChipConfigEvent {
  final Color value;
  const UpdateFontColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetChipConfig extends ChipConfigEvent {
  const ResetChipConfig();
}
