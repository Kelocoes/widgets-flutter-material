import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/badge_bloc.dart';
import 'bloc/badge_state.dart';

class BadgePreview extends StatelessWidget {
  const BadgePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BadgeConfigBloc, BadgeConfigState>(
      builder: (context, state) {
        return Center(
          child: Badge(
            isLabelVisible: state.isLabelVisible,
            backgroundColor: state.backgroundColor,
            textColor: state.textColor,
            largeSize: state.largeSize,
            smallSize: state.smallSize,
            label: state.label.isNotEmpty ? Text(state.label) : null,
            alignment: state.alignment,
            offset: (state.offsetX != 0.0 || state.offsetY != 0.0)
                ? Offset(state.offsetX, state.offsetY)
                : null,
            child: Icon(
              state.childIcon,
              size: state.childIconSize,
            ),
          ),
        );
      },
    );
  }
}
