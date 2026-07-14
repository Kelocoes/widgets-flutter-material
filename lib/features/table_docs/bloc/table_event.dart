import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class TableConfigEvent extends Equatable {
  const TableConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateBorderType extends TableConfigEvent {
  final String value;
  const UpdateBorderType(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderColor extends TableConfigEvent {
  final Color value;
  const UpdateBorderColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderWidth extends TableConfigEvent {
  final double value;
  const UpdateBorderWidth(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends TableConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateDefaultVerticalAlignment extends TableConfigEvent {
  final TableCellVerticalAlignment value;
  const UpdateDefaultVerticalAlignment(this.value);
  @override
  List<Object?> get props => [value];
}

class ResetTableConfig extends TableConfigEvent {
  const ResetTableConfig();
}
