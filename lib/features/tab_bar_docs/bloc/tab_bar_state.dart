import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TabBarConfigState extends Equatable {
  final bool isScrollable;
  final double indicatorWeight;
  final TabBarIndicatorSize indicatorSize;
  final Color? indicatorColor;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final Color? dividerColor;
  final double? dividerHeight;
  final TabAlignment? tabAlignment;

  const TabBarConfigState({
    this.isScrollable = false,
    this.indicatorWeight = 2.0,
    this.indicatorSize = TabBarIndicatorSize.tab,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
    this.dividerColor,
    this.dividerHeight,
    this.tabAlignment,
  });

  TabBarConfigState copyWith({
    bool? isScrollable,
    double? indicatorWeight,
    TabBarIndicatorSize? indicatorSize,
    Color? indicatorColor,
    Color? labelColor,
    Color? unselectedLabelColor,
    Color? dividerColor,
    double? dividerHeight,
    TabAlignment? tabAlignment,
    bool nullIndicatorColor = false,
    bool nullLabelColor = false,
    bool nullUnselectedLabelColor = false,
    bool nullDividerColor = false,
    bool nullDividerHeight = false,
    bool nullTabAlignment = false,
  }) {
    final nextIsScrollable = isScrollable ?? this.isScrollable;
    TabAlignment? nextTabAlignment = nullTabAlignment ? null : (tabAlignment ?? this.tabAlignment);
    if (!nextIsScrollable) {
      if (nextTabAlignment == TabAlignment.start || nextTabAlignment == TabAlignment.startOffset) {
        nextTabAlignment = null;
      }
    }

    return TabBarConfigState(
      isScrollable: nextIsScrollable,
      indicatorWeight: indicatorWeight ?? this.indicatorWeight,
      indicatorSize: indicatorSize ?? this.indicatorSize,
      indicatorColor: nullIndicatorColor ? null : (indicatorColor ?? this.indicatorColor),
      labelColor: nullLabelColor ? null : (labelColor ?? this.labelColor),
      unselectedLabelColor: nullUnselectedLabelColor ? null : (unselectedLabelColor ?? this.unselectedLabelColor),
      dividerColor: nullDividerColor ? null : (dividerColor ?? this.dividerColor),
      dividerHeight: nullDividerHeight ? null : (dividerHeight ?? this.dividerHeight),
      tabAlignment: nextTabAlignment,
    );
  }

  @override
  List<Object?> get props => [
        isScrollable,
        indicatorWeight,
        indicatorSize,
        indicatorColor,
        labelColor,
        unselectedLabelColor,
        dividerColor,
        dividerHeight,
        tabAlignment,
      ];
}
