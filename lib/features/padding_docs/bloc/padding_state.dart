import 'package:equatable/equatable.dart';

class PaddingConfigState extends Equatable {
  final String paddingType; // 'all', 'symmetric', 'only'
  final double paddingAll;
  final double paddingHorizontal;
  final double paddingVertical;
  final double paddingLeft;
  final double paddingTop;
  final double paddingRight;
  final double paddingBottom;
  final bool showDebugBorders;

  const PaddingConfigState({
    this.paddingType = 'all',
    this.paddingAll = 16.0,
    this.paddingHorizontal = 16.0,
    this.paddingVertical = 16.0,
    this.paddingLeft = 16.0,
    this.paddingTop = 16.0,
    this.paddingRight = 16.0,
    this.paddingBottom = 16.0,
    this.showDebugBorders = false,
  });

  PaddingConfigState copyWith({
    String? paddingType,
    double? paddingAll,
    double? paddingHorizontal,
    double? paddingVertical,
    double? paddingLeft,
    double? paddingTop,
    double? paddingRight,
    double? paddingBottom,
    bool? showDebugBorders,
  }) {
    return PaddingConfigState(
      paddingType: paddingType ?? this.paddingType,
      paddingAll: paddingAll ?? this.paddingAll,
      paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal,
      paddingVertical: paddingVertical ?? this.paddingVertical,
      paddingLeft: paddingLeft ?? this.paddingLeft,
      paddingTop: paddingTop ?? this.paddingTop,
      paddingRight: paddingRight ?? this.paddingRight,
      paddingBottom: paddingBottom ?? this.paddingBottom,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        paddingType,
        paddingAll,
        paddingHorizontal,
        paddingVertical,
        paddingLeft,
        paddingTop,
        paddingRight,
        paddingBottom,
        showDebugBorders,
      ];
}
