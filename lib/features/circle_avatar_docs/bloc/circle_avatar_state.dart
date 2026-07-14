import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CircleAvatarConfigState extends Equatable {
  final double radius;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool useImage;
  final String imageUrl;
  final String childType; // 'None', 'Text', 'Icon'
  final String childText;
  final IconData childIcon;

  const CircleAvatarConfigState({
    this.radius = 60.0,
    this.backgroundColor = Colors.blue,
    this.foregroundColor = Colors.white,
    this.useImage = false,
    this.imageUrl = 'https://picsum.photos/200',
    this.childType = 'Text',
    this.childText = 'A',
    this.childIcon = Icons.person,
  });

  CircleAvatarConfigState copyWith({
    double? radius,
    Color? backgroundColor,
    Color? foregroundColor,
    bool? useImage,
    String? imageUrl,
    String? childType,
    String? childText,
    IconData? childIcon,
  }) {
    return CircleAvatarConfigState(
      radius: radius ?? this.radius,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      useImage: useImage ?? this.useImage,
      imageUrl: imageUrl ?? this.imageUrl,
      childType: childType ?? this.childType,
      childText: childText ?? this.childText,
      childIcon: childIcon ?? this.childIcon,
    );
  }

  @override
  List<Object?> get props => [
        radius,
        backgroundColor,
        foregroundColor,
        useImage,
        imageUrl,
        childType,
        childText,
        childIcon,
      ];
}
