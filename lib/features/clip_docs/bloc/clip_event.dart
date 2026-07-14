import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'clip_state.dart';

sealed class ClipConfigEvent extends Equatable {
  const ClipConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateClipType extends ClipConfigEvent {
  final ClipType value;
  const UpdateClipType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends ClipConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateClipBehavior extends ClipConfigEvent {
  final Clip value;
  const UpdateClipBehavior(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetClipConfig extends ClipConfigEvent {
  const ResetClipConfig();
}
