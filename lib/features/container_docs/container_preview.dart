import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/container_bloc.dart';
import 'bloc/container_state.dart';

class ContainerPreview extends StatelessWidget {
  const ContainerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContainerConfigBloc, ContainerConfigState>(
      builder: (context, state) {
        final complementaryColor = ThemeData.estimateBrightnessForColor(state.color) == Brightness.dark
            ? Colors.white
            : Colors.black;

        // Build child: if debug borders are on, wrap content in green inner border
        Widget? child;
        if (state.showChild && state.showDebugBorders) {
          child = Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.greenAccent, width: 1.5),
            ),
            child: Center(
              child: Text(
                'Content',
                style: TextStyle(
                  color: complementaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        } else if (state.showChild) {
          child = Center(
            child: Text(
              'Content',
              style: TextStyle(
                color: complementaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        } else if (state.showDebugBorders) {
          child = Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.greenAccent, width: 1.5),
            ),
          );
        }

        // Single AnimatedContainer — alignment removed so only the outer Align
        // positions the container within the phone mockup, not the child inside it.
        final Widget containerWidget = AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: state.width,
          height: state.height,
          padding: EdgeInsets.all(state.paddingAll),
          decoration: BoxDecoration(
            color: state.color,
            borderRadius: BorderRadius.circular(state.borderRadius),
            border: state.showDebugBorders
                ? Border.all(color: Colors.red, width: 2)
                : null,
          ),
          child: child,
        );

        // Align positions the container within the phone mockup area.
        return Align(
          alignment: state.alignment,
          child: containerWidget,
        );
      },
    );
  }
}
