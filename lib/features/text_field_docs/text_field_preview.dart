import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/text_field_bloc.dart';
import 'bloc/text_field_state.dart';

class TextFieldPreview extends StatelessWidget {
  const TextFieldPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TextFieldConfigBloc, TextFieldConfigState>(
      builder: (context, state) {
        final TextInputType keyboardType;
        switch (state.keyboardType) {
          case 'number':
            keyboardType = TextInputType.number;
            break;
          case 'emailAddress':
            keyboardType = TextInputType.emailAddress;
            break;
          default:
            keyboardType = TextInputType.text;
        }

        final InputBorder border;
        if (state.borderType == 'OutlineInputBorder') {
          border = const OutlineInputBorder();
        } else {
          border = const UnderlineInputBorder();
        }

        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: TextField(
              key: const Key('text_field_preview_widget'),
              enabled: state.enabled,
              obscureText: state.obscureText,
              keyboardType: keyboardType,
              maxLines: state.maxLines,
              decoration: InputDecoration(
                labelText: state.labelText.isEmpty ? null : state.labelText,
                helperText: state.helperText.isEmpty ? null : state.helperText,
                hintText: state.hintText.isEmpty ? null : state.hintText,
                filled: state.filled,
                fillColor: state.fillColor,
                border: border,
              ),
            ),
          ),
        );
      },
    );
  }
}
