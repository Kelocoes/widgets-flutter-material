import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class CircleAvatarConfigEvent extends Equatable {
  const CircleAvatarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateRadius extends CircleAvatarConfigEvent {
  final double value;
  const UpdateRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends CircleAvatarConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateForegroundColor extends CircleAvatarConfigEvent {
  final Color value;
  const UpdateForegroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateUseImage extends CircleAvatarConfigEvent {
  final bool value;
  const UpdateUseImage(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateImageUrl extends CircleAvatarConfigEvent {
  final String value;
  const UpdateImageUrl(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildType extends CircleAvatarConfigEvent {
  final String value;
  const UpdateChildType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildText extends CircleAvatarConfigEvent {
  final String value;
  const UpdateChildText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildIcon extends CircleAvatarConfigEvent {
  final IconData value;
  const UpdateChildIcon(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetCircleAvatarConfig extends CircleAvatarConfigEvent {
  const ResetCircleAvatarConfig();
}
