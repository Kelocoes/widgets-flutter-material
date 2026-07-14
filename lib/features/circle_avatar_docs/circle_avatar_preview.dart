import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/circle_avatar_bloc.dart';
import 'bloc/circle_avatar_state.dart';

class CircleAvatarPreview extends StatelessWidget {
  const CircleAvatarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CircleAvatarConfigBloc, CircleAvatarConfigState>(
      builder: (context, state) {
        Widget? childWidget;
        if (state.childType == 'Text') {
          childWidget = Text(state.childText);
        } else if (state.childType == 'Icon') {
          childWidget = Icon(state.childIcon);
        }

        return Center(
          child: CircleAvatar(
            radius: state.radius,
            backgroundColor: state.backgroundColor,
            foregroundColor: state.foregroundColor,
            backgroundImage: state.useImage && state.imageUrl.isNotEmpty
                ? NetworkImage(state.imageUrl)
                : null,
            child: childWidget,
          ),
        );
      },
    );
  }
}
