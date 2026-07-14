import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ListTileConfigEvent extends Equatable {
  const ListTileConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateIsThreeLine extends ListTileConfigEvent {
  final bool value;
  const UpdateIsThreeLine(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDense extends ListTileConfigEvent {
  final bool value;
  const UpdateDense(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEnabled extends ListTileConfigEvent {
  final bool value;
  const UpdateEnabled(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelected extends ListTileConfigEvent {
  final bool value;
  const UpdateSelected(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTileColor extends ListTileConfigEvent {
  final Color value;
  const UpdateTileColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelectedTileColor extends ListTileConfigEvent {
  final Color value;
  const UpdateSelectedTileColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTextColor extends ListTileConfigEvent {
  final Color value;
  const UpdateTextColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIconColor extends ListTileConfigEvent {
  final Color value;
  const UpdateIconColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelectedColor extends ListTileConfigEvent {
  final Color value;
  const UpdateSelectedColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHorizontalTitleGap extends ListTileConfigEvent {
  final double value;
  const UpdateHorizontalTitleGap(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMinVerticalPadding extends ListTileConfigEvent {
  final double value;
  const UpdateMinVerticalPadding(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateMinLeadingWidth extends ListTileConfigEvent {
  final double value;
  const UpdateMinLeadingWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateTitleAlignment extends ListTileConfigEvent {
  final ListTileTitleAlignment value;
  const UpdateTitleAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBorderRadius extends ListTileConfigEvent {
  final double value;
  const UpdateBorderRadius(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDebugBorders extends ListTileConfigEvent {
  final bool value;
  const UpdateShowDebugBorders(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetListTileConfig extends ListTileConfigEvent {
  const ResetListTileConfig();
}
