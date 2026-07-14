import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class DataTableConfigEvent extends Equatable {
  const DataTableConfigEvent();
  @override
  List<Object?> get props => [];
}

class UpdateSortAscending extends DataTableConfigEvent {
  final bool value;
  const UpdateSortAscending(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateSortColumnIndex extends DataTableConfigEvent {
  final int? value;
  const UpdateSortColumnIndex(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateColumnSpacing extends DataTableConfigEvent {
  final double value;
  const UpdateColumnSpacing(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateDataRowHeight extends DataTableConfigEvent {
  final double value;
  const UpdateDataRowHeight(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateHeadingRowHeight extends DataTableConfigEvent {
  final double value;
  const UpdateHeadingRowHeight(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateHorizontalMargin extends DataTableConfigEvent {
  final double value;
  const UpdateHorizontalMargin(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShowCheckboxColumn extends DataTableConfigEvent {
  final bool value;
  const UpdateShowCheckboxColumn(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShowBottomBorder extends DataTableConfigEvent {
  final bool value;
  const UpdateShowBottomBorder(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateHeadingRowColor extends DataTableConfigEvent {
  final Color? value;
  const UpdateHeadingRowColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateDataRowColor extends DataTableConfigEvent {
  final Color? value;
  const UpdateDataRowColor(this.value);
  @override
  List<Object?> get props => [value];
}

class UpdateShowBorder extends DataTableConfigEvent {
  final bool value;
  const UpdateShowBorder(this.value);
  @override
  List<Object?> get props => [value];
}

class ToggleRowSelection extends DataTableConfigEvent {
  final int index;
  const ToggleRowSelection(this.index);
  @override
  List<Object?> get props => [index];
}

class ResetDataTableConfig extends DataTableConfigEvent {
  const ResetDataTableConfig();
}
