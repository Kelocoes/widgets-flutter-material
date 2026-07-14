import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ColumnConfigEvent extends Equatable {
  const ColumnConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateMainAxisAlignment extends ColumnConfigEvent {
  final MainAxisAlignment value;
  const UpdateMainAxisAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCrossAxisAlignment extends ColumnConfigEvent {
  final CrossAxisAlignment value;
  const UpdateCrossAxisAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMainAxisSize extends ColumnConfigEvent {
  final MainAxisSize value;
  const UpdateMainAxisSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSpacing extends ColumnConfigEvent {
  final double value;
  const UpdateSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItem1Width extends ColumnConfigEvent {
  final double value;
  const UpdateItem1Width(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItem2Width extends ColumnConfigEvent {
  final double value;
  const UpdateItem2Width(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItem3Width extends ColumnConfigEvent {
  final double value;
  const UpdateItem3Width(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleDebugBorders extends ColumnConfigEvent {
  const ToggleDebugBorders();
}

class ResetColumnConfig extends ColumnConfigEvent {
  const ResetColumnConfig();
}
