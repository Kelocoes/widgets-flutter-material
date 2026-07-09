import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ImageConfigState extends Equatable {
  final String imageUrl;
  final BoxFit fit;
  final Alignment alignment;
  final double width;
  final double height;
  final ImageRepeat repeat;

  const ImageConfigState({
    this.imageUrl = 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=600',
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.width = 250.0,
    this.height = 250.0,
    this.repeat = ImageRepeat.noRepeat,
  });

  ImageConfigState copyWith({
    String? imageUrl,
    BoxFit? fit,
    Alignment? alignment,
    double? width,
    double? height,
    ImageRepeat? repeat,
  }) {
    return ImageConfigState(
      imageUrl: imageUrl ?? this.imageUrl,
      fit: fit ?? this.fit,
      alignment: alignment ?? this.alignment,
      width: width ?? this.width,
      height: height ?? this.height,
      repeat: repeat ?? this.repeat,
    );
  }

  @override
  List<Object?> get props => [imageUrl, fit, alignment, width, height, repeat];
}
