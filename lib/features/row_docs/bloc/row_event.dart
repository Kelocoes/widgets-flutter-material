import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class RowConfigEvent extends Equatable {
  const RowConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateMainAxisAlignment extends RowConfigEvent {
  final MainAxisAlignment value;
  const UpdateMainAxisAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCrossAxisAlignment extends RowConfigEvent {
  final CrossAxisAlignment value;
  const UpdateCrossAxisAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMainAxisSize extends RowConfigEvent {
  final MainAxisSize value;
  const UpdateMainAxisSize(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSpacing extends RowConfigEvent {
  final double value;
  const UpdateSpacing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItem1Height extends RowConfigEvent {
  final double value;
  const UpdateItem1Height(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItem2Height extends RowConfigEvent {
  final double value;
  const UpdateItem2Height(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItem3Height extends RowConfigEvent {
  final double value;
  const UpdateItem3Height(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleDebugBorders extends RowConfigEvent {
  const ToggleDebugBorders();
}

class ResetRowConfig extends RowConfigEvent {
  const ResetRowConfig();
}
