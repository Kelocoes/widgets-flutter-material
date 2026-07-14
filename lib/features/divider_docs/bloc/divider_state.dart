import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class DividerConfigState extends Equatable {
  final double? height;
  final double? thickness;
  final double? indent;
  final double? endIndent;
  final Color? color;

  const DividerConfigState({
    this.height,
    this.thickness,
    this.indent,
    this.endIndent,
    this.color,
  });

  DividerConfigState copyWith({
    double? height,
    double? thickness,
    double? indent,
    double? endIndent,
    Color? color,
    bool nullHeight = false,
    bool nullThickness = false,
    bool nullIndent = false,
    bool nullEndIndent = false,
    bool nullColor = false,
  }) {
    return DividerConfigState(
      height: nullHeight ? null : (height ?? this.height),
      thickness: nullThickness ? null : (thickness ?? this.thickness),
      indent: nullIndent ? null : (indent ?? this.indent),
      endIndent: nullEndIndent ? null : (endIndent ?? this.endIndent),
      color: nullColor ? null : (color ?? this.color),
    );
  }

  @override
  List<Object?> get props => [height, thickness, indent, endIndent, color];
}
