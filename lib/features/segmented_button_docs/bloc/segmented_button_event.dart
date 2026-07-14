import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class SegmentedButtonConfigEvent extends Equatable {
  const SegmentedButtonConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateSelection extends SegmentedButtonConfigEvent {
  final Set<String> value;
  const UpdateSelection(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleMultiSelectionEnabled extends SegmentedButtonConfigEvent {
  const ToggleMultiSelectionEnabled();
}

class ToggleEmptySelectionAllowed extends SegmentedButtonConfigEvent {
  const ToggleEmptySelectionAllowed();
}

class ToggleShowSelectedIcon extends SegmentedButtonConfigEvent {
  const ToggleShowSelectedIcon();
}

class ToggleIsEnabled extends SegmentedButtonConfigEvent {
  const ToggleIsEnabled();
}

class ToggleHasIcons extends SegmentedButtonConfigEvent {
  const ToggleHasIcons();
}

class ToggleHasLabels extends SegmentedButtonConfigEvent {
  const ToggleHasLabels();
}

class UpdateSelectedBackgroundColor extends SegmentedButtonConfigEvent {
  final Color value;
  const UpdateSelectedBackgroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateSelectedForegroundColor extends SegmentedButtonConfigEvent {
  final Color value;
  const UpdateSelectedForegroundColor(this.value);

  @override
  List<Object?> get props => [value];
}

class ResetSegmentedButtonConfig extends SegmentedButtonConfigEvent {
  const ResetSegmentedButtonConfig();
}
