import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ExpandedConfigState extends Equatable {
  final bool isFlexible;
  final int flex;
  final FlexFit fit;
  final int child3Flex;
  final double childIntrinsicWidth;
  final bool showDebugBorders;

  const ExpandedConfigState({
    this.isFlexible = false,
    this.flex = 1,
    this.fit = FlexFit.loose,
    this.child3Flex = 1,
    this.childIntrinsicWidth = 80.0,
    this.showDebugBorders = true,
  });

  ExpandedConfigState copyWith({
    bool? isFlexible,
    int? flex,
    FlexFit? fit,
    int? child3Flex,
    double? childIntrinsicWidth,
    bool? showDebugBorders,
  }) {
    return ExpandedConfigState(
      isFlexible: isFlexible ?? this.isFlexible,
      flex: flex ?? this.flex,
      fit: fit ?? this.fit,
      child3Flex: child3Flex ?? this.child3Flex,
      childIntrinsicWidth: childIntrinsicWidth ?? this.childIntrinsicWidth,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        isFlexible,
        flex,
        fit,
        child3Flex,
        childIntrinsicWidth,
        showDebugBorders,
      ];
}
