import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/floating_action_button_bloc.dart';
import 'bloc/floating_action_button_state.dart';

class FloatingActionButtonPreview extends StatelessWidget {
  const FloatingActionButtonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FloatingActionButtonConfigBloc, FloatingActionButtonConfigState>(
      builder: (context, state) {
        final onPressed = state.isEnabled ? () {} : null;
        final icon = state.hasIcon
            ? Icon(FloatingActionButtonConfigState.availableIcons[state.selectedIcon])
            : null;

        ShapeBorder getShape() {
          switch (state.shapeType) {
            case FabShapeType.circular:
              return const CircleBorder();
            case FabShapeType.stadium:
              return const StadiumBorder();
            case FabShapeType.roundedRect:
              return RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(state.borderRadius),
              );
            case FabShapeType.beveledRect:
              return BeveledRectangleBorder(
                borderRadius: BorderRadius.circular(state.borderRadius),
              );
          }
        }

        Widget buildFab() {
          switch (state.fabType) {
            case FabType.standard:
              return FloatingActionButton(
                onPressed: onPressed,
                tooltip: state.tooltip.isEmpty ? null : state.tooltip,
                backgroundColor: state.backgroundColor,
                foregroundColor: state.foregroundColor,
                elevation: state.elevation,
                shape: getShape(),
                child: icon,
              );
            case FabType.small:
              return FloatingActionButton.small(
                onPressed: onPressed,
                tooltip: state.tooltip.isEmpty ? null : state.tooltip,
                backgroundColor: state.backgroundColor,
                foregroundColor: state.foregroundColor,
                elevation: state.elevation,
                shape: getShape(),
                child: icon,
              );
            case FabType.large:
              return FloatingActionButton.large(
                onPressed: onPressed,
                tooltip: state.tooltip.isEmpty ? null : state.tooltip,
                backgroundColor: state.backgroundColor,
                foregroundColor: state.foregroundColor,
                elevation: state.elevation,
                shape: getShape(),
                child: icon,
              );
            case FabType.extended:
              return FloatingActionButton.extended(
                onPressed: onPressed,
                tooltip: state.tooltip.isEmpty ? null : state.tooltip,
                backgroundColor: state.backgroundColor,
                foregroundColor: state.foregroundColor,
                elevation: state.elevation,
                shape: getShape(),
                icon: icon,
                label: Text(state.labelText),
              );
          }
        }

        return Center(
          child: buildFab(),
        );
      },
    );
  }
}
