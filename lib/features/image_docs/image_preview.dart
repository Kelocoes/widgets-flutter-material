import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/image_bloc.dart';
import 'bloc/image_state.dart';

class ImagePreview extends StatelessWidget {
  const ImagePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ImageConfigBloc, ImageConfigState>(
      builder: (context, state) {
        return Center(
          child: Image.network(
            state.imageUrl,
            fit: state.fit,
            alignment: state.alignment,
            width: state.width,
            height: state.height,
            repeat: state.repeat,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: state.width,
                height: state.height,
                color: Colors.grey[800],
                child: const Center(
                  child: Icon(
                    Icons.broken_image,
                    color: Colors.red,
                    size: 48,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
