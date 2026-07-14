import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ListViewConfigEvent extends Equatable {
  const ListViewConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateScrollDirection extends ListViewConfigEvent {
  final Axis value;
  const UpdateScrollDirection(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateReverse extends ListViewConfigEvent {
  final bool value;
  const UpdateReverse(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShrinkWrap extends ListViewConfigEvent {
  final bool value;
  const UpdateShrinkWrap(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePhysicsType extends ListViewConfigEvent {
  final String value;
  const UpdatePhysicsType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateItemCount extends ListViewConfigEvent {
  final int value;
  const UpdateItemCount(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingValue extends ListViewConfigEvent {
  final double value;
  const UpdatePaddingValue(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetListViewConfig extends ListViewConfigEvent {
  const ResetListViewConfig();
}
