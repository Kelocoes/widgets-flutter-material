import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/text_bloc.dart';
import 'bloc/text_state.dart';

class TextPreview extends StatelessWidget {
  const TextPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TextConfigBloc, TextConfigState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                state.text,
                textAlign: state.textAlign,
                overflow: state.overflow,
                maxLines: state.hasMaxLines ? state.maxLines : null,
                style: TextStyle(
                  fontSize: state.fontSize,
                  fontWeight: state.fontWeight,
                  color: state.color,
                  fontStyle: state.isItalic ? FontStyle.italic : FontStyle.normal,
                  letterSpacing: state.letterSpacing != 0 ? state.letterSpacing : null,
                  decoration: state.decoration,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
