import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class DataTableConfigState extends Equatable {
  final bool sortAscending;
  final int? sortColumnIndex;
  final double columnSpacing;
  final double dataRowHeight;
  final double headingRowHeight;
  final double horizontalMargin;
  final bool showCheckboxColumn;
  final bool showBottomBorder;
  final Color? headingRowColor;
  final Color? dataRowColor;
  final bool showBorder;
  final List<bool> selectedRows;

  const DataTableConfigState({
    this.sortAscending = true,
    this.sortColumnIndex,
    this.columnSpacing = 56.0,
    this.dataRowHeight = 48.0,
    this.headingRowHeight = 56.0,
    this.horizontalMargin = 24.0,
    this.showCheckboxColumn = true,
    this.showBottomBorder = false,
    this.headingRowColor,
    this.dataRowColor,
    this.showBorder = false,
    this.selectedRows = const [false, false, false],
  });

  DataTableConfigState copyWith({
    bool? sortAscending,
    int? sortColumnIndex,
    double? columnSpacing,
    double? dataRowHeight,
    double? headingRowHeight,
    double? horizontalMargin,
    bool? showCheckboxColumn,
    bool? showBottomBorder,
    Color? headingRowColor,
    Color? dataRowColor,
    bool? showBorder,
    List<bool>? selectedRows,
    bool nullSortColumnIndex = false,
    bool nullHeadingRowColor = false,
    bool nullDataRowColor = false,
  }) {
    return DataTableConfigState(
      sortAscending: sortAscending ?? this.sortAscending,
      sortColumnIndex: nullSortColumnIndex ? null : (sortColumnIndex ?? this.sortColumnIndex),
      columnSpacing: columnSpacing ?? this.columnSpacing,
      dataRowHeight: dataRowHeight ?? this.dataRowHeight,
      headingRowHeight: headingRowHeight ?? this.headingRowHeight,
      horizontalMargin: horizontalMargin ?? this.horizontalMargin,
      showCheckboxColumn: showCheckboxColumn ?? this.showCheckboxColumn,
      showBottomBorder: showBottomBorder ?? this.showBottomBorder,
      headingRowColor: nullHeadingRowColor ? null : (headingRowColor ?? this.headingRowColor),
      dataRowColor: nullDataRowColor ? null : (dataRowColor ?? this.dataRowColor),
      showBorder: showBorder ?? this.showBorder,
      selectedRows: selectedRows ?? this.selectedRows,
    );
  }

  @override
  List<Object?> get props => [
        sortAscending,
        sortColumnIndex,
        columnSpacing,
        dataRowHeight,
        headingRowHeight,
        horizontalMargin,
        showCheckboxColumn,
        showBottomBorder,
        headingRowColor,
        dataRowColor,
        showBorder,
        selectedRows,
      ];
}
