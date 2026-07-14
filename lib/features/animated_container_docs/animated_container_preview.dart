import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/animated_container_bloc.dart';
import 'bloc/animated_container_state.dart';

class AnimatedContainerPreview extends StatelessWidget {
  const AnimatedContainerPreview({super.key});

  Curve _getCurve(String name) {
    switch (name) {
      case 'linear':
        return Curves.linear;
      case 'easeIn':
        return Curves.easeIn;
      case 'easeOut':
        return Curves.easeOut;
      case 'easeInOut':
        return Curves.easeInOut;
      case 'bounceIn':
        return Curves.bounceIn;
      case 'bounceOut':
        return Curves.bounceOut;
      case 'elasticIn':
        return Curves.elasticIn;
      case 'elasticOut':
        return Curves.elasticOut;
      default:
        return Curves.linear;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimatedContainerConfigBloc, AnimatedContainerConfigState>(
      builder: (context, state) {
        return Center(
          child: AnimatedContainer(
            duration: Duration(milliseconds: state.durationMs),
            curve: _getCurve(state.curveName),
            width: state.width,
            height: state.height,
            alignment: state.alignment,
            padding: EdgeInsets.all(state.padding),
            decoration: BoxDecoration(
              color: state.color,
              borderRadius: BorderRadius.circular(state.borderRadius),
              border: state.borderWidth > 0
                  ? Border.all(color: state.borderColor, width: state.borderWidth)
                  : null,
            ),
            child: const FlutterLogo(size: 60),
          ),
        );
      },
    );
  }
}
