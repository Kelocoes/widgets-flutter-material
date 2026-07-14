import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ExpandedConfigEvent extends Equatable {
  const ExpandedConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateIsFlexible extends ExpandedConfigEvent {
  final bool value;
  const UpdateIsFlexible(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFlex extends ExpandedConfigEvent {
  final int value;
  const UpdateFlex(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFit extends ExpandedConfigEvent {
  final FlexFit value;
  const UpdateFit(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChild3Flex extends ExpandedConfigEvent {
  final int value;
  const UpdateChild3Flex(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildIntrinsicWidth extends ExpandedConfigEvent {
  final double value;
  const UpdateChildIntrinsicWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDebugBorders extends ExpandedConfigEvent {
  final bool value;
  const UpdateShowDebugBorders(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetExpandedConfig extends ExpandedConfigEvent {
  const ResetExpandedConfig();
}
