import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum FabType { standard, small, large, extended }
enum FabShapeType { circular, stadium, roundedRect, beveledRect }

class FloatingActionButtonConfigState extends Equatable {
  final FabType fabType;
  final String tooltip;
  final bool hasIcon;
  final int selectedIcon;
  final String labelText;
  final Color backgroundColor;
  final Color foregroundColor;
  final double elevation;
  final FabShapeType shapeType;
  final double borderRadius;
  final bool isEnabled;

  const FloatingActionButtonConfigState({
    this.fabType = FabType.standard,
    this.tooltip = 'Create',
    this.hasIcon = true,
    this.selectedIcon = 0,
    this.labelText = 'Create',
    this.backgroundColor = const Color(0xFF6750A4),
    this.foregroundColor = Colors.white,
    this.elevation = 6.0,
    this.shapeType = FabShapeType.circular,
    this.borderRadius = 16.0,
    this.isEnabled = true,
  });

  FloatingActionButtonConfigState copyWith({
    FabType? fabType,
    String? tooltip,
    bool? hasIcon,
    int? selectedIcon,
    String? labelText,
    Color? backgroundColor,
    Color? foregroundColor,
    double? elevation,
    FabShapeType? shapeType,
    double? borderRadius,
    bool? isEnabled,
  }) {
    return FloatingActionButtonConfigState(
      fabType: fabType ?? this.fabType,
      tooltip: tooltip ?? this.tooltip,
      hasIcon: hasIcon ?? this.hasIcon,
      selectedIcon: selectedIcon ?? this.selectedIcon,
      labelText: labelText ?? this.labelText,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      elevation: elevation ?? this.elevation,
      shapeType: shapeType ?? this.shapeType,
      borderRadius: borderRadius ?? this.borderRadius,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  List<Object?> get props => [
        fabType,
        tooltip,
        hasIcon,
        selectedIcon,
        labelText,
        backgroundColor,
        foregroundColor,
        elevation,
        shapeType,
        borderRadius,
        isEnabled,
      ];

  static const List<IconData> availableIcons = [
    Icons.add,
    Icons.edit,
    Icons.favorite,
    Icons.navigation,
    Icons.share,
    Icons.camera_alt,
    Icons.email,
    Icons.chat,
    Icons.check,
  ];

  static const List<String> iconNames = [
    'add',
    'edit',
    'favorite',
    'navigation',
    'share',
    'camera_alt',
    'email',
    'chat',
    'check',
  ];
}
