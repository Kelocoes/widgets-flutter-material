import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ImageConfigEvent extends Equatable {
  const ImageConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateImageUrl extends ImageConfigEvent {
  final String value;
  const UpdateImageUrl(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateFit extends ImageConfigEvent {
  final BoxFit value;
  const UpdateFit(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateAlignment extends ImageConfigEvent {
  final Alignment value;
  const UpdateAlignment(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateWidth extends ImageConfigEvent {
  final double value;
  const UpdateWidth(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateHeight extends ImageConfigEvent {
  final double value;
  const UpdateHeight(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateRepeat extends ImageConfigEvent {
  final ImageRepeat value;
  const UpdateRepeat(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetImageConfig extends ImageConfigEvent {
  const ResetImageConfig();
}
