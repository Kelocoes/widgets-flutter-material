import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class BottomSheetConfigEvent extends Equatable {
  const BottomSheetConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateEnableDrag extends BottomSheetConfigEvent {
  final bool value;
  const UpdateEnableDrag(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateIsDismissible extends BottomSheetConfigEvent {
  final bool value;
  const UpdateIsDismissible(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDragHandle extends BottomSheetConfigEvent {
  final bool value;
  const UpdateShowDragHandle(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateUseSafeArea extends BottomSheetConfigEvent {
  final bool value;
  const UpdateUseSafeArea(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends BottomSheetConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends BottomSheetConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetBottomSheetConfig extends BottomSheetConfigEvent {
  const ResetBottomSheetConfig();
}
