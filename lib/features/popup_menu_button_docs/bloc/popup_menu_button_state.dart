import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class PopupMenuButtonConfigState extends Equatable {
  final bool enabled;
  final String tooltip;
  final double? elevation;
  final PopupMenuPosition position;
  final Color? color;
  final String iconType;

  const PopupMenuButtonConfigState({
    this.enabled = true,
    this.tooltip = '',
    this.elevation,
    this.position = PopupMenuPosition.over,
    this.color,
    this.iconType = 'default',
  });

  PopupMenuButtonConfigState copyWith({
    bool? enabled,
    String? tooltip,
    double? elevation,
    PopupMenuPosition? position,
    Color? color,
    String? iconType,
    bool nullElevation = false,
    bool nullColor = false,
  }) {
    return PopupMenuButtonConfigState(
      enabled: enabled ?? this.enabled,
      tooltip: tooltip ?? this.tooltip,
      elevation: nullElevation ? null : (elevation ?? this.elevation),
      position: position ?? this.position,
      color: nullColor ? null : (color ?? this.color),
      iconType: iconType ?? this.iconType,
    );
  }

  @override
  List<Object?> get props => [
        enabled,
        tooltip,
        elevation,
        position,
        color,
        iconType,
      ];
}