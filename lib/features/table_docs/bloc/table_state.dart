import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TableConfigState extends Equatable {
  final String borderType; // 'all', 'none', 'outer', 'symmetric'
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final TableCellVerticalAlignment defaultVerticalAlignment;

  const TableConfigState({
    this.borderType = 'all',
    this.borderColor = Colors.grey,
    this.borderWidth = 1.0,
    this.borderRadius = 0.0,
    this.defaultVerticalAlignment = TableCellVerticalAlignment.middle,
  });

  TableConfigState copyWith({
    String? borderType,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    TableCellVerticalAlignment? defaultVerticalAlignment,
  }) {
    return TableConfigState(
      borderType: borderType ?? this.borderType,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      defaultVerticalAlignment: defaultVerticalAlignment ?? this.defaultVerticalAlignment,
    );
  }

  @override
  List<Object?> get props => [
        borderType,
        borderColor,
        borderWidth,
        borderRadius,
        defaultVerticalAlignment,
      ];
}
