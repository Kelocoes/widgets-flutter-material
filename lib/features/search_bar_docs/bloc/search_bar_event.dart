import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SearchBarConfigEvent extends Equatable {
  const SearchBarConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateHintText extends SearchBarConfigEvent {
  final String value;
  const UpdateHintText(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateElevation extends SearchBarConfigEvent {
  final double value;
  const UpdateElevation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateBackgroundColor extends SearchBarConfigEvent {
  final Color? value;
  const UpdateBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowLeading extends SearchBarConfigEvent {
  final bool value;
  const UpdateShowLeading(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateShowTrailing extends SearchBarConfigEvent {
  final bool value;
  const UpdateShowTrailing(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdatePaddingDouble extends SearchBarConfigEvent {
  final double value;
  const UpdatePaddingDouble(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateText extends SearchBarConfigEvent {
  final String value;
  const UpdateText(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetSearchBarConfig extends SearchBarConfigEvent {
  const ResetSearchBarConfig();
}
