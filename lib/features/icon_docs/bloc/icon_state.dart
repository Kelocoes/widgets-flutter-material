import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class IconConfigState extends Equatable {
  final double size;
  final Color color;
  final IconData selectedIcon;

  const IconConfigState({
    this.size = 48.0,
    this.color = Colors.blue,
    this.selectedIcon = Icons.favorite,
  });

  IconConfigState copyWith({
    double? size,
    Color? color,
    IconData? selectedIcon,
  }) {
    return IconConfigState(
      size: size ?? this.size,
      color: color ?? this.color,
      selectedIcon: selectedIcon ?? this.selectedIcon,
    );
  }

  @override
  List<Object?> get props => [size, color, selectedIcon];
}
