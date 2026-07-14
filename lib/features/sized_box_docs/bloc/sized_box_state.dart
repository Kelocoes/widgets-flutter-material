import 'package:equatable/equatable.dart';

class SizedBoxConfigState extends Equatable {
  final double width;
  final double height;
  final bool hasWidth;
  final bool hasHeight;
  final bool showDebugBorders;

  const SizedBoxConfigState({
    this.width = 150.0,
    this.height = 150.0,
    this.hasWidth = true,
    this.hasHeight = true,
    this.showDebugBorders = true,
  });

  SizedBoxConfigState copyWith({
    double? width,
    double? height,
    bool? hasWidth,
    bool? hasHeight,
    bool? showDebugBorders,
  }) {
    return SizedBoxConfigState(
      width: width ?? this.width,
      height: height ?? this.height,
      hasWidth: hasWidth ?? this.hasWidth,
      hasHeight: hasHeight ?? this.hasHeight,
      showDebugBorders: showDebugBorders ?? this.showDebugBorders,
    );
  }

  @override
  List<Object?> get props => [
        width,
        height,
        hasWidth,
        hasHeight,
        showDebugBorders,
      ];
}
