import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum ButtonType { elevated, outlined, text }

class ButtonConfigState extends Equatable {
  final ButtonType buttonType;
  final String labelText;
  final bool isEnabled;
  final Color backgroundColor;
  final Color foregroundColor;
  final double elevation;
  final double borderRadius;
  final bool hasIcon;
  final int selectedIcon;

  const ButtonConfigState({
    this.buttonType = ButtonType.elevated,
    this.labelText = 'Button',
    this.isEnabled = true,
    this.backgroundColor = const Color(0xFF6750A4),
    this.foregroundColor = Colors.white,
    this.elevation = 2,
    this.borderRadius = 20,
    this.hasIcon = false,
    this.selectedIcon = 0,
  });

  ButtonConfigState copyWith({
    ButtonType? buttonType,
    String? labelText,
    bool? isEnabled,
    Color? backgroundColor,
    Color? foregroundColor,
    double? elevation,
    double? borderRadius,
    bool? hasIcon,
    int? selectedIcon,
  }) {
    return ButtonConfigState(
      buttonType: buttonType ?? this.buttonType,
      labelText: labelText ?? this.labelText,
      isEnabled: isEnabled ?? this.isEnabled,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      elevation: elevation ?? this.elevation,
      borderRadius: borderRadius ?? this.borderRadius,
      hasIcon: hasIcon ?? this.hasIcon,
      selectedIcon: selectedIcon ?? this.selectedIcon,
    );
  }

  @override
  List<Object?> get props => [
        buttonType,
        labelText,
        isEnabled,
        backgroundColor,
        foregroundColor,
        elevation,
        borderRadius,
        hasIcon,
        selectedIcon,
      ];

  static const List<IconData> availableIcons = [
    Icons.add,
    Icons.send,
    Icons.favorite,
    Icons.star,
    Icons.download,
    Icons.share,
    Icons.edit,
    Icons.delete,
    Icons.search,
    Icons.settings,
  ];

  static const List<String> iconNames = [
    'add',
    'send',
    'favorite',
    'star',
    'download',
    'share',
    'edit',
    'delete',
    'search',
    'settings',
  ];
}
