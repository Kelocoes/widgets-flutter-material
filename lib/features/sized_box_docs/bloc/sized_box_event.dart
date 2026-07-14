import 'package:equatable/equatable.dart';

sealed class SizedBoxConfigEvent extends Equatable {
  const SizedBoxConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateWidth extends SizedBoxConfigEvent {
  final double value;
  const UpdateWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends SizedBoxConfigEvent {
  final double value;
  const UpdateHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHasWidth extends SizedBoxConfigEvent {
  final bool value;
  const UpdateHasWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHasHeight extends SizedBoxConfigEvent {
  final bool value;
  const UpdateHasHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowDebugBorders extends SizedBoxConfigEvent {
  final bool value;
  const UpdateShowDebugBorders(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetSizedBoxConfig extends SizedBoxConfigEvent {
  const ResetSizedBoxConfig();
}
