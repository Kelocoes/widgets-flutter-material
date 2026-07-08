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

        // Container element
        Widget containerWidget = AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: state.width,
          height: state.height,
          padding: EdgeInsets.all(state.paddingAll),
          alignment: state.alignment,
          decoration: BoxDecoration(
            color: state.color,
            borderRadius: BorderRadius.circular(state.borderRadius),
            border: state.showDebugBorders
                ? Border.all(color: Colors.redAccent, width: 2)
                : null,
          ),
          child: state.showChild
              ? Text(
                  'Content',
                  style: TextStyle(
                    color: complementaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : null,
        );

        // Visual debug for padding: wraps the inner content boundary in a border indicator
        if (state.showDebugBorders) {
          containerWidget = AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: state.width,
            height: state.height,
            padding: EdgeInsets.all(state.paddingAll),
            alignment: state.alignment,
            decoration: BoxDecoration(
              color: state.color,
              borderRadius: BorderRadius.circular(state.borderRadius),
              border: Border.all(color: Colors.red, width: 2), // Outer border (padding bound start)
            ),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.greenAccent, width: 1.5, style: BorderStyle.values[1]), // Inner border (padding bound end)
              ),
              child: state.showChild
                  ? Text(
                      'Content',
                      style: TextStyle(
                        color: complementaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : null,
            ),
          );
        }

        // Apply margin wrapper & layout alignment.
        // NOTE: AnimatedContainer margin does not push layout positions when Center is parent.
        // We use an external Align + Padding wrapper to make sure Alignment is functional and visible inside the Phone mockup screen!
        return Align(
          alignment: state.alignment,
          child: Padding(
            padding: EdgeInsets.all(state.marginAll),
            child: Container(
              decoration: BoxDecoration(
                border: state.showDebugBorders
                    ? Border.all(color: Colors.blue, width: 2, style: BorderStyle.values[1]) // Outer margin bound indicator
                    : null,
              ),
              child: containerWidget,
            ),
          ),
        );
      },
    );
  }
}
