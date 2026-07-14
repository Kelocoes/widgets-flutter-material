import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/box_decoration_bloc.dart';
import 'bloc/box_decoration_state.dart';

class BoxDecorationPreview extends StatelessWidget {
  const BoxDecorationPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BoxDecorationConfigBloc, BoxDecorationConfigState>(
      builder: (context, state) {
        return Center(
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: state.color,
              shape: state.shape,
              borderRadius: state.shape == BoxShape.rectangle
                  ? BorderRadius.circular(state.borderRadius)
                  : null,
              border: state.borderWidth > 0
                  ? Border.all(
                      color: state.borderColor,
                      width: state.borderWidth,
                      style: state.borderStyle,
                    )
                  : null,
              boxShadow: state.boxShadowEnabled
                  ? [
                      BoxShadow(
                        color: state.boxShadowColor,
                        blurRadius: state.boxShadowBlurRadius,
                        spreadRadius: state.boxShadowSpreadRadius,
                        offset: Offset(state.boxShadowOffsetX, state.boxShadowOffsetY),
                      )
                    ]
                  : null,
            ),
            child: const Center(
              child: Text(
                'Box',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
