import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/button_bloc.dart';
import 'bloc/button_state.dart';

class ButtonPreview extends StatelessWidget {
  const ButtonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ButtonConfigBloc, ButtonConfigState>(
      builder: (context, state) {
        final onPressed = state.isEnabled ? () {} : null;
        final label = Text(state.labelText);
        final icon = state.hasIcon
            ? Icon(ButtonConfigState.availableIcons[state.selectedIcon])
            : null;

        final buttonStyle = ElevatedButton.styleFrom(
          backgroundColor: state.backgroundColor,
          foregroundColor: state.foregroundColor,
          elevation: state.elevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
        );

        final outlinedButtonStyle = OutlinedButton.styleFrom(
          foregroundColor: state.foregroundColor,
          side: BorderSide(color: state.backgroundColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
        );

        final textButtonStyle = TextButton.styleFrom(
          foregroundColor: state.foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
        );

        Widget buildButton() {
          switch (state.buttonType) {
            case ButtonType.elevated:
              if (icon != null) {
                return ElevatedButton.icon(
                  onPressed: onPressed,
                  icon: icon,
                  label: label,
                  style: buttonStyle,
                );
              }
              return ElevatedButton(
                onPressed: onPressed,
                style: buttonStyle,
                child: label,
              );
            case ButtonType.outlined:
              if (icon != null) {
                return OutlinedButton.icon(
                  onPressed: onPressed,
                  icon: icon,
                  label: label,
                  style: outlinedButtonStyle,
                );
              }
              return OutlinedButton(
                onPressed: onPressed,
                style: outlinedButtonStyle,
                child: label,
              );
            case ButtonType.text:
              if (icon != null) {
                return TextButton.icon(
                  onPressed: onPressed,
                  icon: icon,
                  label: label,
                  style: textButtonStyle,
                );
              }
              return TextButton(
                onPressed: onPressed,
                style: textButtonStyle,
                child: label,
              );
          }
        }

        return Center(
          child: buildButton(),
        );
      },
    );
  }
}
