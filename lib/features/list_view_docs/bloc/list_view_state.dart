import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ListViewConfigState extends Equatable {
  final Axis scrollDirection;
  final bool reverse;
  final bool shrinkWrap;
  final String physicsType;
  final int itemCount;
  final double paddingValue;

  const ListViewConfigState({
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.shrinkWrap = false,
    this.physicsType = 'AlwaysScrollableScrollPhysics',
    this.itemCount = 10,
    this.paddingValue = 0.0,
  });

  ListViewConfigState copyWith({
    Axis? scrollDirection,
    bool? reverse,
    bool? shrinkWrap,
    String? physicsType,
    int? itemCount,
    double? paddingValue,
  }) {
    return ListViewConfigState(
      scrollDirection: scrollDirection ?? this.scrollDirection,
      reverse: reverse ?? this.reverse,
      shrinkWrap: shrinkWrap ?? this.shrinkWrap,
      physicsType: physicsType ?? this.physicsType,
      itemCount: itemCount ?? this.itemCount,
      paddingValue: paddingValue ?? this.paddingValue,
    );
  }

  @override
  List<Object?> get props => [
        scrollDirection,
        reverse,
        shrinkWrap,
        physicsType,
        itemCount,
        paddingValue,
      ];
}
