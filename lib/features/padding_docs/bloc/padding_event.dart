import 'package:equatable/equatable.dart';

sealed class PaddingConfigEvent extends Equatable {
  const PaddingConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdatePaddingType extends PaddingConfigEvent {
  final String value;
  const UpdatePaddingType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingAll extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingAll(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingHorizontal extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingHorizontal(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingVertical extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingVertical(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingLeft extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingLeft(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingTop extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingTop(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingRight extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingRight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingBottom extends PaddingConfigEvent {
  final double value;
  const UpdatePaddingBottom(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleDebugBorders extends PaddingConfigEvent {
  const ToggleDebugBorders();
}

class ResetPaddingConfig extends PaddingConfigEvent {
  const ResetPaddingConfig();
}
