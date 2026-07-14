import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ExpansionTileConfigEvent extends Equatable {
  const ExpansionTileConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateTitle extends ExpansionTileConfigEvent {
  final String value;
  const UpdateTitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSubtitle extends ExpansionTileConfigEvent {
  final String value;
  const UpdateSubtitle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateInitiallyExpanded extends ExpansionTileConfigEvent {
  final bool value;
  const UpdateInitiallyExpanded(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateChildrenPadding extends ExpansionTileConfigEvent {
  final double value;
  const UpdateChildrenPadding(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTilePadding extends ExpansionTileConfigEvent {
  final double value;
  const UpdateTilePadding(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateControlAffinity extends ExpansionTileConfigEvent {
  final ListTileControlAffinity value;
  const UpdateControlAffinity(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends ExpansionTileConfigEvent {
  final Color value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCollapsedBackgroundColor extends ExpansionTileConfigEvent {
  final Color value;
  const UpdateCollapsedBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTextColor extends ExpansionTileConfigEvent {
  final Color value;
  const UpdateTextColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCollapsedTextColor extends ExpansionTileConfigEvent {
  final Color value;
  const UpdateCollapsedTextColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconColor extends ExpansionTileConfigEvent {
  final Color value;
  const UpdateIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCollapsedIconColor extends ExpansionTileConfigEvent {
  final Color value;
  const UpdateCollapsedIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDebugBorders extends ExpansionTileConfigEvent {
  final bool value;
  const UpdateShowDebugBorders(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetExpansionTileConfig extends ExpansionTileConfigEvent {
  const ResetExpansionTileConfig();
}